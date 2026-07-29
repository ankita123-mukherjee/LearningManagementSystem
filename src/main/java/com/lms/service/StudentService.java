package com.lms.service;

import com.lms.dao.StudentDAO;
import com.lms.dao.UserDAO;
import com.lms.entity.Role;
import com.lms.entity.Student;
import com.lms.entity.User;
import com.lms.util.PasswordUtil;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public class StudentService {

    private final StudentDAO studentDAO = new StudentDAO();
    private final UserDAO userDAO = new UserDAO();

    public List<Student> getAllStudents() {
        return studentDAO.findAllWithUser();
    }

    public Optional<Student> getStudentById(Long id) {
        return studentDAO.findById(id);
    }

    public Optional<Student> getStudentByUserId(Long userId) {
        return studentDAO.findByUserId(userId);
    }

    public Student createStudent(String firstName, String lastName, String email, String phone, LocalDate enrollmentDate, String username, String rawPassword) {
        if (studentDAO.findByEmail(email).isPresent()) {
            throw new IllegalArgumentException("Student email already exists: " + email);
        }

        User user = null;
        if (username != null && !username.trim().isEmpty() && rawPassword != null && !rawPassword.trim().isEmpty()) {
            String hashedPassword = PasswordUtil.hashPassword(rawPassword);
            user = new User(username, hashedPassword, email, Role.STUDENT);
            user = userDAO.save(user);
        }

        Student student = new Student(user, firstName, lastName, email, phone, enrollmentDate);
        return studentDAO.save(student);
    }

    public Student updateStudent(Long id, String firstName, String lastName, String email, String phone, LocalDate enrollmentDate) {
        Optional<Student> existingOpt = studentDAO.findById(id);
        if (existingOpt.isEmpty()) {
            throw new IllegalArgumentException("Student not found with ID: " + id);
        }

        Student student = existingOpt.get();
        student.setFirstName(firstName);
        student.setLastName(lastName);
        student.setEmail(email);
        student.setPhone(phone);
        if (enrollmentDate != null) {
            student.setEnrollmentDate(enrollmentDate);
        }

        if (student.getUser() != null) {
            student.getUser().setEmail(email);
        }

        return studentDAO.update(student);
    }

    public void deleteStudent(Long id) {
        studentDAO.deleteById(id);
    }

    public long getStudentCount() {
        return studentDAO.count();
    }
}
