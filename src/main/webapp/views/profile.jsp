<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Hồ Sơ Cá Nhân</title>
</head>
<body>
<div class="row justify-content-center">
    <div class="col-md-6">
        <form action="${pageContext.request.contextPath}/profile" method="post" enctype="multipart/form-data" class="needs-validation card p-4 shadow-sm" novalidate>
            <h2 class="mb-3 text-center">Cập Nhật Hồ Sơ</h2>

            <c:if test="${alert != null}">
                <div class="alert alert-danger">${alert}</div>
            </c:if>
            <c:if test="${message != null}">
                <div class="alert alert-success">${message}</div>
            </c:if>

            <div class="text-center mb-3">
                <c:if test="${not empty profileUser.avatar}">
                    <img src="${profileUser.avatar}" alt="Avatar" class="rounded-circle border" style="width: 120px; height: 120px; object-fit: cover;">
                </c:if>
            </div>

            <div class="mb-3">
                <label class="form-label">Ảnh đại diện</label>
                <input type="file" name="avatarFile" class="form-control" accept="image/*">
            </div>

            <div class="mb-3">
                <label class="form-label">Họ tên</label>
                <input type="text" name="fullname" value="${profileUser.fullName}" class="form-control" required>
                <div class="invalid-feedback">Vui lòng nhập họ tên.</div>
            </div>

            <div class="mb-3">
                <label class="form-label">Số điện thoại</label>
                <input type="text" name="phone" value="${profileUser.phone}" class="form-control" pattern="0[0-9]{9}" required>
                <div class="invalid-feedback">Số điện thoại gồm 10 chữ số, bắt đầu bằng số 0.</div>
            </div>

            <div class="mb-3">
                <label class="form-label">Email (đổi email sẽ yêu cầu xác thực OTP)</label>
                <input type="email" name="email" value="${profileUser.email}" class="form-control" required>
                <div class="invalid-feedback">Vui lòng nhập địa chỉ email hợp lệ.</div>
            </div>

            <button type="submit" class="btn btn-primary w-100">Lưu thay đổi</button>
        </form>
    </div>
</div>
</body>
</html>