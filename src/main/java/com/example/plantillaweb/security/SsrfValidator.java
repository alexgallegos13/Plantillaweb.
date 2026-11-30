package com.example.plantillaweb.security;

import java.net.InetAddress;
import java.net.URI;
import java.net.URL;
import java.util.Arrays;
import java.util.HashSet;
import java.util.Set;

/**
 * Validador estricto anti-SSRF para URLs salientes.
 * Bloquea IPs privadas, loopback, link-local, y dominios no autorizados.
 */
public class SsrfValidator {

    private static final Set<String> ALLOWED_DOMAINS = new HashSet<>(Arrays.asList(
            "api.decolecta.com",
            "api.apis.net.pe"
    ));

    public static boolean isAllowedUrl(String urlString) {
        if (urlString == null || urlString.trim().isEmpty()) {
            return false;
        }

        try {
            URI uri = new URI(urlString.trim());
            String scheme = uri.getScheme();
            if (scheme == null || (!scheme.equalsIgnoreCase("http") && !scheme.equalsIgnoreCase("https"))) {
                return false;
            }

            String host = uri.getHost();
            if (host == null || host.trim().isEmpty()) {
                return false;
            }
            host = host.toLowerCase().trim();

            // Verificar si el dominio está en la lista blanca
            if (!ALLOWED_DOMAINS.contains(host)) {
                return false;
            }

            // Resolver DNS e inspeccionar direcciones IP para evitar DNS Rebinding y acceso a red interna
            InetAddress[] addresses = InetAddress.getAllByName(host);
            for (InetAddress address : addresses) {
                if (isPrivateOrRestrictedAddress(address)) {
                    return false;
                }
            }

            return true;
        } catch (Exception e) {
            return false;
        }
    }

    public static boolean isPrivateOrRestrictedAddress(InetAddress address) {
        if (address == null) {
            return true;
        }

        if (address.isAnyLocalAddress() || address.isLoopbackAddress() || address.isLinkLocalAddress()) {
            return true;
        }

        if (address.isSiteLocalAddress()) {
            return true; // 10.0.0.0/8, 172.16.0.0/12, 192.168.0.0/16
        }

        byte[] bytes = address.getAddress();

        // 127.0.0.0/8
        if (bytes.length == 4 && (bytes[0] & 0xFF) == 127) {
            return true;
        }

        // 169.254.0.0/16 (AWS / GCP cloud metadata)
        if (bytes.length == 4 && (bytes[0] & 0xFF) == 169 && (bytes[1] & 0xFF) == 254) {
            return true;
        }

        // 0.0.0.0/8
        if (bytes.length == 4 && (bytes[0] & 0xFF) == 0) {
            return true;
        }

        return false;
    }
}
