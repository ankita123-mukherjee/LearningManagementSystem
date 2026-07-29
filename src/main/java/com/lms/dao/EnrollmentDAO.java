package com.lms.dao;

import com.lms.entity.Enrollment;
import com.lms.util.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;

import java.util.List;
import java.util.Optional;

public class EnrollmentDAO extends GenericDAOImpl<Enrollment, Long> {

    public EnrollmentDAO() {
        super(Enrollment.class);
    }

    public List<Enrollment> findAllWithDetails() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT e FROM Enrollment e JOIN FETCH e.student JOIN FETCH e.course ORDER BY e.id DESC", Enrollment.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Enrollment> findByStudentId(Long studentId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT e FROM Enrollment e JOIN FETCH e.student JOIN FETCH e.course WHERE e.student.id = :studentId ORDER BY e.id DESC", Enrollment.class)
                    .setParameter("studentId", studentId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Enrollment> findByCourseId(Long courseId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT e FROM Enrollment e JOIN FETCH e.student JOIN FETCH e.course WHERE e.course.id = :courseId ORDER BY e.id DESC", Enrollment.class)
                    .setParameter("courseId", courseId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public boolean isStudentEnrolled(Long studentId, Long courseId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Long count = em.createQuery("SELECT COUNT(e) FROM Enrollment e WHERE e.student.id = :studentId AND e.course.id = :courseId", Long.class)
                    .setParameter("studentId", studentId)
                    .setParameter("courseId", courseId)
                    .getSingleResult();
            return count > 0;
        } finally {
            em.close();
        }
    }

    public Optional<Enrollment> findByStudentAndCourse(Long studentId, Long courseId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Enrollment e = em.createQuery("SELECT e FROM Enrollment e WHERE e.student.id = :studentId AND e.course.id = :courseId", Enrollment.class)
                    .setParameter("studentId", studentId)
                    .setParameter("courseId", courseId)
                    .getSingleResult();
            return Optional.of(e);
        } catch (NoResultException ex) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }
}
