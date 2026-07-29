package com.lms.service;

import com.lms.dao.UserDAO;
import com.lms.entity.Role;
import com.lms.entity.User;
import com.lms.util.PasswordUtil;

import java.util.List;
import java.util.Optional;

public class UserService {

    private final UserDAO userDAO = new UserDAO();

    public Optional<User> authenticate(String username, String rawPassword) {
        Optional<User> userOpt = userDAO.findByUsername(username);
        if (userOpt.isPresent()) {
            User user = userOpt.get();
            if (PasswordUtil.checkPassword(rawPassword, user.getPassword())) {
                return Optional.of(user);
            }
        }
        return Optional.empty();
    }

    public User registerUser(String username, String rawPassword, String email, Role role) {
        if (userDAO.findByUsername(username).isPresent()) {
            throw new IllegalArgumentException("Username already exists: " + username);
        }
        if (userDAO.findByEmail(email).isPresent()) {
            throw new IllegalArgumentException("Email already exists: " + email);
        }

        String hashedPassword = PasswordUtil.hashPassword(rawPassword);
        User newUser = new User(username, hashedPassword, email, role);
        return userDAO.save(newUser);
    }

    public Optional<User> findById(Long id) {
        return userDAO.findById(id);
    }

    public List<User> findAll() {
        return userDAO.findAll();
    }

    public void deleteUser(Long id) {
        userDAO.deleteById(id);
    }
}
