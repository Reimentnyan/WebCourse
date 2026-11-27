<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<title>${isEdit ? 'Sửa' : 'Thêm'} Category</title>

<div class="card p-4 shadow-sm col-md-6 mx-auto">
    <h3 class="mb-3">${isEdit ? 'Cập nhật Category' : 'Thêm mới Category'}</h3>
    <form action="${pageContext.request.contextPath}/admin/categories/saveOrUpdate" method="post">
        <input type="hidden" name="id" value="${category.id}"/>
        <div class="mb-3">
            <label class="form-label">Tên danh mục</label>
            <input type="text" name="name" value="${category.name}" class="form-control" required/>
        </div>
        <div class="mb-3">
            <label class="form-label">URL Hình ảnh</label>
            <input type="text" name="images" value="${category.images}" class="form-control"/>
        </div>
        <div class="mb-3">
            <label class="form-label">Trạng thái</label>
            <select name="status" class="form-select">
                <option value="1" ${category.status == 1 ? 'selected' : ''}>Hoạt động</option>
                <option value="0" ${category.status == 0 ? 'selected' : ''}>Khóa</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">Lưu</button>
        <a href="${pageContext.request.contextPath}/admin/categories/searchpaginated" class="btn btn-secondary">Hủy</a>
    </form>
</div>