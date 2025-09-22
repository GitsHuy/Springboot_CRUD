<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>
<%@ include file="../common/sidebar.jsp" %>

<h1 class="mt-4">Quản lý Video</h1>

<c:if test="${not empty message}">
    <div class="alert alert-success alert-dismissible fade show" role="alert">
        ${message}
        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
    </div>
</c:if>

<div class="card">
    <div class="card-header">
        <i class="fas fa-search"></i> Tìm kiếm
    </div>
    <div class="card-body">
        <form action="/admin/videos" method="get" class="row g-3">
            <div class="col-auto">
                <input type="text" class="form-control" name="title" placeholder="Nhập tiêu đề video...">
            </div>
            <div class="col-auto">
                <button type="submit" class="btn btn-primary">Tìm kiếm</button>
            </div>
        </form>
    </div>
</div>

<div class="card mt-4">
    <div class="card-header">
        <i class="fas fa-list"></i> Danh sách Video
        <a href="/admin/videos/add" class="btn btn-success btn-sm float-end"><i class="fas fa-plus"></i> Thêm Mới</a>
    </div>
    <div class="card-body">
        <table class="table table-bordered table-striped">
            <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Tiêu đề</th>
                <th>URL</th>
                <th>Hành động</th>
            </tr>
            </thead>
            <tbody>
            <c:forEach var="video" items="${videos}">
                <tr>
                    <td>${video.id}</td>
                    <td>${video.title}</td>
                    <td><a href="${video.url}" target="_blank">${video.url}</a></td>
                    <td>
                        <a href="/admin/videos/edit/${video.id}" class="btn btn-warning btn-sm"><i class="fas fa-edit"></i> Sửa</a>
                        <a href="/admin/videos/delete/${video.id}" class="btn btn-danger btn-sm"
                           onclick="return confirm('Bạn có chắc chắn muốn xóa video này không?');"><i class="fas fa-trash"></i> Xóa</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>