package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import org.jdbi.v3.core.Jdbi;
import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;
import vn.edu.hcmuaf.fit.doanweb.models.User;
import vn.edu.hcmuaf.fit.doanweb.utils.DBConnection;

import java.io.IOException;
import java.util.List;

import static vn.edu.hcmuaf.fit.doanweb.utils.DBConnection.jdbi;

@WebServlet(name = "UserSerlet", value = "/UserSerlet")
public class UserSerlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Chuyển hướng đến doPost nếu cần
        doPost(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        UserDao userDao = new UserDao(DBConnection.getJdbi());
        List<User> users = userDao.getAllUsers();

        request.setAttribute("users", users);
        RequestDispatcher dispatcher = request.getRequestDispatcher("QLUser.jsp");
        dispatcher.forward(request, response);
    }
}