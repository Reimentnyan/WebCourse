<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<title>Bảng Điều Khiển</title>
<div class="p-4 bg-white rounded shadow-sm">
    <h2>Trang Quản Trị Admin</h2>
    <div class="mt-3 d-flex gap-2">
        <a href="${pageContext.request.contextPath}/admin/categories/searchpaginated" class="btn btn-primary">Quản lý Category</a>
        <a href="${pageContext.request.contextPath}/admin/users/searchpaginated" class="btn btn-success">Quản lý User</a>
    </div>
</div>