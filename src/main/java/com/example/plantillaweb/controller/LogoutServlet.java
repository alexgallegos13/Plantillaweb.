package com.example.plantillaweb.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/** Cierra la sesión tanto por POST como por GET y redirige a la carta o login. */
@WebServlet(name = "logoutServlet", value = "/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        cerrarSesion(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        cerrarSesion(request, response);
    }

    private void cerrarSesion(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }

        // Eliminar la cookie persistente fastorder_auth_uid para cerrar sesión definitivamente
        jakarta.servlet.http.Cookie persistentCookie = new jakarta.servlet.http.Cookie("fastorder_auth_uid", "");
        persistentCookie.setMaxAge(0);
        persistentCookie.setPath(request.getContextPath().isEmpty() ? "/" : request.getContextPath());
        persistentCookie.setHttpOnly(true);
        response.addCookie(persistentCookie);

        response.sendRedirect(request.getContextPath() + "/cliente");
    }
}
