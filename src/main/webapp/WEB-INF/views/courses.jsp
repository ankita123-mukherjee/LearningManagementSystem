<jsp:include page="/WEB-INF/views/includes/header.jsp">
    <jsp:param name="title" value="Course Management - LMS"/>
</jsp:include>

<jsp:include page="/WEB-INF/views/includes/navbar.jsp">
    <jsp:param name="activePage" value="courses"/>
    <jsp:param name="pageTitle" value="Course Catalog & Management"/>
</jsp:include>

<div class="main-wrapper">
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success alert-dismissible fade show small" role="alert">
            <i class="fa-solid fa-circle-check me-2"></i> ${successMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-danger alert-dismissible fade show small" role="alert">
            <i class="fa-solid fa-triangle-exclamation me-2"></i> ${errorMessage}
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </c:if>

    <div class="glass-card p-4 mb-4">
        <div class="row align-items-center g-3">
            <div class="col-md-6">
                <div class="input-group">
                    <span class="input-group-text bg-dark border-secondary border-opacity-25 text-muted"><i class="fa-solid fa-magnifying-glass"></i></span>
                    <input type="text" class="form-control table-search" data-table="coursesTable" placeholder="Search courses by title or trainer...">
                </div>
            </div>
            <div class="col-md-6 text-md-end">
                <button type="button" class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#addCourseModal">
                    <i class="fa-solid fa-plus me-2"></i> Create New Course
                </button>
            </div>
        </div>
    </div>

    <div class="glass-card p-4">
        <div class="table-responsive">
            <table class="table custom-table" id="coursesTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Course Title</th>
                        <th>Description</th>
                        <th>Duration</th>
                        <th>Assigned Trainer</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${courses}" var="c">
                        <tr>
                            <td class="text-muted fw-bold">#${c.id}</td>
                            <td class="fw-bold text-white">${c.title}</td>
                            <td class="small text-muted" style="max-width: 300px;">${c.description}</td>
                            <td><span class="badge bg-dark border border-secondary">${c.durationWeeks} Weeks</span></td>
                            <td>
                                <c:choose>
                                    <c:when test="${c.trainer != null}">
                                        <span class="badge badge-role"><i class="fa-solid fa-user-tie me-1"></i> ${c.trainer.fullName}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">Unassigned</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-end">
                                <button type="button" class="btn btn-sm btn-glass me-1" 
                                        onclick="editCourse(${c.id}, '${c.title}', '${c.description}', ${c.durationWeeks}, ${c.trainer != null ? c.trainer.id : ''})">
                                    <i class="fa-solid fa-pen-to-square text-info"></i>
                                </button>
                                <a href="${pageContext.request.contextPath}/courses?action=delete&id=${c.id}" 
                                   class="btn btn-sm btn-glass text-danger" onclick="return confirmDelete('Are you sure you want to delete course ${c.title}?');">
                                    <i class="fa-solid fa-trash-can"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty courses}">
                        <tr><td colspan="6" class="text-center text-muted py-4">No courses added yet.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal: Add Course -->
<div class="modal fade" id="addCourseModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/courses" method="post">
                <input type="hidden" name="action" value="create">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-book-medical text-primary me-2"></i> Create Course</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Course Title</label>
                        <input type="text" name="title" class="form-control" required placeholder="e.g. Java 17 & Hibernate ORM">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Course Description</label>
                        <textarea name="description" class="form-control" rows="3" placeholder="Provide course overview..."></textarea>
                    </div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Duration (Weeks)</label>
                            <input type="number" name="durationWeeks" class="form-control" required min="1" value="6">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Assign Trainer</label>
                            <select name="trainerId" class="form-select">
                                <option value="">-- Select Trainer --</option>
                                <c:forEach items="${trainers}" var="t">
                                    <option value="${t.id}">${t.fullName} (${t.specialization})</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Save Course</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: Edit Course -->
<div class="modal fade" id="editCourseModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/courses" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" id="editCourseId">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-pen-to-square text-info me-2"></i> Edit Course</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Course Title</label>
                        <input type="text" name="title" id="editCourseTitle" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Course Description</label>
                        <textarea name="description" id="editCourseDescription" class="form-control" rows="3"></textarea>
                    </div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Duration (Weeks)</label>
                            <input type="number" name="durationWeeks" id="editCourseDuration" class="form-control" required min="1">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Assign Trainer</label>
                            <select name="trainerId" id="editCourseTrainer" class="form-select">
                                <option value="">-- Select Trainer --</option>
                                <c:forEach items="${trainers}" var="t">
                                    <option value="${t.id}">${t.fullName}</option>
                                </c:forEach>
                            </select>
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Update Course</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function editCourse(id, title, description, durationWeeks, trainerId) {
    document.getElementById('editCourseId').value = id;
    document.getElementById('editCourseTitle').value = title;
    document.getElementById('editCourseDescription').value = description;
    document.getElementById('editCourseDuration').value = durationWeeks;
    document.getElementById('editCourseTrainer').value = trainerId || '';
    new bootstrap.Modal(document.getElementById('editCourseModal')).show();
}
</script>

<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
