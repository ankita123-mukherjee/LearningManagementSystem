<jsp:include page="/WEB-INF/views/includes/header.jsp">
    <jsp:param name="title" value="Dashboard - LMS"/>
</jsp:include>

<jsp:include page="/WEB-INF/views/includes/navbar.jsp">
    <jsp:param name="activePage" value="dashboard"/>
    <jsp:param name="pageTitle" value="Dashboard Overview"/>
</jsp:include>

<div class="main-wrapper">
    <!-- Stat Cards Row -->
    <div class="row g-4 mb-5">
        <div class="col-xl-3 col-md-6">
            <div class="glass-card stat-card">
                <div class="stat-icon">
                    <i class="fa-solid fa-user-graduate"></i>
                </div>
                <div class="stat-value">${totalStudents}</div>
                <div class="stat-label">Total Students</div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="glass-card stat-card">
                <div class="stat-icon" style="background: rgba(236, 72, 153, 0.12); color: #ec4899;">
                    <i class="fa-solid fa-chalkboard-user"></i>
                </div>
                <div class="stat-value">${totalTrainers}</div>
                <div class="stat-label">Active Trainers</div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="glass-card stat-card">
                <div class="stat-icon" style="background: rgba(20, 184, 166, 0.12); color: #14b8a6;">
                    <i class="fa-solid fa-book-open"></i>
                </div>
                <div class="stat-value">${totalCourses}</div>
                <div class="stat-label">Offered Courses</div>
            </div>
        </div>
        <div class="col-xl-3 col-md-6">
            <div class="glass-card stat-card">
                <div class="stat-icon" style="background: rgba(168, 85, 247, 0.12); color: #a855f7;">
                    <i class="fa-solid fa-link"></i>
                </div>
                <div class="stat-value">${totalEnrollments}</div>
                <div class="stat-label">Active Enrollments</div>
            </div>
        </div>
    </div>

    <!-- Main Content Section -->
    <div class="row g-4">
        <!-- Recent Courses -->
        <div class="col-lg-7">
            <div class="glass-card p-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="m-0 font-weight-bold text-white"><i class="fa-solid fa-layer-group text-indigo me-2"></i> Active Courses</h5>
                    <a href="${pageContext.request.contextPath}/courses" class="btn btn-sm btn-glass">View All</a>
                </div>
                <div class="table-responsive">
                    <table class="table custom-table">
                        <thead>
                            <tr>
                                <th>Course Title</th>
                                <th>Trainer</th>
                                <th>Duration</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach items="${recentCourses}" var="course">
                                <tr>
                                    <td class="fw-bold text-white">${course.title}</td>
                                    <td>${course.trainer != null ? course.trainer.fullName : 'Unassigned'}</td>
                                    <td><span class="badge bg-dark border border-secondary">${course.durationWeeks} Weeks</span></td>
                                </tr>
                            </c:forEach>
                            <c:if test="${empty recentCourses}">
                                <tr><td colspan="3" class="text-center text-muted py-3">No courses available.</td></tr>
                            </c:if>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- Recent Enrollments -->
        <div class="col-lg-5">
            <div class="glass-card p-4 h-100">
                <div class="d-flex justify-content-between align-items-center mb-4">
                    <h5 class="m-0 font-weight-bold text-white"><i class="fa-solid fa-clock-rotate-left me-2"></i> Recent Enrollments</h5>
                    <a href="${pageContext.request.contextPath}/enrollments" class="btn btn-sm btn-glass">View All</a>
                </div>
                <div class="list-group list-group-flush bg-transparent">
                    <c:forEach items="${recentEnrollments}" var="e">
                        <div class="list-group-item bg-transparent text-white border-secondary border-opacity-25 px-0 py-3 d-flex justify-content-between align-items-center">
                            <div>
                                <div class="fw-bold text-white">${e.student.fullName}</div>
                                <small class="text-muted">${e.course.title}</small>
                            </div>
                            <span class="badge badge-active">${e.status}</span>
                        </div>
                    </c:forEach>
                    <c:if test="${empty recentEnrollments}">
                        <div class="text-center text-muted py-3">No enrollments recorded yet.</div>
                    </c:if>
                </div>
            </div>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
