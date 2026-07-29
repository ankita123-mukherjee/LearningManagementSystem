package com.lms.service;

import com.lms.dao.CourseDAO;
import com.lms.dao.TrainerDAO;
import com.lms.entity.Course;
import com.lms.entity.Trainer;

import java.util.List;
import java.util.Optional;

public class CourseService {

    private final CourseDAO courseDAO = new CourseDAO();
    private final TrainerDAO trainerDAO = new TrainerDAO();

    public List<Course> getAllCourses() {
        return courseDAO.findAllWithTrainer();
    }

    public Optional<Course> getCourseById(Long id) {
        return courseDAO.findById(id);
    }

    public List<Course> getCoursesByTrainer(Long trainerId) {
        return courseDAO.findByTrainerId(trainerId);
    }

    public Course createCourse(String title, String description, Integer durationWeeks, Long trainerId) {
        Trainer trainer = null;
        if (trainerId != null) {
            trainer = trainerDAO.findById(trainerId).orElse(null);
        }

        Course course = new Course(title, description, durationWeeks, trainer);
        return courseDAO.save(course);
    }

    public Course updateCourse(Long id, String title, String description, Integer durationWeeks, Long trainerId) {
        Optional<Course> courseOpt = courseDAO.findById(id);
        if (courseOpt.isEmpty()) {
            throw new IllegalArgumentException("Course not found with ID: " + id);
        }

        Course course = courseOpt.get();
        course.setTitle(title);
        course.setDescription(description);
        course.setDurationWeeks(durationWeeks);

        if (trainerId != null) {
            Trainer trainer = trainerDAO.findById(trainerId).orElse(null);
            course.setTrainer(trainer);
        } else {
            course.setTrainer(null);
        }

        return courseDAO.update(course);
    }

    public void deleteCourse(Long id) {
        courseDAO.deleteById(id);
    }

    public long getCourseCount() {
        return courseDAO.count();
    }
}
