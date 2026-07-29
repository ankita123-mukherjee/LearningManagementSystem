package com.lms.web.servlet;

import com.lms.entity.Course;
import com.lms.entity.Enrollment;
import com.lms.entity.Student;
import com.lms.service.CourseService;
import com.lms.service.EnrollmentService;
import com.lms.service.StudentService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/enrollments")
public class EnrollmentServlet extends HttpServlet {

    private final EnrollmentService enrollmentService = new EnrollmentService();
    private final StudentService studentService = new StudentService();
    private final CourseService courseService = new CourseService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                Long id = Long.parseLong(request.getParameter("id"));
                enrollmentService.cancelEnrollment(id);
                request.setAttribute("successMessage", "Enrollment record removed successfully!");
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Failed to remove enrollment: " + e.getMessage());
            }
        }

        List<Enrollment> enrollments = enrollmentService.getAllEnrollments();
        List<Student> students = studentService.getAllStudents();
        List<Course> courses = courseService.getAllCourses();

        request.setAttribute("enrollments", enrollments);
        request.setAttribute("students", students);
        request.setAttribute("courses", courses);

        request.getRequestDispatcher("/WEB-INF/views/enrollments.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        try {
            if ("enroll".equals(action)) {
                Long studentId = Long.parseLong(request.getParameter("studentId"));
                Long courseId = Long.parseLong(request.getParameter("courseId"));
                String status = request.getParameter("status");
                String grade = request.getParameter("grade");

                enrollmentService.enrollStudent(studentId, courseId, status, grade);
                request.setAttribute("successMessage", "Student enrolled successfully!");

            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String status = request.getParameter("status");
                String grade = request.getParameter("grade");

                enrollmentService.updateEnrollmentStatus(id, status, grade);
                request.setAttribute("successMessage", "Enrollment updated successfully!");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        doGet(request, response);
    }
}
