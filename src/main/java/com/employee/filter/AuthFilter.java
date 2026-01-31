package com.employee.filter;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        String requestURI = httpRequest.getRequestURI();
        String contextPath = httpRequest.getContextPath();
        
        // Allow access to login page and login servlet
        boolean isLoginPage = requestURI.endsWith("login.jsp");
        boolean isLoginServlet = requestURI.endsWith("login");
        boolean isCSS = requestURI.endsWith(".css");
        boolean isJS = requestURI.endsWith(".js");
        boolean isImage = requestURI.matches(".*\\.(png|jpg|jpeg|gif)$");
        
        // Allow public resources
        if (isLoginPage || isLoginServlet || isCSS || isJS || isImage) {
            chain.doFilter(request, response);
            return;
        }
        
        boolean loggedIn = session != null && session.getAttribute("user") != null;
        
        if (loggedIn) {
            chain.doFilter(request, response);
        } else {
            httpResponse.sendRedirect(contextPath + "/login.jsp");
        }
    }
}