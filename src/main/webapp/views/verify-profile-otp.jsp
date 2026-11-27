<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Xác Thực Email Mới</title>
</head>
<body>
<div class="row justify-content-center">
    <div class="col-md-5">
        <form action="${pageContext.request.contextPath}/verify-profile-otp" method="post" class="needs-validation card p-4 shadow-sm" novalidate>
            <h2 class="mb-3 text-center">Xác Thực Đổi Email</h2>
            <p class="text-muted text-center">Nhập mã OTP đã được gửi đến email mới của bạn.</p>

            <c:if test="${alert != null}">
                <div class="alert alert-danger">${alert}</div>
            </c:if>

            <div class="mb-3">
                <label class="form-label">Mã OTP</label>
                <input type="text" name="otp" placeholder="Nhập mã OTP 6 chữ số" class="form-control" pattern="[0-9]{6}" maxlength="6" required>
                <div class="invalid-feedback">Vui lòng nhập đúng 6 chữ số của mã OTP.</div>
            </div>

            <button type="submit" class="btn btn-primary w-100">Xác nhận cập nhật</button>
        </form>
    </div>
</div>
</body>
</html>