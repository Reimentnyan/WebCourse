<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title><sitemesh:write property="title"/> | WebCourse</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="d-flex flex-column min-vh-100 bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/">WebCourse</a>
        <div class="navbar-nav ms-auto">
            <c:choose>
                <c:when test="${sessionScope.account != null}">
                    <c:if test="${sessionScope.account.roleid == 1}">
                        <a class="nav-link" href="${pageContext.request.contextPath}/admin/home">Trang Quản Trị</a>
                    </c:if>
                    <span class="nav-link text-info">Xin chào, ${sessionScope.account.fullName}</span>
                    <a class="nav-link" href="${pageContext.request.contextPath}/logout">Đăng xuất</a>
                </c:when>
                <c:otherwise>
                    <a class="nav-link" href="${pageContext.request.contextPath}/login">Đăng nhập</a>
                    <a class="nav-link" href="${pageContext.request.contextPath}/register">Đăng ký</a>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
</nav>
<main class="container my-4 flex-grow-1"><sitemesh:write property="body"/></main>
<footer class="bg-dark text-white text-center py-3 mt-auto"><small>&copy; 2026 WebCourse</small></footer>
</body>
</html>