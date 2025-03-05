package vn.edu.hcmuaf.fit.doanweb.daos;

import vn.edu.hcmuaf.fit.doanweb.models.User;

import java.util.List;

public class UserService {

    private UserDaos userDao;

    public UserService() {
        this.userDao = new UserDaos();
    }

    // Method to get all users
    public List<User> getAll() {
        return userDao.getAll();
    }

    // Method to get user details by ID
    public User getDetail(String id) {
        return userDao.getById(id);
    }

    // Method to get users with pagination
    public List<User> getAllWithPagination(int page, int pageSize, String sort) {
        int start = (page - 1) * pageSize; // Calculate starting index
        return userDao.getAllWithPagination(start, pageSize, sort); // Get users with pagination
    }

    // Method to get total pages for all users
    public int getTotalPages(int pageSize) {
        int totalUsers = userDao.countAllUsers(); // Get total number of users
        return (int) Math.ceil((double) totalUsers / pageSize); // Calculate total number of pages
    }

    // Method to search users by username with pagination
    public List<User> searchByUsernameWithPagination(String searchQuery, int page, int pageSize, String sort) {
        int start = (page - 1) * pageSize;  // Calculate starting index
        return userDao.searchByUsernameWithPagination(searchQuery, start, pageSize); // Call DAO to search
    }

    // Method to get total pages for search results
    public int getTotalPagesBySearchQuery(String searchQuery, int pageSize) {
        int totalUsers = userDao.countUsersBySearchQuery(searchQuery);  // Get total number of users found
        return (int) Math.ceil((double) totalUsers / pageSize);  // Calculate total number of pages
    }

    // Method to find user by ID
    public User find(String id) {
        return userDao.getById(id);
    }

    // Method to update user
    public void updateUser(User user) {
        userDao.update(user);
    }

    // Method to delete user
    public void deleteUser(String id) {
        userDao.delete(id);
    }
}
