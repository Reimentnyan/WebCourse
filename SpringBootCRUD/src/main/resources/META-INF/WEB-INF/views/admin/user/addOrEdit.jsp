<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<title>${isEdit ? 'Sửa' : 'Thêm'} Người Dùng</title>

<div class="card p-4 shadow-sm col-md-6 mx-auto">
    <h3 class="mb-3">${isEdit ? 'Cập nhật Người dùng' : 'Thêm mới Người dùng'}</h3>
    <form action="${pageContext.request.contextPath}/admin/users/saveOrUpdate" method="post">
        <input type="hidden" name="id" value="${user.id}"/>
        <div class="mb-3">
            <label class="form-label">Tài khoản</label>
            <input type="text" name="userName" value="${user.userName}" class="form-control" ${isEdit ? 'readonly' : 'required'}/>
        </div>
        <div class="mb-3">
            <label class="form-label">Mật khẩu ${isEdit ? '(để trống nếu giữ nguyên)' : ''}</label>
            <input type="password" name="passWord" class="form-control" ${isEdit ? '' : 'required minlength="6"'}/>
        </div>
        <div class="mb-3">
            <label class="form-label">Họ tên</label>
            <input type="text" name="fullName" value="${user.fullName}" class="form-control" required/>
        </div>
        <div class="mb-3">
            <label class="form-label">Email</label>
            <input type="email" name="email" value="${user.email}" class="form-control" required/>
        </div>
        <div class="mb-3">
            <label class="form-label">Số điện thoại</label>
            <input type="text" name="phone" value="${user.phone}" class="form-control"/>
        </div>
        <div class="mb-3">
            <label class="form-label">Vai trò</label>
            <select name="roleid" class="form-select">
                <option value="1" ${user.roleid == 1 ? 'selected' : ''}>Admin</option>
                <option value="2" ${user.roleid == 2 ? 'selected' : ''}>User</option>
            </select>
        </div>
        <button type="submit" class="btn btn-primary">Lưu</button>
        <a href="${pageContext.request.contextPath}/admin/users/searchpaginated" class="btn btn-secondary">Hủy</a>
    </form>
</div>