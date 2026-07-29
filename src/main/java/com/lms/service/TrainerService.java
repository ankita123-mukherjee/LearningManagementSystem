package com.lms.service;

import com.lms.dao.TrainerDAO;
import com.lms.dao.UserDAO;
import com.lms.entity.Role;
import com.lms.entity.Trainer;
import com.lms.entity.User;
import com.lms.util.PasswordUtil;

import java.util.List;
import java.util.Optional;

public class TrainerService {

    private final TrainerDAO trainerDAO = new TrainerDAO();
    private final UserDAO userDAO = new UserDAO();

    public List<Trainer> getAllTrainers() {
        return trainerDAO.findAllWithUser();
    }

    public Optional<Trainer> getTrainerById(Long id) {
        return trainerDAO.findById(id);
    }

    public Optional<Trainer> getTrainerByUserId(Long userId) {
        return trainerDAO.findByUserId(userId);
    }

    public Trainer createTrainer(String firstName, String lastName, String email, String phone, String specialization, String username, String rawPassword) {
        User user = null;
        if (username != null && !username.trim().isEmpty() && rawPassword != null && !rawPassword.trim().isEmpty()) {
            String hashedPassword = PasswordUtil.hashPassword(rawPassword);
            user = new User(username, hashedPassword, email, Role.TRAINER);
            user = userDAO.save(user);
        }

        Trainer trainer = new Trainer(user, firstName, lastName, email, phone, specialization);
        return trainerDAO.save(trainer);
    }

    public Trainer updateTrainer(Long id, String firstName, String lastName, String email, String phone, String specialization) {
        Optional<Trainer> existingOpt = trainerDAO.findById(id);
        if (existingOpt.isEmpty()) {
            throw new IllegalArgumentException("Trainer not found with ID: " + id);
        }

        Trainer trainer = existingOpt.get();
        trainer.setFirstName(firstName);
        trainer.setLastName(lastName);
        trainer.setEmail(email);
        trainer.setPhone(phone);
        trainer.setSpecialization(specialization);

        if (trainer.getUser() != null) {
            trainer.getUser().setEmail(email);
        }

        return trainerDAO.update(trainer);
    }

    public void deleteTrainer(Long id) {
        trainerDAO.deleteById(id);
    }

    public long getTrainerCount() {
        return trainerDAO.count();
    }
}
