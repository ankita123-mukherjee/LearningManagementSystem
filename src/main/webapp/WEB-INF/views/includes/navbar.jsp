<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!-- Sidebar Navigation -->
<div class="app-sidebar">
    <a href="${pageContext.request.contextPath}/dashboard" class="brand-logo">
        <i class="fa-solid fa-graduation-cap"></i>
        <span>Nexus LMS</span>
    </a>

    <div class="nav flex-column mb-auto">
        <a href="${pageContext.request.contextPath}/dashboard" class="nav-link-custom ${param.activePage == 'dashboard' ? 'active' : ''}">
            <i class="fa-solid fa-chart-pie"></i>
            <span>Dashboard</span>
        </a>
        <a href="${pageContext.request.contextPath}/students" class="nav-link-custom ${param.activePage == 'students' ? 'active' : ''}">
            <i class="fa-solid fa-user-graduate"></i>
            <span>Students</span>
        </a>
        <a href="${pageContext.request.contextPath}/trainers" class="nav-link-custom ${param.activePage == 'trainers' ? 'active' : ''}">
            <i class="fa-solid fa-chalkboard-user"></i>
            <span>Trainers</span>
        </a>
        <a href="${pageContext.request.contextPath}/courses" class="nav-link-custom ${param.activePage == 'courses' ? 'active' : ''}">
            <i class="fa-solid fa-book-open"></i>
            <span>Courses</span>
        </a>
        <a href="${pageContext.request.contextPath}/enrollments" class="nav-link-custom ${param.activePage == 'enrollments' ? 'active' : ''}">
            <i class="fa-solid fa-link"></i>
            <span>Enrollments</span>
        </a>
        <a href="${pageContext.request.contextPath}/assignments" class="nav-link-custom ${param.activePage == 'assignments' ? 'active' : ''}">
            <i class="fa-solid fa-list-check"></i>
            <span>Assignments</span>
        </a>
        <a href="${pageContext.request.contextPath}/attendance" class="nav-link-custom ${param.activePage == 'attendance' ? 'active' : ''}">
            <i class="fa-solid fa-calendar-check"></i>
            <span>Attendance</span>
        </a>
    </div>

    <div class="pt-3 border-top border-secondary border-opacity-25">
        <a href="${pageContext.request.contextPath}/logout" class="nav-link-custom text-danger">
            <i class="fa-solid fa-right-from-bracket"></i>
            <span>Sign Out</span>
        </a>
    </div>
</div>

<!-- Main Top Header -->
<div class="top-navbar">
    <div>
        <h1 class="page-title">${param.pageTitle}</h1>
        <small class="text-muted">Enterprise Learning Management Platform</small>
    </div>

    <div class="user-badge">
        <div class="avatar-circle">
            ${sessionScope.username != null ? sessionScope.username.substring(0,1).toUpperCase() : 'U'}
        </div>
        <div>
            <div class="fw-bold text-white small">${sessionScope.username}</div>
            <div class="text-muted" style="font-size: 0.75rem;">
                <span class="badge badge-role">${sessionScope.role}</span>
            </div>
        </div>
    </div>
</div>
