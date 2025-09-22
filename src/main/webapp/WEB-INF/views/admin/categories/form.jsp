<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Form Danh mục</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body>
    <div class="container mt-4">
        <div class="card">
            <div class="card-header">
                <h3>${category.id != null ? 'CHỈNH SỬA DANH MỤC' : 'THÊM MỚI DANH MỤC'}</h3>
            </div>
            <div class="card-body">
                <form action="/admin/categories/saveOrUpdate" method="post">
                    <input type="hidden" name="id" value="${category.id}">

                    <div class="mb-3">
                        <label for="categoryName" class="form-label">Tên Danh mục:</label>
                        <input type="text" class="form-control" id="categoryName" name="categoryName" 
                               value="${category.categoryName}" required>
                    </div>
                    
                    <button type="submit" class="btn btn-primary">Lưu</button>
                    <a href="/admin/categories" class="btn btn-secondary">Quay lại Danh sách</a>
                </form>
            </div>
        </div>
    </div>
</body>
</html>