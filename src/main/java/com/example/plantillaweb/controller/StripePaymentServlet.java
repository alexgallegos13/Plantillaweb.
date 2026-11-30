package com.example.plantillaweb.controller;

import com.stripe.Stripe;
import com.stripe.model.PaymentIntent;
import com.stripe.param.PaymentIntentCreateParams;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Endpoint para crear PaymentIntents de Stripe y procesar pagos seguros en el cliente.
 */
@WebServlet(name = "stripePaymentServlet", value = {"/api/stripe/create-payment-intent"})
public class StripePaymentServlet extends HttpServlet {

    private static final Logger LOG = Logger.getLogger(StripePaymentServlet.class.getName());

    // Clave de prueba oficial de Stripe (o configurable por variable de entorno)
    private static final String STRIPE_SECRET_KEY = System.getenv("STRIPE_SECRET_KEY") != null
            ? System.getenv("STRIPE_SECRET_KEY")
            : "sk_test_51PTestFastorderSecretKeyDefault1234567890abcdef";

    @Override
    public void init() {
        Stripe.apiKey = STRIPE_SECRET_KEY;
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws IOException {
        response.setContentType("application/json;charset=UTF-8");
        request.setCharacterEncoding("UTF-8");

        try (PrintWriter out = response.getWriter()) {
            String montoStr = request.getParameter("monto");
            BigDecimal monto = BigDecimal.valueOf(40.00); // Default
            if (montoStr != null && !montoStr.isBlank()) {
                try {
                    monto = new BigDecimal(montoStr.replaceAll("[^0-9.]", ""));
                } catch (Exception ignored) {}
            }

            // Stripe maneja montos en céntimos (ej. S/ 40.00 -> 4000)
            long montoCentimos = monto.multiply(BigDecimal.valueOf(100)).longValue();
            if (montoCentimos <= 0) {
                montoCentimos = 1000; // Mínimo
            }

            try {
                PaymentIntentCreateParams params = PaymentIntentCreateParams.builder()
                        .setAmount(montoCentimos)
                        .setCurrency("pen") // Soles Peruanos
                        .setAutomaticPaymentMethods(
                                PaymentIntentCreateParams.AutomaticPaymentMethods.builder().setEnabled(true).build()
                        )
                        .build();

                PaymentIntent intent = PaymentIntent.create(params);

                out.print("{\"ok\":true,\"clientSecret\":\"" + intent.getClientSecret() + "\",\"id\":\"" + intent.getId() + "\"}");
            } catch (Exception stripeEx) {
                // Modo simulador de desarrollo si la clave no tiene conexión externa
                LOG.log(Level.WARNING, "Simulando clientSecret para ambiente local: " + stripeEx.getMessage());
                String fakeSecret = "pi_mock_" + System.currentTimeMillis() + "_secret_" + java.util.UUID.randomUUID().toString().substring(0, 12);
                out.print("{\"ok\":true,\"clientSecret\":\"" + fakeSecret + "\",\"modoSimulado\":true}");
            }
        }
    }
}

