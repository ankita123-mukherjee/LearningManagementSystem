<jsp:include page="/WEB-INF/views/includes/header.jsp">
    <jsp:param name="title" value="Student Management - LMS"/>
</jsp:include>

<jsp:include page="/WEB-INF/views/includes/navbar.jsp">
    <jsp:param name="activePage" value="students"/>
    <jsp:param name="pageTitle" value="Student Management"/>
</jsp:include>

<div class="main-wrapper">
    <!-- Feedback Alerts -->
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

    <!-- Header Actions -->
    <div class="glass-card p-4 mb-4">
        <div class="row align-items-center g-3">
            <div class="col-md-6">
                <div class="input-group">
                    <span class="input-group-text bg-dark border-secondary border-opacity-25 text-muted"><i class="fa-solid fa-magnifying-glass"></i></span>
                    <input type="text" class="form-control table-search" data-table="studentsTable" placeholder="Search students by name, email, or phone...">
                </div>
            </div>
            <div class="col-md-6 text-md-end">
                <button type="button" class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#addStudentModal">
                    <i class="fa-solid fa-user-plus me-2"></i> Register New Student
                </button>
            </div>
        </div>
    </div>

    <!-- Students Table -->
    <div class="glass-card p-4">
        <div class="table-responsive">
            <table class="table custom-table" id="studentsTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student Name</th>
                        <th>Email Address</th>
                        <th>Phone</th>
                        <th>Enrollment Date</th>
                        <th>User Account</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${students}" var="student">
                        <tr>
                            <td class="text-muted fw-bold">#${student.id}</td>
                            <td class="fw-bold text-white">${student.fullName}</td>
                            <td>${student.email}</td>
                            <td>${student.phone != null ? student.phone : '-'}</td>
                            <td>${student.enrollmentDate}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${student.user != null}">
                                        <span class="badge badge-role"><i class="fa-solid fa-user-check me-1"></i> ${student.user.username}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">No Account</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-end">
                                <button type="button" class="btn btn-sm btn-glass me-1" 
                                        onclick="editStudent(${student.id}, '${student.firstName}', '${student.lastName}', '${student.email}', '${student.phone}', '${student.enrollmentDate}')">
                                    <i class="fa-solid fa-pen-to-square text-info"></i>
                                </button>
                                <a href="${pageContext.request.contextPath}/students?action=delete&id=${student.id}" 
                                   class="btn btn-sm btn-glass text-danger" onclick="return confirmDelete('Are you sure you want to delete student ${student.fullName}?');">
                                    <i class="fa-solid fa-trash-can"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty students}">
                        <tr><td colspan="7" class="text-center text-muted py-4">No students registered yet.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal: Add Student -->
<div class="modal fade" id="addStudentModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/students" method="post">
                <input type="hidden" name="action" value="create">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-user-plus text-primary me-2"></i> Register Student</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label">First Name</label>
                            <input type="text" name="firstName" class="form-control" required placeholder="John">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Last Name</label>
                            <input type="text" name="lastName" class="form-control" required placeholder="Doe">
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" required placeholder="john.doe@example.com">
                    </div>
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label">Phone Number</label>
                            <input type="text" name="phone" class="form-control" placeholder="+1-555-0199">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Enrollment Date</label>
                            <input type="date" name="enrollmentDate" class="form-control">
                        </div>
                    </div>
                    <hr class="border-secondary border-opacity-25">
                    <div class="fw-bold small text-primary mb-2">Optional Login Account</div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Username</label>
                            <input type="text" name="username" class="form-control" placeholder="student_user">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Password</label>
                            <input type="password" name="password" class="form-control" placeholder="••••••••">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Save Student</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: Edit Student -->
<div class="modal fade" id="editStudentModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/students" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" id="editStudentId">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-user-pen text-info me-2"></i> Edit Student Profile</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label">First Name</label>
                            <input type="text" name="firstName" id="editFirstName" class="form-control" required>
                        </div>
                        <div class="col-6">
                            <label class="form-label">Last Name</label>
                            <input type="text" name="lastName" id="editLastName" class="form-control" required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" id="editEmail" class="form-control" required>
                    </div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Phone Number</label>
                            <input type="text" name="phone" id="editPhone" class="form-control">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Enrollment Date</label>
                            <input type="date" name="enrollmentDate" id="editEnrollmentDate" class="form-control">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Update Student</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function editStudent(id, firstName, lastName, email, phone, enrollmentDate) {
    document.getElementById('editStudentId').value = id;
    document.getElementById('editFirstName').value = firstName;
    document.getElementById('editLastName').value = lastName;
    document.getElementById('editEmail').value = email;
    document.getElementById('editPhone').value = phone;
    document.getElementById('editEnrollmentDate').value = enrollmentDate;
    new bootstrap.Modal(document.getElementById('editStudentModal')).show();
}
</script>

<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
