package com.lms.dao;

import com.lms.entity.Attendance;
import com.lms.util.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;

import java.time.LocalDate;
import java.util.List;
import java.util.Optional;

public class AttendanceDAO extends GenericDAOImpl<Attendance, Long> {

    public AttendanceDAO() {
        super(Attendance.class);
    }

    public List<Attendance> findAllWithDetails() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT a FROM Attendance a JOIN FETCH a.student JOIN FETCH a.course ORDER BY a.attendanceDate DESC", Attendance.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Attendance> findByCourseId(Long courseId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT a FROM Attendance a JOIN FETCH a.student JOIN FETCH a.course WHERE a.course.id = :courseId ORDER BY a.attendanceDate DESC", Attendance.class)
                    .setParameter("courseId", courseId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Attendance> findByStudentId(Long studentId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT a FROM Attendance a JOIN FETCH a.student JOIN FETCH a.course WHERE a.student.id = :studentId ORDER BY a.attendanceDate DESC", Attendance.class)
                    .setParameter("studentId", studentId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Optional<Attendance> findByStudentCourseAndDate(Long studentId, Long courseId, LocalDate date) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Attendance a = em.createQuery("SELECT a FROM Attendance a WHERE a.student.id = :studentId AND a.course.id = :courseId AND a.attendanceDate = :date", Attendance.class)
                    .setParameter("studentId", studentId)
                    .setParameter("courseId", courseId)
                    .setParameter("date", date)
                    .getSingleResult();
            return Optional.of(a);
        } catch (NoResultException e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }
}
