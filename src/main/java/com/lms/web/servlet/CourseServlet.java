package com.lms.web.servlet;

import com.lms.entity.Course;
import com.lms.entity.Trainer;
import com.lms.service.CourseService;
import com.lms.service.TrainerService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/courses")
public class CourseServlet extends HttpServlet {

    private final CourseService courseService = new CourseService();
    private final TrainerService trainerService = new TrainerService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                Long id = Long.parseLong(request.getParameter("id"));
                courseService.deleteCourse(id);
                request.setAttribute("successMessage", "Course deleted successfully!");
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Failed to delete course: " + e.getMessage());
            }
        }

        List<Course> courses = courseService.getAllCourses();
        List<Trainer> trainers = trainerService.getAllTrainers();

        request.setAttribute("courses", courses);
        request.setAttribute("trainers", trainers);
        request.getRequestDispatcher("/WEB-INF/views/courses.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("create".equals(action)) {
                String title = request.getParameter("title");
                String description = request.getParameter("description");
                Integer durationWeeks = Integer.parseInt(request.getParameter("durationWeeks"));
                String trainerIdStr = request.getParameter("trainerId");
                Long trainerId = (trainerIdStr != null && !trainerIdStr.isEmpty()) ? Long.parseLong(trainerIdStr) : null;

                courseService.createCourse(title, description, durationWeeks, trainerId);
                request.setAttribute("successMessage", "Course created successfully!");

            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String title = request.getParameter("title");
                String description = request.getParameter("description");
                Integer durationWeeks = Integer.parseInt(request.getParameter("durationWeeks"));
                String trainerIdStr = request.getParameter("trainerId");
                Long trainerId = (trainerIdStr != null && !trainerIdStr.isEmpty()) ? Long.parseLong(trainerIdStr) : null;

                courseService.updateCourse(id, title, description, durationWeeks, trainerId);
                request.setAttribute("successMessage", "Course updated successfully!");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        doGet(request, response);
    }
}
