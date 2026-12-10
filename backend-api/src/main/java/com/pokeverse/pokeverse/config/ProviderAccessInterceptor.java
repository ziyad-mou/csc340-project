package com.pokeverse.pokeverse.config;

import java.io.IOException;
import java.util.Map;

import com.pokeverse.pokeverse.controller.ProviderController;
import com.pokeverse.pokeverse.controller.ProviderDashboardController;
import com.pokeverse.pokeverse.controller.ProviderPageController;
import com.pokeverse.pokeverse.service.ProviderService;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Component;
import org.springframework.web.method.HandlerMethod;
import org.springframework.web.server.ResponseStatusException;
import org.springframework.web.servlet.HandlerInterceptor;
import org.springframework.web.servlet.HandlerMapping;

@Component
public class ProviderAccessInterceptor implements HandlerInterceptor {

    private final ProviderService service;

    public ProviderAccessInterceptor(ProviderService service) {
        this.service = service;
    }

    @Override
    public boolean preHandle(
            HttpServletRequest request,
            HttpServletResponse response,
            Object handler) throws Exception {

        if (!(handler instanceof HandlerMethod endpoint)) {
            return true;
        }

        boolean api = ProviderController.class
                .isAssignableFrom(endpoint.getBeanType());

        boolean page = ProviderPageController.class
                .isAssignableFrom(endpoint.getBeanType())
                || ProviderDashboardController.class
                .isAssignableFrom(endpoint.getBeanType());

        if (!api && !page) {
            return true;
        }

        response.setHeader("Cache-Control", "no-store");

        String methodName = endpoint.getMethod().getName();

        // New sellers must be able to register.
        if ((api && "create".equals(methodName))
                || (page && ("newProfile".equals(methodName)
                || "createProfile".equals(methodName)))) {
            return true;
        }

        HttpSession session = request.getSession(false);

        if (session == null
                || !(session.getAttribute("providerId") instanceof Long providerId)) {
            return requireLogin(api, request, response);
        }

        // Reject sessions belonging to deleted or inactive sellers.
        try {
            if (!"ACTIVE".equals(service.get(providerId).getAccountStatus())) {
                session.invalidate();
                return requireLogin(api, request, response);
            }
        } catch (ResponseStatusException exception) {
            if (exception.getStatusCode().value()
                    != HttpStatus.NOT_FOUND.value()) {
                throw exception;
            }

            session.invalidate();
            return requireLogin(api, request, response);
        }

        Object rawVariables = request.getAttribute(
                HandlerMapping.URI_TEMPLATE_VARIABLES_ATTRIBUTE);

        String requestedId = null;

        if (rawVariables instanceof Map<?, ?> variables
                && variables.get("providerId") != null) {
            requestedId = variables.get("providerId").toString();

        } else if (page && "openProfile".equals(methodName)) {
            requestedId = request.getParameter("providerId");
        }

        if (requestedId != null && !requestedId.isBlank()) {
            try {
                if (!providerId.equals(Long.valueOf(requestedId.trim()))) {
                    response.sendError(
                            HttpServletResponse.SC_FORBIDDEN,
                            "You can only access your own seller account.");

                    return false;
                }
            } catch (NumberFormatException exception) {
                response.sendError(
                        HttpServletResponse.SC_BAD_REQUEST,
                        "Invalid seller ID.");

                return false;
            }
        }

        return true;
    }

    private boolean requireLogin(
            boolean api,
            HttpServletRequest request,
            HttpServletResponse response) throws IOException {

        if (api) {
            response.sendError(
                    HttpServletResponse.SC_UNAUTHORIZED,
                    "Seller login required.");
        } else {
            response.sendRedirect(
                    request.getContextPath() + "/seller/login");
        }

        return false;
    }
}