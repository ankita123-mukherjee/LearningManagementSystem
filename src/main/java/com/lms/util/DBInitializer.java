package com.lms.util;

import com.lms.entity.*;
import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityTransaction;

import java.time.LocalDate;
import java.util.logging.Level;
import java.util.logging.Logger;

public class DBInitializer {

    private static final Logger LOGGER = Logger.getLogger(DBInitializer.class.getName());

    public static void initializeDatabase() {
        EntityManager em = JPAUtil.getEntityManager();
        EntityTransaction tx = null;

        try {
            Long userCount = em.createQuery("SELECT COUNT(u) FROM User u", Long.class).getSingleResult();
            if (userCount > 0) {
                LOGGER.info("Database already contains data. Skipping auto-seeding.");
                return;
            }

            LOGGER.info("Seeding initial LMS demo data...");
            tx = em.getTransaction();
            tx.begin();

            String defaultHashedPassword = PasswordUtil.hashPassword("admin123");

            // 1. Users & Profiles
            User adminUser = new User("admin", defaultHashedPassword, "admin@lms.com", Role.ADMIN);
            em.persist(adminUser);

            User trainer1User = new User("trainer_alex", defaultHashedPassword, "alex.rivera@lms.com", Role.TRAINER);
            em.persist(trainer1User);
            Trainer trainer1 = new Trainer(trainer1User, "Alex", "Rivera", "alex.rivera@lms.com", "+1-555-0192", "Java Enterprise & Hibernate ORM");
            em.persist(trainer1);

            User trainer2User = new User("trainer_sarah", defaultHashedPassword, "sarah.connor@lms.com", Role.TRAINER);
            em.persist(trainer2User);
            Trainer trainer2 = new Trainer(trainer2User, "Sarah", "Connor", "sarah.connor@lms.com", "+1-555-0193", "PostgreSQL Database Architecture");
            em.persist(trainer2);

            User student1User = new User("student_john", defaultHashedPassword, "john.doe@lms.com", Role.STUDENT);
            em.persist(student1User);
            Student student1 = new Student(student1User, "John", "Doe", "john.doe@lms.com", "+1-555-0101", LocalDate.of(2026, 1, 15));
            em.persist(student1);

            User student2User = new User("student_emma", defaultHashedPassword, "emma.watson@lms.com", Role.STUDENT);
            em.persist(student2User);
            Student student2 = new Student(student2User, "Emma", "Watson", "emma.watson@lms.com", "+1-555-0102", LocalDate.of(2026, 2, 1));
            em.persist(student2);

            // 2. Courses
            Course course1 = new Course("Java 17 & Hibernate ORM Masterclass", "Comprehensive guide to building enterprise Java applications using modern JPA, Hibernate, and Servlets.", 8, trainer1);
            em.persist(course1);

            Course course2 = new Course("PostgreSQL Relational DB Design", "Master indexing, query optimization, JPQL, and database normalisation.", 6, trainer2);
            em.persist(course2);

            Course course3 = new Course("Full Stack Web Architecture with JSP & Bootstrap 5", "Build dynamic enterprise portals with server-side rendering and responsive Bootstrap components.", 4, trainer1);
            em.persist(course3);

            // 3. Enrollments
            Enrollment e1 = new Enrollment(student1, course1, LocalDate.of(2026, 1, 20), "ACTIVE", "A");
            em.persist(e1);

            Enrollment e2 = new Enrollment(student1, course2, LocalDate.of(2026, 2, 5), "ACTIVE", "B+");
            em.persist(e2);

            Enrollment e3 = new Enrollment(student2, course1, LocalDate.of(2026, 2, 10), "ACTIVE", "A+");
            em.persist(e3);

            // 4. Assignments
            Assignment a1 = new Assignment(course1, "Hibernate Entity Mapping Project", "Design @OneToMany and @ManyToMany relationships for an E-commerce system.", LocalDate.of(2026, 8, 15), 100);
            em.persist(a1);

            Assignment a2 = new Assignment(course1, "JPA Criteria Query Challenge", "Implement dynamic filtering using CriteriaBuilder and HQL.", LocalDate.of(2026, 8, 30), 100);
            em.persist(a2);

            Assignment a3 = new Assignment(course2, "Database Indexing & Query Tuning", "Analyze EXPLAIN ANALYZE execution plans for PostgreSQL.", LocalDate.of(2026, 8, 20), 50);
            em.persist(a3);

            // 5. Attendance
            Attendance att1 = new Attendance(student1, course1, LocalDate.of(2026, 7, 25), "PRESENT", "On time");
            em.persist(att1);

            Attendance att2 = new Attendance(student1, course1, LocalDate.of(2026, 7, 26), "PRESENT", "Active participation");
            em.persist(att2);

            Attendance att3 = new Attendance(student2, course1, LocalDate.of(2026, 7, 25), "PRESENT", "On time");
            em.persist(att3);

            Attendance att4 = new Attendance(student2, course1, LocalDate.of(2026, 7, 26), "LATE", "Traffic delay");
            em.persist(att4);

            tx.commit();
            LOGGER.info("Database seeding completed successfully!");

        } catch (Exception e) {
            if (tx != null && tx.isActive()) {
                tx.rollback();
            }
            LOGGER.log(Level.SEVERE, "Error seeding initial database content", e);
        } finally {
            em.close();
        }
    }
}
