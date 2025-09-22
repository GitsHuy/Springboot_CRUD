<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="../common/header.jsp" %>

<%@ include file="../common/sidebar.jsp" %>

<h1 class="mt-4">${video.id != null ? 'Chỉnh sửa Video' : 'Thêm mới Video'}</h1>

<div class="card">
    <div class="card-body">
        <form action="/admin/videos/saveOrUpdate" method="post">
            <input type="hidden" name="id" value="${video.id}">

            <div class="mb-3">
                <label for="title" class="form-label">Tiêu đề:</label>
                <input type="text" class="form-control" id="title" name="title"
                       value="${video.title}" required>
            </div>
            <div class="mb-3">
                <label for="url" class="form-label">URL:</label>
                <input type="text" class="form-control" id="url" name="url"
                       value="${video.url}" required>
            </div>
            <div class="mb-3">
                <label for="description" class="form-label">Mô tả:</label>
                <textarea class="form-control" id="description" name="description" rows="3">${video.description}</textarea>
            </div>

            <button type="submit" class="btn btn-primary"><i class="fas fa-save"></i> Lưu</button>
            <a href="/admin/videos" class="btn btn-secondary"><i class="fas fa-arrow-left"></i> Quay lại</a>
        </form>
    </div>
</div>

<%@ include file="../common/footer.jsp" %>