package com.lms.service;

import com.lms.dao.AssignmentDAO;
import com.lms.dao.CourseDAO;
import com.lms.entity.Assignment;
import com.lms.entity.Course;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public class AssignmentService {

    private final AssignmentDAO assignmentDAO = new AssignmentDAO();
    private final CourseDAO courseDAO = new CourseDAO();

    public List<Assignment> getAllAssignments() {
        return assignmentDAO.findAllWithCourse();
    }

    public List<Assignment> getAssignmentsByCourse(Long courseId) {
        return assignmentDAO.findByCourseId(courseId);
    }

    public List<Assignment> getAssignmentsForStudent(Long studentId) {
        return assignmentDAO.findForStudentCourses(studentId);
    }

    public Optional<Assignment> getAssignmentById(Long id) {
        return assignmentDAO.findById(id);
    }

    public Assignment createAssignment(Long courseId, String title, String description, LocalDate dueDate, Integer maxScore) {
        Course course = courseDAO.findById(courseId)
                .orElseThrow(() -> new IllegalArgumentException("Course not found ID: " + courseId));

        Assignment assignment = new Assignment(course, title, description, dueDate, maxScore);
        return assignmentDAO.save(assignment);
    }

    public Assignment updateAssignment(Long id, String title, String description, LocalDate dueDate, Integer maxScore) {
        Assignment assignment = assignmentDAO.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Assignment not found ID: " + id));

        assignment.setTitle(title);
        assignment.setDescription(description);
        assignment.setDueDate(dueDate);
        assignment.setMaxScore(maxScore);

        return assignmentDAO.update(assignment);
    }

    public void deleteAssignment(Long id) {
        assignmentDAO.deleteById(id);
    }

    public long getAssignmentCount() {
        return assignmentDAO.count();
    }
}
