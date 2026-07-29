package com.lms.web.servlet;

import com.lms.entity.Assignment;
import com.lms.entity.Course;
import com.lms.service.AssignmentService;
import com.lms.service.CourseService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/assignments")
public class AssignmentServlet extends HttpServlet {

    private final AssignmentService assignmentService = new AssignmentService();
    private final CourseService courseService = new CourseService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                Long id = Long.parseLong(request.getParameter("id"));
                assignmentService.deleteAssignment(id);
                request.setAttribute("successMessage", "Assignment deleted successfully!");
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Failed to delete assignment: " + e.getMessage());
            }
        }

        List<Assignment> assignments = assignmentService.getAllAssignments();
        List<Course> courses = courseService.getAllCourses();

        request.setAttribute("assignments", assignments);
        request.setAttribute("courses", courses);

        request.getRequestDispatcher("/WEB-INF/views/assignments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("create".equals(action)) {
                Long courseId = Long.parseLong(request.getParameter("courseId"));
                String title = request.getParameter("title");
                String description = request.getParameter("description");
                LocalDate dueDate = LocalDate.parse(request.getParameter("dueDate"));
                Integer maxScore = Integer.parseInt(request.getParameter("maxScore"));

                assignmentService.createAssignment(courseId, title, description, dueDate, maxScore);
                request.setAttribute("successMessage", "Assignment created successfully!");

            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String title = request.getParameter("title");
                String description = request.getParameter("description");
                LocalDate dueDate = LocalDate.parse(request.getParameter("dueDate"));
                Integer maxScore = Integer.parseInt(request.getParameter("maxScore"));

                assignmentService.updateAssignment(id, title, description, dueDate, maxScore);
                request.setAttribute("successMessage", "Assignment updated successfully!");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        doGet(request, response);
    }
}
