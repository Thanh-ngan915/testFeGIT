package vn.edu.hcmuaf.fit.doanweb.controller; import jakarta.servlet.*; 
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import vn.edu.hcmuaf.fit.doanweb.daos.CustomerDao;

import java.io.IOException;
@WebServlet(name = "CustomerServlet", value = "/CustomerServlet") 
public class CustomerServlet extends HttpServlet { 

@Override protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    String action = request.getParameter("action");
    CustomerDao customerDao = new CustomerDao();

    if (action == null || action.equals("")) {
        request.setAttribute("LIST_CUSTOMER", customerDao.getAllUsers());
        request.getRequestDispatcher("HoSo.jsp").forward(request, response);
        return;
    }
    switch (action) {
        case "list":
            request.setAttribute("LIST_CUSTOMER", customerDao.getAllUsers());
            request.getRequestDispatcher("HoSo.jsp").forward(request, response);
            break;
    }
}
@Override protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException { } 
}