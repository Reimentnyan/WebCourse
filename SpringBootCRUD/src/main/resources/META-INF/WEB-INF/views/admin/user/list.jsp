<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<title>Quản Lý Người Dùng</title>

<div class="card p-4 shadow-sm">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3>Danh sách Người dùng</h3>
        <a href="${pageContext.request.contextPath}/admin/users/add" class="btn btn-success">+ Thêm User</a>
    </div>

    <c:if test="${message != null}">
        <div class="alert alert-info">${message}</div>
    </c:if>

    <div class="d-flex justify-content-between mb-3">
        <form action="${pageContext.request.contextPath}/admin/users/searchpaginated" method="get" class="d-flex gap-2">
            <input type="text" name="keyword" value="${keyword}" class="form-control" placeholder="Tìm username, họ tên, email..."/>
            <input type="hidden" name="size" value="${userPage.size}"/>
            <button class="btn btn-primary">Tìm kiếm</button>
        </form>

        <form action="${pageContext.request.contextPath}/admin/users/searchpaginated" method="get" class="d-flex align-items-center gap-2">
            <input type="hidden" name="keyword" value="${keyword}"/>
            <label for="size">Page size:</label>
            <select name="size" id="size" class="form-select w-auto" onchange="this.form.submit()">
                <option ${userPage.size == 3 ? 'selected' : ''} value="3">3</option>
                <option ${userPage.size == 5 ? 'selected' : ''} value="5">5</option>
                <option ${userPage.size == 10 ? 'selected' : ''} value="10">10</option>
                <option ${userPage.size == 15 ? 'selected' : ''} value="15">15</option>
                <option ${userPage.size == 20 ? 'selected' : ''} value="20">20</option>
            </select>
        </form>
    </div>

    <c:if test="${!userPage.hasContent()}">
        <div class="alert alert-warning">Không có người dùng nào.</div>
    </c:if>

    <c:if test="${userPage.hasContent()}">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
            <tr><th>STT</th><th>Tài khoản</th><th>Họ tên</th><th>Email</th><th>SĐT</th><th>Vai trò</th><th>Hành động</th></tr>
            </thead>
            <tbody>
            <c:forEach items="${userPage.content}" var="u" varStatus="STT">
                <tr>
                    <td>${STT.index + 1 + userPage.number * userPage.size}</td>
                    <td>${u.userName}</td>
                    <td>${u.fullName}</td>
                    <td>${u.email}</td>
                    <td>${u.phone}</td>
                    <td>${u.roleid == 1 ? 'Admin' : 'User'}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/users/edit/${u.id}" class="btn btn-sm btn-warning">Sửa</a>
                        <a href="${pageContext.request.contextPath}/admin/users/delete/${u.id}" class="btn btn-sm btn-danger"
                           onclick="return confirm('Xác nhận xóa người dùng này?')">Xóa</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </c:if>

    <c:if test="${userPage.totalPages > 1}">
        <ul class="pagination justify-content-center mb-0">
            <c:forEach items="${pageNumbers}" var="pageNumber">
                <c:url var="pageUrl" value="/admin/users/searchpaginated">
                    <c:param name="keyword" value="${keyword}"/>
                    <c:param name="size" value="${userPage.size}"/>
                    <c:param name="page" value="${pageNumber}"/>
                </c:url>
                <li class="${pageNumber == userPage.number + 1 ? 'page-item active' : 'page-item'}">
                    <a class="page-link" href="${pageUrl}">${pageNumber}</a>
                </li>
            </c:forEach>
        </ul>
    </c:if>
</div>