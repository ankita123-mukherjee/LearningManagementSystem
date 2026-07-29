package com.lms.service;

import com.lms.entity.Course;
import com.lms.entity.Student;
import com.lms.entity.Trainer;
import org.junit.jupiter.api.BeforeAll;
import org.junit.jupiter.api.Test;

import java.time.LocalDate;
import java.util.List;

import static org.junit.jupiter.api.Assertions.*;

public class LMSServiceTest {

    private static StudentService studentService;
    private static TrainerService trainerService;
    private static CourseService courseService;

    @BeforeAll
    public static void setUp() {
        studentService = new StudentService();
        trainerService = new TrainerService();
        courseService = new CourseService();
    }

    @Test
    public void testCreateStudent() {
        String testEmail = "test.student_" + System.currentTimeMillis() + "@lms.com";
        Student s = studentService.createStudent("Test", "User", testEmail, "1234567890", LocalDate.now(), null, null);
        assertNotNull(s.getId());
        assertEquals("Test User", s.getFullName());
    }

    @Test
    public void testCreateTrainerAndCourse() {
        String testEmail = "test.trainer_" + System.currentTimeMillis() + "@lms.com";
        Trainer t = trainerService.createTrainer("Master", "Yoda", testEmail, "999888777", "Jedi Architecture", null, null);
        assertNotNull(t.getId());

        Course c = courseService.createCourse("Force Guided JPA", "Advanced ORM techniques", 12, t.getId());
        assertNotNull(c.getId());
        assertEquals("Force Guided JPA", c.getTitle());
    }
}
