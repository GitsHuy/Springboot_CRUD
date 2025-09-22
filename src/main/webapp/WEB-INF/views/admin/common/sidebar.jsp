<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<div class="border-end bg-white" id="sidebar-wrapper">
    <div class="sidebar-heading border-bottom bg-light">
        <i class="fas fa-cogs"></i> CMS ADMIN
    </div>
    <div class="list-group list-group-flush">
        <a class="list-group-item list-group-item-action list-group-item-light p-3" href="/admin/categories">
            <i class="fas fa-sitemap"></i> Quản lý Danh mục
        </a>
        <a class="list-group-item list-group-item-action list-group-item-light p-3" href="/admin/users">
            <i class="fas fa-users"></i> Quản lý User
        </a>
        <a class="list-group-item list-group-item-action list-group-item-light p-3" href="/admin/videos">
            <i class="fas fa-video"></i> Quản lý Video
        </a>
        <a class="list-group-item list-group-item-action list-group-item-light p-3" href="/logout">
            <i class="fas fa-sign-out-alt"></i> Đăng xuất
        </a>
    </div>
</div>
<div id="page-content-wrapper">
    <div class="container-fluid px-4">