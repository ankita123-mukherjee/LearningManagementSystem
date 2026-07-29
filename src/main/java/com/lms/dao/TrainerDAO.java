package com.lms.dao;

import com.lms.entity.Trainer;
import com.lms.util.JPAUtil;
import jakarta.persistence.EntityManager;
import jakarta.persistence.NoResultException;

import java.util.List;
import java.util.Optional;

public class TrainerDAO extends GenericDAOImpl<Trainer, Long> {

    public TrainerDAO() {
        super(Trainer.class);
    }

    public List<Trainer> findAllWithUser() {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            return em.createQuery("SELECT DISTINCT t FROM Trainer t LEFT JOIN FETCH t.user ORDER BY t.id DESC", Trainer.class)
                    .getResultList();
        } finally {
            em.close();
        }
    }

    public Optional<Trainer> findByUserId(Long userId) {
        EntityManager em = JPAUtil.getEntityManager();
        try {
            Trainer t = em.createQuery("SELECT t FROM Trainer t WHERE t.user.id = :userId", Trainer.class)
                    .setParameter("userId", userId)
                    .getSingleResult();
            return Optional.of(t);
        } catch (NoResultException e) {
            return Optional.empty();
        } finally {
            em.close();
        }
    }
}
