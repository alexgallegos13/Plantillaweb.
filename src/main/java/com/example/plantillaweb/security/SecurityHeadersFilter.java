package com.example.plantillaweb.security;

import jakarta.servlet.Filter;
import jakarta.servlet.FilterChain;
import jakarta.servlet.FilterConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Filtro de cabeceras de seguridad HTTP y protección de navegación.
 */
@WebFilter(filterName = "SecurityHeadersFilter", urlPatterns = {"/*"})
public class SecurityHeadersFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        if (response instanceof HttpServletResponse) {
            HttpServletResponse res = (HttpServletResponse) response;
            
            // X-Frame-Options: Previene Clickjacking
            res.setHeader("X-Frame-Options", "DENY");
            
            // CSP: Previene embedding y frame hijacking
            res.setHeader("Content-Security-Policy", "frame-ancestors 'none'; object-src 'none'; base-uri 'self';");
            
            // Previene MIME type sniffing
            res.setHeader("X-Content-Type-Options", "nosniff");
            
            // Protección contra Cross-Site Scripting (XSS)
            res.setHeader("X-XSS-Protection", "1; mode=block");
            
            // Forzar navegación segura
            res.setHeader("Referrer-Policy", "strict-origin-when-cross-origin");
            
            // HSTS
            res.setHeader("Strict-Transport-Security", "max-age=31536000; includeSubDomains; preload");
            
            // Control de cache para datos sensibles
            if (request instanceof HttpServletRequest) {
                HttpServletRequest req = (HttpServletRequest) request;
                String path = req.getRequestURI();
                if (path.contains("/admin") || path.contains("/pedidos") || path.contains("/usuarios") || path.contains("/dashboard")) {
                    res.setHeader("Cache-Control", "no-store, no-cache, must-revalidate, max-age=0");
                    res.setHeader("Pragma", "no-cache");
                }
            }
        }

        chain.doFilter(request, response);
    }

    @Override
    public void destroy() {}
}
