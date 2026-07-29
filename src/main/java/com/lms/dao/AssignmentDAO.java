package com.lms.dao;

import com.lms.entity.Assignment;
import com.lms.util.JPAUtil;
import jakarta.persistence.EntityManager;

import java.util.List;

public class AssignmentDAO extends GenericDAOImpl<Assignment, Long> {

    public AssignmentDAO() {
        super(Assignment.class);
    }

    public List<Assignment> findAllWithCourse() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT a FROM Assignment a JOIN FETCH a.course ORDER BY a.dueDate ASC", Assignment.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Assignment> findByCourseId(Long courseId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT a FROM Assignment a JOIN FETCH a.course WHERE a.course.id = :courseId ORDER BY a.dueDate ASC", Assignment.class)
                    .setParameter("courseId", courseId)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public List<Assignment> findForStudentCourses(Long studentId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            String hql = "SELECT a FROM Assignment a JOIN FETCH a.course c WHERE c.id IN " +
                         "(SELECT e.course.id FROM Enrollment e WHERE e.student.id = :studentId AND e.status = 'ACTIVE') " +
                         "ORDER BY a.dueDate ASC";
            return em.createQuery(hql, Assignment.class)
                    .setParameter("studentId", studentId)
                    .getResultList();
        } finally {
            em.close();
        }
    }
}
