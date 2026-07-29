package com.lms.web.servlet;

import com.lms.entity.Attendance;
import com.lms.entity.Course;
import com.lms.entity.Student;
import com.lms.service.AttendanceService;
import com.lms.service.CourseService;
import com.lms.service.StudentService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;
import java.util.List;

@WebServlet("/attendance")
public class AttendanceServlet extends HttpServlet {

    private final AttendanceService attendanceService = new AttendanceService();
    private final StudentService studentService = new StudentService();
    private final CourseService courseService = new CourseService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            try {
                Long id = Long.parseLong(request.getParameter("id"));
                attendanceService.deleteAttendance(id);
                request.setAttribute("successMessage", "Attendance record deleted successfully!");
            } catch (Exception e) {
                request.setAttribute("errorMessage", "Failed to delete attendance record: " + e.getMessage());
            }
        }

        List<Attendance> attendanceList = attendanceService.getAllAttendance();
        List<Student> students = studentService.getAllStudents();
        List<Course> courses = courseService.getAllCourses();

        request.setAttribute("attendanceList", attendanceList);
        request.setAttribute("students", students);
        request.setAttribute("courses", courses);

        request.getRequestDispatcher("/WEB-INF/views/attendance.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            Long studentId = Long.parseLong(request.getParameter("studentId"));
            Long courseId = Long.parseLong(request.getParameter("courseId"));
            String dateStr = request.getParameter("attendanceDate");
            LocalDate date = (dateStr != null && !dateStr.trim().isEmpty()) ? LocalDate.parse(dateStr) : LocalDate.now();
            String status = request.getParameter("status");
            String remarks = request.getParameter("remarks");

            attendanceService.markAttendance(studentId, courseId, date, status, remarks);
            request.setAttribute("successMessage", "Attendance recorded successfully!");
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Error recording attendance: " + e.getMessage());
        }

        doGet(request, response);
    }
}
