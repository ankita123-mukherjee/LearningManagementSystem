<jsp:include page="/WEB-INF/views/includes/header.jsp">
    <jsp:param name="title" value="Enrollment Management - LMS"/>
</jsp:include>

<jsp:include page="/WEB-INF/views/includes/navbar.jsp">
    <jsp:param name="activePage" value="enrollments"/>
    <jsp:param name="pageTitle" value="Course Enrollments"/>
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
                    <input type="text" class="form-control table-search" data-table="enrollmentsTable" placeholder="Search by student name or course...">
                </div>
            </div>
            <div class="col-md-6 text-md-end">
                <button type="button" class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#enrollModal">
                    <i class="fa-solid fa-link me-2"></i> Enroll Student in Course
                </button>
            </div>
        </div>
    </div>

    <div class="glass-card p-4">
        <div class="table-responsive">
            <table class="table custom-table" id="enrollmentsTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student</th>
                        <th>Course</th>
                        <th>Enrollment Date</th>
                        <th>Status</th>
                        <th>Grade</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${enrollments}" var="e">
                        <tr>
                            <td class="text-muted fw-bold">#${e.id}</td>
                            <td class="fw-bold text-white">${e.student.fullName}</td>
                            <td>${e.course.title}</td>
                            <td>${e.enrollmentDate}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${e.status == 'ACTIVE'}"><span class="badge badge-active">ACTIVE</span></c:when>
                                    <c:when test="${e.status == 'COMPLETED'}"><span class="badge badge-completed">COMPLETED</span></c:when>
                                    <c:otherwise><span class="badge badge-dropped">DROPPED</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td><span class="badge bg-dark border border-secondary">${e.grade != null ? e.grade : 'Pending'}</span></td>
                            <td class="text-end">
                                <button type="button" class="btn btn-sm btn-glass me-1" 
                                        onclick="editEnrollment(${e.id}, '${e.status}', '${e.grade != null ? e.grade : ''}')">
                                    <i class="fa-solid fa-pen-to-square text-info"></i>
                                </button>
                                <a href="${pageContext.request.contextPath}/enrollments?action=delete&id=${e.id}" 
                                   class="btn btn-sm btn-glass text-danger" onclick="return confirmDelete('Remove this enrollment record?');">
                                    <i class="fa-solid fa-trash-can"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty enrollments}">
                        <tr><td colspan="7" class="text-center text-muted py-4">No enrollment records found.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal: Enroll Student -->
<div class="modal fade" id="enrollModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/enrollments" method="post">
                <input type="hidden" name="action" value="enroll">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-graduation-cap text-primary me-2"></i> Course Enrollment</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Select Student</label>
                        <select name="studentId" class="form-select" required>
                            <option value="">-- Choose Student --</option>
                            <c:forEach items="${students}" var="s">
                                <option value="${s.id}">${s.fullName} (${s.email})</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Select Course</label>
                        <select name="courseId" class="form-select" required>
                            <option value="">-- Choose Course --</option>
                            <c:forEach items="${courses}" var="c">
                                <option value="${c.id}">${c.title}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Status</label>
                            <select name="status" class="form-select">
                                <option value="ACTIVE">ACTIVE</option>
                                <option value="COMPLETED">COMPLETED</option>
                                <option value="DROPPED">DROPPED</option>
                            </select>
                        </div>
                        <div class="col-6">
                            <label class="form-label">Grade (Optional)</label>
                            <input type="text" name="grade" class="form-control" placeholder="A, B+, C...">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Confirm Enrollment</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: Update Enrollment -->
<div class="modal fade" id="editEnrollmentModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/enrollments" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" id="editEnrollmentId">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-pen-to-square text-info me-2"></i> Update Enrollment</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Enrollment Status</label>
                        <select name="status" id="editEnrollmentStatus" class="form-select">
                            <option value="ACTIVE">ACTIVE</option>
                            <option value="COMPLETED">COMPLETED</option>
                            <option value="DROPPED">DROPPED</option>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Final Grade</label>
                        <input type="text" name="grade" id="editEnrollmentGrade" class="form-control" placeholder="e.g. A, A+, B">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Update Record</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function editEnrollment(id, status, grade) {
    document.getElementById('editEnrollmentId').value = id;
    document.getElementById('editEnrollmentStatus').value = status;
    document.getElementById('editEnrollmentGrade').value = grade;
    new bootstrap.Modal(document.getElementById('editEnrollmentModal')).show();
}
</script>

<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
