package com.lms.service;

import com.lms.dao.CourseDAO;
import com.lms.dao.EnrollmentDAO;
import com.lms.dao.StudentDAO;
import com.lms.entity.Course;
import com.lms.entity.Enrollment;
import com.lms.entity.Student;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public class EnrollmentService {

    private final EnrollmentDAO enrollmentDAO = new EnrollmentDAO();
    private final StudentDAO studentDAO = new StudentDAO();
    private final CourseDAO courseDAO = new CourseDAO();

    public List<Enrollment> getAllEnrollments() {
        return enrollmentDAO.findAllWithDetails();
    }

    public List<Enrollment> getEnrollmentsByStudent(Long studentId) {
        return enrollmentDAO.findByStudentId(studentId);
    }

    public List<Enrollment> getEnrollmentsByCourse(Long courseId) {
        return enrollmentDAO.findByCourseId(courseId);
    }

    public Enrollment enrollStudent(Long studentId, Long courseId, String status, String grade) {
        if (enrollmentDAO.isStudentEnrolled(studentId, courseId)) {
            throw new IllegalArgumentException("Student is already enrolled in this course!");
        }

        Student student = studentDAO.findById(studentId)
                .orElseThrow(() -> new IllegalArgumentException("Student not found ID: " + studentId));
        Course course = courseDAO.findById(courseId)
                .orElseThrow(() -> new IllegalArgumentException("Course not found ID: " + courseId));

        Enrollment enrollment = new Enrollment(student, course, LocalDate.now(), status, grade);
        return enrollmentDAO.save(enrollment);
    }

    public Enrollment updateEnrollmentStatus(Long enrollmentId, String status, String grade) {
        Optional<Enrollment> opt = enrollmentDAO.findById(enrollmentId);
        if (opt.isEmpty()) {
            throw new IllegalArgumentException("Enrollment record not found ID: " + enrollmentId);
        }

        Enrollment e = opt.get();
        if (status != null && !status.trim().isEmpty()) {
            e.setStatus(status);
        }
        if (grade != null) {
            e.setGrade(grade);
        }

        return enrollmentDAO.update(e);
    }

    public void cancelEnrollment(Long enrollmentId) {
        enrollmentDAO.deleteById(enrollmentId);
    }

    public long getEnrollmentCount() {
        return enrollmentDAO.count();
    }
}
