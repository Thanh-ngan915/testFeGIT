package vn.edu.hcmuaf.fit.doanweb.daos.test;

import vn.edu.hcmuaf.fit.doanweb.daos.UserDao;
import vn.edu.hcmuaf.fit.doanweb.models.User;

import java.util.List;

public class testGetAll {


        public static void main(String[] args) {
            // Assuming you have a UserService class with the getAllUsers() method
            UserDao userService = new UserDao();

            // Call the getAllUsers method to fetch users from the database
            List<User> users = userService.getAllUsers();

            // Print the result to the console
            if (users != null && !users.isEmpty()) {
                System.out.println("Fetched users from database:");
                for (User user : users) {
                    System.out.println(user);
                }
            } else {
                System.out.println("No users found or error fetching users.");
            }
        }
    }


