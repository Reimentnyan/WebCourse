<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<title>Quản Lý Danh Mục</title>

<div class="card p-4 shadow-sm">
    <div class="d-flex justify-content-between align-items-center mb-3">
        <h3>Danh sách Category</h3>
        <a href="${pageContext.request.contextPath}/admin/categories/add" class="btn btn-success">+ Thêm Category</a>
    </div>

    <c:if test="${message != null}">
        <div class="alert alert-info">${message}</div>
    </c:if>

    <div class="d-flex justify-content-between mb-3">
        <form action="${pageContext.request.contextPath}/admin/categories/searchpaginated" method="get" class="d-flex gap-2">
            <input type="text" name="name" value="${name}" class="form-control" placeholder="Nhập từ khóa để tìm"/>
            <input type="hidden" name="size" value="${categoryPage.size}"/>
            <button class="btn btn-primary">Tìm kiếm</button>
        </form>

        <form action="${pageContext.request.contextPath}/admin/categories/searchpaginated" method="get" class="d-flex align-items-center gap-2">
            <input type="hidden" name="name" value="${name}"/>
            <label for="size">Page size:</label>
            <select name="size" id="size" class="form-select w-auto" onchange="this.form.submit()">
                <option ${categoryPage.size == 3 ? 'selected' : ''} value="3">3</option>
                <option ${categoryPage.size == 5 ? 'selected' : ''} value="5">5</option>
                <option ${categoryPage.size == 10 ? 'selected' : ''} value="10">10</option>
                <option ${categoryPage.size == 15 ? 'selected' : ''} value="15">15</option>
                <option ${categoryPage.size == 20 ? 'selected' : ''} value="20">20</option>
            </select>
        </form>
    </div>

    <c:if test="${!categoryPage.hasContent()}">
        <div class="alert alert-warning">Không có Category nào.</div>
    </c:if>

    <c:if test="${categoryPage.hasContent()}">
        <table class="table table-bordered table-hover align-middle">
            <thead class="table-dark">
            <tr><th>STT</th><th>Hình ảnh</th><th>Tên danh mục</th><th>Trạng thái</th><th>Hành động</th></tr>
            </thead>
            <tbody>
            <c:forEach items="${categoryPage.content}" var="cate" varStatus="STT">
                <tr>
                    <td>${STT.index + 1 + categoryPage.number * categoryPage.size}</td>
                    <td>${cate.images}</td>
                    <td>${cate.name}</td>
                    <td>${cate.status == 1 ? 'Hoạt động' : 'Khóa'}</td>
                    <td>
                        <a href="${pageContext.request.contextPath}/admin/categories/edit/${cate.id}" class="btn btn-sm btn-warning">Sửa</a>
                        <a href="${pageContext.request.contextPath}/admin/categories/delete/${cate.id}" class="btn btn-sm btn-danger"
                           onclick="return confirm('Xác nhận xóa danh mục này?')">Xóa</a>
                    </td>
                </tr>
            </c:forEach>
            </tbody>
        </table>
    </c:if>

    <c:if test="${categoryPage.totalPages > 1}">
        <ul class="pagination justify-content-center mb-0">
            <c:forEach items="${pageNumbers}" var="pageNumber">
                <c:url var="pageUrl" value="/admin/categories/searchpaginated">
                    <c:param name="name" value="${name}"/>
                    <c:param name="size" value="${categoryPage.size}"/>
                    <c:param name="page" value="${pageNumber}"/>
                </c:url>
                <li class="${pageNumber == categoryPage.number + 1 ? 'page-item active' : 'page-item'}">
                    <a class="page-link" href="${pageUrl}">${pageNumber}</a>
                </li>
            </c:forEach>
        </ul>
    </c:if>
</div>