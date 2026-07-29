<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - Enterprise Learning Management System</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.2/css/all.min.css" rel="stylesheet">
    <link href="${pageContext.request.contextPath}/assets/css/style.css" rel="stylesheet">
</head>
<body>

<div class="login-container">
    <div class="glass-card login-card text-center">
        <div class="brand-logo justify-content-center fs-3 mb-1">
            <i class="fa-solid fa-graduation-cap"></i>
            <span>Nexus LMS</span>
        </div>
        <p class="text-muted mb-4 fs-7">Enterprise Training & Management System</p>

        <c:if test="${not empty error}">
            <div class="alert alert-danger alert-dismissible fade show text-start small mb-4" role="alert">
                <i class="fa-solid fa-circle-exclamation me-2"></i> ${error}
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <c:if test="${param.msg == 'logged_out'}">
            <div class="alert alert-info alert-dismissible fade show text-start small mb-4" role="alert">
                <i class="fa-solid fa-circle-info me-2"></i> You have been successfully signed out.
                <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/login" method="post" class="text-start">
            <div class="mb-3">
                <label class="form-label" for="username">Username</label>
                <div class="input-group">
                    <span class="input-group-text bg-dark text-muted border-secondary border-opacity-25"><i class="fa-solid fa-user"></i></span>
                    <input type="text" id="username" name="username" class="form-control" value="${username != null ? username : 'admin'}" placeholder="Enter username" required autofocus>
                </div>
            </div>

            <div class="mb-4">
                <label class="form-label" for="password">Password</label>
                <div class="input-group">
                    <span class="input-group-text bg-dark text-muted border-secondary border-opacity-25"><i class="fa-solid fa-lock"></i></span>
                    <input type="password" id="password" name="password" class="form-control" value="admin123" placeholder="Enter password" required>
                </div>
            </div>

            <button type="submit" class="btn btn-primary-custom w-100 py-2 fs-6">
                <i class="fa-solid fa-right-to-bracket me-2"></i> Sign In to Portal
            </button>
        </form>

        <div class="mt-4 pt-3 border-top border-secondary border-opacity-25 text-start">
            <small class="text-muted d-block mb-1"><strong class="text-white">Demo Credentials:</strong></small>
            <div class="d-flex flex-wrap gap-2 small">
                <span class="badge badge-role">Admin: admin / admin123</span>
                <span class="badge badge-role">Trainer: trainer_alex / admin123</span>
                <span class="badge badge-role">Student: student_john / admin123</span>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
