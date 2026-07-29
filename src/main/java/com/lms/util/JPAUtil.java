package com.lms.util;

import jakarta.persistence.EntityManager;
import jakarta.persistence.EntityManagerFactory;
import jakarta.persistence.Persistence;
import java.util.logging.Level;
import java.util.logging.Logger;

public class JPAUtil {

    private static final Logger LOGGER = Logger.getLogger(JPAUtil.class.getName());
    private static EntityManagerFactory emf;

    static {
        try {
            LOGGER.info("Attempting to initialize PostgreSQL Persistence Unit (LMSPersistenceUnit)...");
            emf = Persistence.createEntityManagerFactory("LMSPersistenceUnit");
            // Test connection
            EntityManager em = emf.createEntityManager();
            em.close();
            LOGGER.info("Successfully connected to PostgreSQL DB!");
        } catch (Exception e) {
            LOGGER.log(Level.WARNING, "Failed to connect to PostgreSQL DB. Falling back to H2 in-memory DB (LMSH2Unit)...", e);
            try {
                emf = Persistence.createEntityManagerFactory("LMSH2Unit");
                LOGGER.info("Successfully initialized H2 in-memory DB persistence unit!");
            } catch (Exception ex) {
                LOGGER.log(Level.SEVERE, "Failed to initialize JPA Persistence Unit!", ex);
                throw new ExceptionInInitializerError(ex);
            }
        }
    }

    public static EntityManager getEntityManager() {
        return emf.createEntityManager();
    }

    public static void close() {
        if (emf != null && emf.isOpen()) {
            emf.close();
        }
    }
}
