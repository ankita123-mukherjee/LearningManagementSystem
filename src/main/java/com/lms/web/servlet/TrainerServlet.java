package com.lms.web.servlet;

import com.lms.entity.Trainer;
import com.lms.service.TrainerService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/trainers")
public class TrainerServlet extends HttpServlet {

    private final TrainerService trainerService = new TrainerService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                Long id = Long.parseLong(request.getParameter("id"));
                trainerService.deleteTrainer(id);
                request.setAttribute("successMessage", "Trainer deleted successfully!");
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Failed to delete trainer: " + e.getMessage());
            }
        }

        List<Trainer> trainers = trainerService.getAllTrainers();
        request.setAttribute("trainers", trainers);
        request.getRequestDispatcher("/WEB-INF/views/trainers.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("create".equals(action)) {
                String firstName = request.getParameter("firstName");
                String lastName = request.getParameter("lastName");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String specialization = request.getParameter("specialization");
                String username = request.getParameter("username");
                String password = request.getParameter("password");

                trainerService.createTrainer(firstName, lastName, email, phone, specialization, username, password);
                request.setAttribute("successMessage", "Trainer created successfully!");

            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String firstName = request.getParameter("firstName");
                String lastName = request.getParameter("lastName");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String specialization = request.getParameter("specialization");

                trainerService.updateTrainer(id, firstName, lastName, email, phone, specialization);
                request.setAttribute("successMessage", "Trainer updated successfully!");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        doGet(request, response);
    }
}
