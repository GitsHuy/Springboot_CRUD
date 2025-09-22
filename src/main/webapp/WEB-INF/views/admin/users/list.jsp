<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>
<%@ include file="../common/sidebar.jsp" %>

<h1 class="mt-4">Quản lý Người dùng</h1>

<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<div class="card mt-4">
    <div class="card-header">
        <i class="fas fa-list"></i> Danh sách Người dùng
        <a href="/admin/users/add" class="btn btn-success btn-sm float-end"><i class="fas fa-plus"></i> Thêm Mới</a>
    </div>
    <div class="card-body">
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Tên đăng nhập</th>
                    <th>Trạng thái</th>
                    <th>Hành động</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${users}">
                    <tr>
                        <td>${user.id}</td>
                        <td>${user.username}</td>
                        <td>
                            <c:if test="${user.enabled}">
                                <span class="badge bg-success">Hoạt động</span>
                            </c:if>
                            <c:if test="${not user.enabled}">
                                <span class="badge bg-secondary">Khóa</span>
                            </c:if>
                        </td>
                        <td>
                            <%-- Chức năng sửa User sẽ phức tạp hơn do mật khẩu, tạm thời chỉ có xóa --%>
                            <a href="/admin/users/delete/${user.id}" class="btn btn-danger btn-sm"
                               onclick="return confirm('Bạn có chắc chắn muốn xóa user này không?');"><i class="fas fa-trash"></i> Xóa</a>
                        </td>
                    </tr>
                </c:forEach> <%-- DÒNG SỬA LỖI ĐÃ ĐƯỢC THÊM VÀO ĐÂY --%>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>