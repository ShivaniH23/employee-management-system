package com.jsp.employee_management_system.Filter;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthenticationFilter implements Filter {

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {}

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        HttpServletRequest req = (HttpServletRequest) request;
        HttpServletResponse resp = (HttpServletResponse) response;
        HttpSession session = req.getSession(false);

        // Get relative request URI (e.g. "/display")
        String path = req.getRequestURI().substring(req.getContextPath().length());

        // Define public directories and endpoints
        boolean isPublicPage = path.equals("/") 
                || path.equals("/Home.jsp") 
                || path.equals("/login.html") 
                || path.equals("/validation") 
                || path.equals("/registration-form.html") 
                || path.equals("/register")
                || path.startsWith("/css/")
                || path.startsWith("/js/")
                || path.startsWith("/images/");

        boolean isLoggedIn = (session != null && session.getAttribute("empName") != null);

        if (isLoggedIn || isPublicPage) {
            // Proceed to the requested resource
            chain.doFilter(request, response);
        } else {
            // Redirect unauthorized users to Home.jsp (which presents the Secure Login interface)
            resp.sendRedirect(req.getContextPath() + "/Home.jsp");
        }
    }

    @Override
    public void destroy() {}
}
