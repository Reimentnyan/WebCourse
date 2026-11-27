<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin - <sitemesh:write property="title"/></title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100 bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/admin/home">Quản Trị Hệ Thống</a>
        <div class="navbar-nav me-auto">
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/categories/searchpaginated">Quản lý Danh mục</a>
            <a class="nav-link" href="${pageContext.request.contextPath}/admin/users/searchpaginated">Quản lý Người dùng</a>
        </div>
        <div class="navbar-nav ms-auto">
            <span class="nav-link text-white">Admin: ${sessionScope.account.fullName}</span>
            <a class="nav-link text-warning" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
        </div>
    </div>
</nav>
<main class="container my-4 flex-grow-1"><sitemesh:write property="body"/></main>
<footer class="bg-dark text-white text-center py-3 mt-auto"><small>&copy; 2026 WebCourse Admin</small></footer>
</body>
</html>