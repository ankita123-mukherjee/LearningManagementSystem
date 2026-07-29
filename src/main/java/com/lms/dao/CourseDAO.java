package com.lms.dao;

import com.lms.entity.Course;
import com.lms.util.JPAUtil;
import jakarta.persistence.EntityManager;

import java.util.List;

public class CourseDAO extends GenericDAOImpl<Course, Long> {

    public CourseDAO() {
        super(Course.class);
    }

    public List<Course> findAllWithTrainer() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT DISTINCT c FROM Course c LEFT JOIN FETCH c.trainer ORDER BY c.id DESC", Course.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Course> findByTrainerId(Long trainerId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT DISTINCT c FROM Course c LEFT JOIN FETCH c.trainer WHERE c.trainer.id = :trainerId ORDER BY c.id DESC", Course.class)
                    .setParameter("trainerId", trainerId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
