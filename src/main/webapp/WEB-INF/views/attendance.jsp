<jsp:include page="/WEB-INF/views/includes/header.jsp">
    <jsp:param name="title" value="Attendance Management - LMS"/>
</jsp:include>

<jsp:include page="/WEB-INF/views/includes/navbar.jsp">
    <jsp:param name="activePage" value="attendance"/>
    <jsp:param name="pageTitle" value="Attendance Tracking"/>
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
                    <input type="text" class="form-control table-search" data-table="attendanceTable" placeholder="Search attendance by student, course, or status...">
                </div>
            </div>
            <div class="col-md-6 text-md-end">
                <button type="button" class="btn btn-primary-custom" data-bs-toggle="modal" data-bs-target="#markAttendanceModal">
                    <i class="fa-solid fa-user-check me-2"></i> Record Attendance
                </button>
            </div>
        </div>
    </div>

    <div class="glass-card p-4">
        <div class="table-responsive">
            <table class="table custom-table" id="attendanceTable">
                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Student Name</th>
                        <th>Course</th>
                        <th>Date</th>
                        <th>Status</th>
                        <th>Remarks</th>
                        <th class="text-end">Actions</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach items="${attendanceList}" var="att">
                        <tr>
                            <td class="text-muted fw-bold">#${att.id}</td>
                            <td class="fw-bold text-white">${att.student.fullName}</td>
                            <td>${att.course.title}</td>
                            <td><i class="fa-regular fa-calendar-check me-1 text-primary"></i> ${att.attendanceDate}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${att.status == 'PRESENT'}"><span class="badge badge-active"><i class="fa-solid fa-check me-1"></i> PRESENT</span></c:when>
                                    <c:when test="${att.status == 'ABSENT'}"><span class="badge badge-dropped"><i class="fa-solid fa-xmark me-1"></i> ABSENT</span></c:when>
                                    <c:otherwise><span class="badge badge-completed"><i class="fa-solid fa-clock me-1"></i> LATE</span></c:otherwise>
                                </c:choose>
                            </td>
                            <td class="small text-muted">${att.remarks != null ? att.remarks : '-'}</td>
                            <td class="text-end">
                                <a href="${pageContext.request.contextPath}/attendance?action=delete&id=${att.id}" 
                                   class="btn btn-sm btn-glass text-danger" onclick="return confirmDelete('Delete attendance record?');">
                                    <i class="fa-solid fa-trash-can"></i>
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty attendanceList}">
                        <tr><td colspan="7" class="text-center text-muted py-4">No attendance records logged.</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Modal: Record Attendance -->
<div class="modal fade" id="markAttendanceModal" tabindex="-1">
    <div class="modal-dialog modal-dialog-centered">
        <div class="modal-content">
            <form action="${pageContext.request.contextPath}/attendance" method="post">
                <div class="modal-header">
                    <h5 class="modal-title fw-bold text-white"><i class="fa-solid fa-calendar-check text-primary me-2"></i> Record Student Attendance</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body">
                    <div class="mb-3">
                        <label class="form-label">Student</label>
                        <select name="studentId" class="form-select" required>
                            <option value="">-- Choose Student --</option>
                            <c:forEach items="${students}" var="s">
                                <option value="${s.id}">${s.fullName} (${s.email})</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Course</label>
                        <select name="courseId" class="form-select" required>
                            <option value="">-- Choose Course --</option>
                            <c:forEach items="${courses}" var="c">
                                <option value="${c.id}">${c.title}</option>
                            </c:forEach>
                        </select>
                    </div>
                    <div class="row g-3 mb-3">
                        <div class="col-6">
                            <label class="form-label">Date</label>
                            <input type="date" name="attendanceDate" class="form-control" required value="<%= java.time.LocalDate.now() %>">
                        </div>
                        <div class="col-6">
                            <label class="form-label">Attendance Status</label>
                            <select name="status" class="form-select" required>
                                <option value="PRESENT">PRESENT</option>
                                <option value="ABSENT">ABSENT</option>
                                <option value="LATE">LATE</option>
                            </select>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Remarks (Optional)</label>
                        <input type="text" name="remarks" class="form-control" placeholder="On time, Medical leave, Traffic delay...">
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-glass" data-bs-dismiss="modal">Cancel</button>
                    <button type="submit" class="btn btn-primary-custom">Save Attendance</button>
                </div>
            </form>
        </div>
    </div>
</div>

<jsp:include page="/WEB-INF/views/includes/footer.jsp"/>
