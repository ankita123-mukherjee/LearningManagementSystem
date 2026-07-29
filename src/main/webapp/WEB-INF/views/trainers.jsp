<jsp:include page="/WEB-INF/views/includes/header.jsp">
    <jsp:param name="title" value="Trainer Management - LMS"/>
</jsp:include>

<jsp:include page="/WEB-INF/views/includes/navbar.jsp">
    <jsp:param name="activePage" value="trainers"/>
    <jsp:param name="pageTitle" value="Trainer Management"/>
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
                    <input type="text" class="form-control table-search" data-table="trainersTable" placeholder="Search trainers by name, email, or specialization...">
                </div>
            </div>
            <div class="col-md-6 text-md-end">
                <button type="button" class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#addTrainerModal">
                    <i class="fa-solid fa-user-plus me-2"></i> Register New Trainer
                </button>
            </div>
        </div>
    </div>

    <div class="glass-card p-4">
        <div class="table-responsive">
            <table class="table custom-table" id="trainersTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Trainer Name</th>
                        <th>Email Address</th>
                        <th>Phone</th>
                        <th>Specialization</th>
                        <th>User Account</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${trainers}" var="t">
                        <tr>
                            <td class="text-muted fw-bold">#${t.id}</td>
                            <td class="fw-bold text-white">${t.fullName}</td>
                            <td>${t.email}</td>
                            <td>${t.phone != null ? t.phone : '-'}</td>
                            <td><span class="badge bg-dark border border-secondary">${t.specialization}</span></td>
                            <td>
                                <c:choose>
                                    <c:when test="${t.user != null}">
                                        <span class="badge badge-role"><i class="fa-solid fa-user-check me-1"></i> ${t.user.username}</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge bg-secondary">No Account</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td class="text-end">
                                <button type="button" class="btn btn-sm btn-glass me-1" 
                                        onclick="editTrainer(${t.id}, '${t.firstName}', '${t.lastName}', '${t.email}', '${t.phone}', '${t.specialization}')">
                                    <i class="fa-solid fa-pen-to-square text-info"></i>
                                </button>
                                <a href="${pageContext.request.contextPath}/trainers?action=delete&id=${t.id}" 
                                   class="btn btn-sm btn-glass text-danger" onclick="return confirmDelete('Are you sure you want to delete trainer ${t.fullName}?');">
                                    <i class="fa-solid fa-trash-can"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty trainers}">
                        <tr><td colspan="7" class="text-center text-muted py-4">No trainers registered yet.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal: Add Trainer -->
<div class="modal fade" id="addTrainerModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/trainers" method="post">
                <input type="hidden" name="action" value="create">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-chalkboard-user text-primary me-2"></i> Register Trainer</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label">First Name</label>
                            <input type="text" name="firstName" class="form-control" required placeholder="Alex">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Last Name</label>
                            <input type="text" name="lastName" class="form-control" required placeholder="Rivera">
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" class="form-control" required placeholder="alex@lms.com">
                    </div>
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label">Phone Number</label>
                            <input type="text" name="phone" class="form-control" placeholder="+1-555-0192">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Specialization</label>
                            <input type="text" name="specialization" class="form-control" placeholder="Java & Hibernate">
                        </div>
                    </div>
                    <hr class="border-secondary border-opacity-25">
                    <div class="fw-bold small text-primary mb-2">Optional Login Account</div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Username</label>
                            <input type="text" name="username" class="form-control" placeholder="trainer_user">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Password</label>
                            <input type="password" name="password" class="form-control" placeholder="••••••••">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Save Trainer</button>
                </div>
            </form>
        </div>
    </div>
</div>

<!-- Modal: Edit Trainer -->
<div class="modal fade" id="editTrainerModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/trainers" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" id="editTrainerId">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-user-pen text-info me-2"></i> Edit Trainer Profile</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label">First Name</label>
                            <input type="text" name="firstName" id="editTrainerFirstName" class="form-control" required>
                        </div>
                        <div class="col-6">
                            <label class="form-label">Last Name</label>
                            <input type="text" name="lastName" id="editTrainerLastName" class="form-control" required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Email Address</label>
                        <input type="email" name="email" id="editTrainerEmail" class="form-control" required>
                    </div>
                    <div class="row g-3">
                        <div class="col-6">
                            <label class="form-label">Phone Number</label>
                            <input type="text" name="phone" id="editTrainerPhone" class="form-control">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Specialization</label>
                            <input type="text" name="specialization" id="editTrainerSpecialization" class="form-control">
                        </div>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Update Trainer</button>
                </div>
            </form>
        </div>
    </div>
</div>

<script>
function editTrainer(id, firstName, lastName, email, phone, specialization) {
    document.getElementById('editTrainerId').value = id;
    document.getElementById('editTrainerFirstName').value = firstName;
    document.getElementById('editTrainerLastName').value = lastName;
    document.getElementById('editTrainerEmail').value = email;
    document.getElementById('editTrainerPhone').value = phone;
    document.getElementById('editTrainerSpecialization').value = specialization;
    new bootstrap.Modal(document.getElementById('editTrainerModal')).show();
}
</script>

<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
