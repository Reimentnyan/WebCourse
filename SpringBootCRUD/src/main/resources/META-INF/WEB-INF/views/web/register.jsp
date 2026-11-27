<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <title>Đăng Ký</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light d-flex align-items-center min-vh-100">
<div class="container">
    <div class="row justify-content-center">
        <div class="col-md-6">
            <form action="${pageContext.request.contextPath}/register" method="post" class="card p-4 shadow-sm">
                <h3 class="text-center mb-3">Đăng Ký Tài Khoản</h3>
                <c:if test="${alert != null}"><div class="alert alert-danger">${alert}</div></c:if>
                <div class="mb-3"><label class="form-label">Họ tên</label><input type="text" name="fullname" class="form-control" required></div>
                <div class="mb-3"><label class="form-label">Email</label><input type="email" name="email" class="form-control" required></div>
                <div class="mb-3"><label class="form-label">Số điện thoại</label><input type="text" name="phone" class="form-control" required></div>
                <div class="mb-3"><label class="form-label">Tài khoản</label><input type="text" name="username" class="form-control" required></div>
                <div class="mb-3"><label class="form-label">Mật khẩu</label><input type="password" name="password" class="form-control" minlength="6" required></div>
                <button type="submit" class="btn btn-primary w-100">Tạo tài khoản</button>
                <p class="text-center mt-3 mb-0">Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập</a></p>
            </form>
        </div>
    </div>
</div>
</body>
</html>