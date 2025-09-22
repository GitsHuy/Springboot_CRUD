<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>
<%@ include file="../common/sidebar.jsp" %>

<h1 class="mt-4">${category.id != null ? 'Chỉnh sửa Danh mục' : 'Thêm mới Danh mục'}</h1>

<div class="card">
    <div class="card-body">
        <form action="/admin/categories/saveOrUpdate" method="post">
            <input type="hidden" name="id" value="${category.id}">

            <div class="mb-3">
                <label for="categoryName" class="form-label">Tên Danh mục:</label>
                <input type="text" class="form-control" id="categoryName" name="categoryName"
                       value="${category.categoryName}" required>
            </div>

            <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Lưu</button>
            <a href="/admin/categories" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Quay lại</a>
        </form>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>