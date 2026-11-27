<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<title>Trang Chủ</title>
<div class="p-4 bg-white rounded shadow-sm">
    <h2>Chào mừng đến với WebCourse</h2>
    <c:if test="${param.error == 'forbidden'}">
        <div class="alert alert-warning mt-3">Bạn không có quyền truy cập khu vực Quản trị (Admin)!</div>
    </c:if>
</div>