package com.lms.web.servlet;

import com.lms.entity.User;
import com.lms.service.*;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {

    private final StudentService studentService = new StudentService();
    private final TrainerService trainerService = new TrainerService();
    private final CourseService courseService = new CourseService();
    private final EnrollmentService enrollmentService = new EnrollmentService();
    private final AssignmentService assignmentService = new AssignmentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        request.setAttribute("totalStudents", studentService.getStudentCount());
        request.setAttribute("totalTrainers", trainerService.getTrainerCount());
        request.setAttribute("totalCourses", courseService.getCourseCount());
        request.setAttribute("totalEnrollments", enrollmentService.getEnrollmentCount());
        request.setAttribute("totalAssignments", assignmentService.getAssignmentCount());

        request.setAttribute("recentCourses", courseService.getAllCourses());
        request.setAttribute("recentEnrollments", enrollmentService.getAllEnrollments());

        request.getRequestDispatcher("/WEB-INF/views/dashboard.jsp").forward(request, response);
    }
}
