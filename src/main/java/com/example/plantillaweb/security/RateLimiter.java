package com.example.plantillaweb.security;

import java.util.concurrent.ConcurrentHashMap;
import java.util.concurrent.atomic.AtomicInteger;

/**
 * Gestor de Rate Limiting en memoria para defensa contra ataques de fuerza bruta.
 * Bloquea temporalmente tras superar el límite de 5 intentos fallidos por IP o por cuenta.
 */
public class RateLimiter {

    private static final int MAX_ATTEMPTS = 5;
    private static final long LOCK_TIME_DURATION_MS = 15 * 60 * 1000L; // 15 minutos

    private static class AttemptInfo {
        AtomicInteger attempts = new AtomicInteger(0);
        long lockTimestamp = 0;
    }

    private static final ConcurrentHashMap<String, AttemptInfo> IP_CACHE = new ConcurrentHashMap<>();
    private static final ConcurrentHashMap<String, AttemptInfo> ACCOUNT_CACHE = new ConcurrentHashMap<>();

    private RateLimiter() {}

    public static boolean isBlocked(String ip, String account) {
        long now = System.currentTimeMillis();
        
        if (ip != null && !ip.isBlank()) {
            AttemptInfo info = IP_CACHE.get(ip.trim());
            if (info != null && info.lockTimestamp > 0) {
                if (now - info.lockTimestamp < LOCK_TIME_DURATION_MS) {
                    return true;
                } else {
                    IP_CACHE.remove(ip.trim());
                }
            }
        }

        if (account != null && !account.isBlank()) {
            AttemptInfo info = ACCOUNT_CACHE.get(account.trim().toLowerCase());
            if (info != null && info.lockTimestamp > 0) {
                if (now - info.lockTimestamp < LOCK_TIME_DURATION_MS) {
                    return true;
                } else {
                    ACCOUNT_CACHE.remove(account.trim().toLowerCase());
                }
            }
        }

        return false;
    }

    public static void recordFailedAttempt(String ip, String account) {
        long now = System.currentTimeMillis();

        if (ip != null && !ip.isBlank()) {
            AttemptInfo info = IP_CACHE.computeIfAbsent(ip.trim(), k -> new AttemptInfo());
            if (info.attempts.incrementAndGet() >= MAX_ATTEMPTS) {
                info.lockTimestamp = now;
            }
        }

        if (account != null && !account.isBlank()) {
            AttemptInfo info = ACCOUNT_CACHE.computeIfAbsent(account.trim().toLowerCase(), k -> new AttemptInfo());
            if (info.attempts.incrementAndGet() >= MAX_ATTEMPTS) {
                info.lockTimestamp = now;
            }
        }
    }

    public static void resetAttempts(String ip, String account) {
        if (ip != null && !ip.isBlank()) {
            IP_CACHE.remove(ip.trim());
        }
        if (account != null && !account.isBlank()) {
            ACCOUNT_CACHE.remove(account.trim().toLowerCase());
        }
    }

    public static void clearAll() {
        IP_CACHE.clear();
        ACCOUNT_CACHE.clear();
    }
}
