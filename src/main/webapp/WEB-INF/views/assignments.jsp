<jsp:include page="/WEB-INF/views/includes/header.jsp">
    <jsp:param name="title" value="Assignment Management - LMS"/>
</jsp:include>

<jsp:include page="/WEB-INF/views/includes/navbar.jsp">
    <jsp:param name="activePage" value="assignments"/>
    <jsp:param name="pageTitle" value="Course Assignments"/>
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
                    <input type="text" class="form-control table-search" data-table="assignmentsTable" placeholder="Search assignments by title or course...">
                </div>
            </div>
            <div class="col-md-6 text-md-end">
                <button type="button" class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#addAssignmentModal">
                    <i class="fa-solid fa-plus me-2"></i> Create Assignment
                </button>
            </div>
        </div>
    </div>

    <div class="glass-card p-4">
        <div class="table-responsive">
            <table class="table custom-table" id="assignmentsTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Assignment Title</th>
                        <th>Course</th>
                        <th>Due Date</th>
                        <th>Max Score</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${assignments}" var="a">
                        <tr>
                            <td class="text-muted fw-bold">#${a.id}</td>
                            <td class="fw-bold text-white">
                                ${a.title}
                                <div class="small text-muted">${a.description}</div>
                            </td>
                            <td><span class="badge bg-dark border border-secondary">${a.course.title}</span></td>
                            <td><i class="fa-regular fa-calendar me-1 text-warning"></i> ${a.dueDate}</td>
                            <td class="fw-bold text-success">${a.maxScore} Pts</td>
                            <td class="text-end">
                                <button type="button" class="btn btn-sm btn-glass me-1" 
                                        onclick="editAssignment(${a.id}, '${a.title}', '${a.description}', '${a.dueDate}', ${a.maxScore})">
                                    <i class="fa-solid fa-pen-to-square text-info"></i>
                                </button>
                                <a href="${pageContext.request.contextPath}/assignments?action=delete&id=${a.id}" 
                                   class="btn btn-sm btn-glass text-danger" onclick="return confirmDelete('Delete this assignment?');">
                                    <i class="fa-solid fa-trash-can"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty assignments}">
                        <tr><td colspan="6" class="text-center text-muted py-4">No assignments published.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal: Add Assignment -->
<div class="modal fade" id="addAssignmentModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/assignments" method="post">
                <input type="hidden" name="action" value="create">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-list-check text-primary me-2"></i> Create Assignment</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Course</label>
                        <select name="courseId" class="form-select" required>
                            <option value="">-- Select Course --</option>
                            <c:forEach items="${courses}" var="c">
                                <option value="${c.id}">${c.title}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Assignment Title</label>
                        <input type="text" name="title" class="form-control" required placeholder="e.g. Hibernate Mapping Project">
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Description / Instructions</label>
                        <textarea name="description" class="form-control" rows="3" placeholder="Assignment requirements..."></textarea>
                    </div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Due Date</label>
                            <input type="date" name="dueDate" class="form-control" required>
                        </div>
                        <div class="col-6">
                            <label class="form-label">Max Score</label>
                            <input type="number" name="maxScore" class="form-control" required value="100" min="1">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Publish Assignment</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: Edit Assignment -->
<div class="modal fade" id="editAssignmentModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/assignments" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" id="editAssignmentId">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-pen-to-square text-info me-2"></i> Edit Assignment</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Assignment Title</label>
                        <input type="text" name="title" id="editAssignmentTitle" class="form-control" required>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Description / Instructions</label>
                        <textarea name="description" id="editAssignmentDescription" class="form-control" rows="3"></textarea>
                    </div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Due Date</label>
                            <input type="date" name="dueDate" id="editAssignmentDueDate" class="form-control" required>
                        </div>
                        <div class="col-6">
                            <label class="form-label">Max Score</label>
                            <input type="number" name="maxScore" id="editAssignmentMaxScore" class="form-control" required min="1">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Update Assignment</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function editAssignment(id, title, description, dueDate, maxScore) {
    document.getElementById('editAssignmentId').value = id;
    document.getElementById('editAssignmentTitle').value = title;
    document.getElementById('editAssignmentDescription').value = description;
    document.getElementById('editAssignmentDueDate').value = dueDate;
    document.getElementById('editAssignmentMaxScore').value = maxScore;
    new bootstrap.Modal(document.getElementById('editAssignmentModal')).show();
}
</script>

<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
