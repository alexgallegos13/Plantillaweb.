package com.example.plantillaweb.websocket;

import jakarta.websocket.OnClose;
import jakarta.websocket.OnError;
import jakarta.websocket.OnMessage;
import jakarta.websocket.OnOpen;
import jakarta.websocket.Session;
import jakarta.websocket.server.PathParam;
import jakarta.websocket.server.ServerEndpoint;

import java.io.IOException;
import java.util.Collections;
import java.util.HashSet;
import java.util.Map;
import java.util.Set;
import java.util.concurrent.ConcurrentHashMap;
import java.util.logging.Level;
import java.util.logging.Logger;

/**
 * Endpoint WebSocket JSR 356 (Jakarta WebSocket 2.1) para seguimiento GPS en tiempo real.
 * Ruta: ws://[servidor]:[puerto]/[contexto]/tracking/{pedidoId}
 */
@ServerEndpoint("/tracking/{pedidoId}")
public class PedidoTrackingWebSocket {

    private static final Logger LOGGER = Logger.getLogger(PedidoTrackingWebSocket.class.getName());

    // Mapeo seguro para concurrencia: pedidoId -> Set de sesiones activas (sincronizado)
    private static final Map<String, Set<Session>> pedidoSesiones = new ConcurrentHashMap<>();

    /** Permite notificar cambios de estado (preparando, listo, camino, entregado) a los clientes suscritos. */
    public static void notificarEstadoPedido(int pedidoId, String nuevoEstado) {
        String key = "pedido" + pedidoId;
        Set<Session> sesiones = pedidoSesiones.get(key);
        if (sesiones == null || sesiones.isEmpty()) {
            key = String.valueOf(pedidoId);
            sesiones = pedidoSesiones.get(key);
        }
        if (sesiones == null || sesiones.isEmpty()) {
            return;
        }

        String json = "{\"status\":\"" + nuevoEstado + "\",\"orderId\":" + pedidoId + "}";
        synchronized (sesiones) {
            for (Session s : sesiones) {
                if (s.isOpen()) {
                    try {
                        s.getBasicRemote().sendText(json);
                    } catch (Exception e) {
                        LOGGER.log(Level.WARNING, "Error notificando estado a sesión", e);
                    }
                }
            }
        }
    }

    @OnOpen
    public void onOpen(Session session, @PathParam("pedidoId") String pedidoId) {
        if (pedidoId == null || pedidoId.isBlank()) {
            try {
                session.close();
            } catch (IOException ignored) {}
            return;
        }

        // Obtener o crear el conjunto sincronizado para el pedidoId
        pedidoSesiones.computeIfAbsent(pedidoId, id -> Collections.synchronizedSet(new HashSet<>()))
                      .add(session);

        LOGGER.info(() -> "WebSocket abierto para pedido " + pedidoId + " | Sesión: " + session.getId());
    }

    @OnMessage
    public void onMessage(String mensajeCoordenadas, Session session, @PathParam("pedidoId") String pedidoId) {
        Set<Session> sesiones = pedidoSesiones.get(pedidoId);
        if (sesiones == null || sesiones.isEmpty()) {
            return;
        }

        // Iteración thread-safe sobre Collections.synchronizedSet según especificación Java
        synchronized (sesiones) {
            for (Session s : sesiones) {
                // Reenviamos a todos los clientes suscritos al pedido (evitando reenviar al propio emisor)
                if (s.isOpen() && !s.getId().equals(session.getId())) {
                    try {
                        s.getBasicRemote().sendText(mensajeCoordenadas);
                    } catch (Exception e) {
                        LOGGER.log(Level.WARNING, "Error al retransmitir coordenadas para pedido " + pedidoId, e);
                    }
                }
            }
        }
    }

    @OnClose
    public void onClose(Session session, @PathParam("pedidoId") String pedidoId) {
        removerSesion(session, pedidoId);
        LOGGER.info(() -> "WebSocket cerrado para pedido " + pedidoId + " | Sesión: " + session.getId());
    }

    @OnError
    public void onError(Session session, Throwable throwable, @PathParam("pedidoId") String pedidoId) {
        LOGGER.log(Level.WARNING, "Error en WebSocket de pedido " + pedidoId, throwable);
        removerSesion(session, pedidoId);
    }

    private void removerSesion(Session session, String pedidoId) {
        if (pedidoId != null) {
            Set<Session> sesiones = pedidoSesiones.get(pedidoId);
            if (sesiones != null) {
                sesiones.remove(session);
                if (sesiones.isEmpty()) {
                    pedidoSesiones.remove(pedidoId);
                }
            }
        }
    }
}
