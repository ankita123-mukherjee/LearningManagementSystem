package com.lms.service;

import com.lms.dao.AttendanceDAO;
import com.lms.dao.CourseDAO;
import com.lms.dao.StudentDAO;
import com.lms.entity.Attendance;
import com.lms.entity.Course;
import com.lms.entity.Student;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public class AttendanceService {

    private final AttendanceDAO attendanceDAO = new AttendanceDAO();
    private final StudentDAO studentDAO = new StudentDAO();
    private final CourseDAO courseDAO = new CourseDAO();

    public List<Attendance> getAllAttendance() {
        return attendanceDAO.findAllWithDetails();
    }

    public List<Attendance> getAttendanceByCourse(Long courseId) {
        return attendanceDAO.findByCourseId(courseId);
    }

    public List<Attendance> getAttendanceByStudent(Long studentId) {
        return attendanceDAO.findByStudentId(studentId);
    }

    public Attendance markAttendance(Long studentId, Long courseId, LocalDate date, String status, String remarks) {
        Student student = studentDAO.findById(studentId)
                .orElseThrow(() -> new IllegalArgumentException("Student not found ID: " + studentId));
        Course course = courseDAO.findById(courseId)
                .orElseThrow(() -> new IllegalArgumentException("Course not found ID: " + courseId));

        Optional<Attendance> existing = attendanceDAO.findByStudentCourseAndDate(studentId, courseId, date);
        if (existing.isPresent()) {
            Attendance a = existing.get();
            a.setStatus(status);
            a.setRemarks(remarks);
            return attendanceDAO.update(a);
        } else {
            Attendance a = new Attendance(student, course, date, status, remarks);
            return attendanceDAO.save(a);
        }
    }

    public void deleteAttendance(Long id) {
        attendanceDAO.deleteById(id);
    }

    public long getAttendanceCount() {
        return attendanceDAO.count();
    }
}
