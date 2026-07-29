package com.lms.web.listener;

import com.lms.util.DBInitializer;
import com.lms.util.JPAUtil;
import jakarta.servlet.ServletContextEvent;
import jakarta.servlet.ServletContextListener;
import jakarta.servlet.annotation.WebListener;
import java.util.logging.Logger;

@WebListener
public class AppServletContextListener implements ServletContextListener {

    private static final Logger LOGGER = Logger.getLogger(AppServletContextListener.class.getName());

    @Override
    public void contextInitialized(ServletContextEvent sce) {
        LOGGER.info("LMS Application context initializing...");
        try {
            DBInitializer.initializeDatabase();
            LOGGER.info("LMS Application started successfully!");
        } catch (Exception e) {
            LOGGER.severe("Failed to initialize database: " + e.getMessage());
        }
    }

    @Override
    public void contextDestroyed(ServletContextEvent sce) {
        LOGGER.info("LMS Application context destroying...");
        JPAUtil.close();
    }
}
