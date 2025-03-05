package vn.edu.hcmuaf.fit.doanweb.controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import jakarta.servlet.annotation.*;
import vn.edu.hcmuaf.fit.doanweb.daos.UserService;
import vn.edu.hcmuaf.fit.doanweb.models.User;
import java.io.IOException;
import java.util.List;



@WebServlet(name = "UserController", value = "/user")
public class UserController extends HttpServlet {
    private final UserService userService;

    public UserController() {
        this.userService = new UserService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");

        if (action == null || action.equals("list")) {
            listUsers(request, response);
        } else if (action.equals("detail")) {
            getUserDetail(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid action: " + action);
        }
    }

    private void listUsers(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        List<User> users = userService.getAll();
        request.setAttribute("users", users);
        RequestDispatcher dispatcher = request.getRequestDispatcher("/UserManagement.jsp");
        dispatcher.forward(request, response);
    }

    private void getUserDetail(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String userIdParam = request.getParameter("id");
        if (userIdParam != null) {
            try {
                String userId = userIdParam;
                User user = userService.getDetail(userId);

                if (user != null) {
                    request.setAttribute("user", user);
                    RequestDispatcher dispatcher = request.getRequestDispatcher("/UserManagement.jsp");
                    dispatcher.forward(request, response);
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found");
                }
            } catch (Exception e) {
                response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid user ID");
            }
        } else {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "User ID is required");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String action = request.getParameter("action");

            if ("edit".equals(action)) {
                String userId = request.getParameter("id");
                String username = request.getParameter("username");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");

                User user = userService.getDetail(userId);
                if (user != null) {
                    user.setUsername(username);
                    user.setEmail(email);
                    user.setPhone(phone);
                    userService.updateUser(user);
                    response.sendRedirect("user?action=list");
                } else {
                    response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found");
                }
            } else if ("delete".equals(action)) {
                String userId = request.getParameter("id");
                try {
                    userService.deleteUser(userId); // Delete user
                    response.sendRedirect("user?action=list");
                } catch (RuntimeException e) {
                    response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Cannot delete user: " + e.getMessage());
                }
            }
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Error: " + e.getMessage());
        }
    }

    @Override
    protected void doPut(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String userId = request.getParameter("id");
            String username = request.getParameter("username");
            String email = request.getParameter("email");
            String phone = request.getParameter("phone");

            User user = userService.getDetail(userId);

            if (user != null) {
                user.setUsername(username);
                user.setEmail(email);
                user.setPhone(phone);
                userService.updateUser(user);
                response.getWriter().write("User updated successfully");
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "User not found");
            }
        } catch (Exception e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Invalid input data");
        }
    }
}
