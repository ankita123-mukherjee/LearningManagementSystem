package com.lms.dao;

import com.lms.entity.Student;
import com.lms.util.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;

import java.util.List;
import java.util.Optional;

public class StudentDAO extends GenericDAOImpl<Student, Long> {

    public StudentDAO() {
        super(Student.class);
    }

    public List<Student> findAllWithUser() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT DISTINCT s FROM Student s LEFT JOIN FETCH s.user ORDER BY s.id DESC", Student.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Optional<Student> findByUserId(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Student s = em.createQuery("SELECT s FROM Student s WHERE s.user.id = :userId", Student.class)
                    .setParameter("userId", userId)
                    .getSingleResult();
            return Optional.of(s);
        } catch (NoResultException e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }

    public Optional<Student> findByEmail(String email) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Student s = em.createQuery("SELECT s FROM Student s WHERE s.email = :email", Student.class)
                    .setParameter("email", email)
                    .getSingleResult();
            return Optional.of(s);
        } catch (NoResultException e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }
}
