package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.*;
import jakarta.servlet.annotation.WebFilter;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebFilter(filterName = "LoginFilter") 
public class LoginFilter implements Filter { 

    public void init(FilterConfig config) throws ServletException {
        Filter.super.init(config);

    }
    
    public void destroy() {
        Filter.super.destroy();
    } @Override
    
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain) throws ServletException, IOException {
        HttpServletRequest rq = (HttpServletRequest) request;
        HttpServletResponse rs = (HttpServletResponse) response;
        HttpSession session = rq.getSession();
        boolean au;
        if(session.getAttribute("au")!=null){
            au= (boolean) session.getAttribute("au");
            if(au){
                rs.sendRedirect("admin.jsp");
            }
        }


        chain.doFilter(request, response);
    }

    }
