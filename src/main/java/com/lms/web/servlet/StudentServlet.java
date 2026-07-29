package com.lms.web.servlet;

import com.lms.entity.Student;
import com.lms.service.StudentService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/students")
public class StudentServlet extends HttpServlet {

    private final StudentService studentService = new StudentService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                Long id = Long.parseLong(request.getParameter("id"));
                studentService.deleteStudent(id);
                request.setAttribute("successMessage", "Student deleted successfully!");
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Failed to delete student: " + e.getMessage());
            }
        }

        List<Student> students = studentService.getAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("/WEB-INF/views/students.jsp").forward(request, response);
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
                String username = request.getParameter("username");
                String password = request.getParameter("password");
                String dateStr = request.getParameter("enrollmentDate");

                LocalDate enrollmentDate = (dateStr != null && !dateStr.trim().isEmpty())
                        ? LocalDate.parse(dateStr) : LocalDate.now();

                studentService.createStudent(firstName, lastName, email, phone, enrollmentDate, username, password);
                request.setAttribute("successMessage", "Student created successfully!");

            } else if ("update".equals(action)) {
                Long id = Long.parseLong(request.getParameter("id"));
                String firstName = request.getParameter("firstName");
                String lastName = request.getParameter("lastName");
                String email = request.getParameter("email");
                String phone = request.getParameter("phone");
                String dateStr = request.getParameter("enrollmentDate");

                LocalDate enrollmentDate = (dateStr != null && !dateStr.trim().isEmpty())
                        ? LocalDate.parse(dateStr) : null;

                studentService.updateStudent(id, firstName, lastName, email, phone, enrollmentDate);
                request.setAttribute("successMessage", "Student updated successfully!");
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error: " + e.getMessage());
        }

        doGet(request, response);
    }
}
