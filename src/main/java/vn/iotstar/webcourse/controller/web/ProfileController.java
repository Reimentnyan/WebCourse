package vn.iotstar.webcourse.controller.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import vn.iotstar.webcourse.model.User;
import vn.iotstar.webcourse.service.UserService;
import vn.iotstar.webcourse.service.impl.UserServiceImpl;
import vn.iotstar.webcourse.util.CloudinaryUtil;
import vn.iotstar.webcourse.util.EmailUtil;
import vn.iotstar.webcourse.util.ValidationUtil;

import java.io.IOException;
import java.util.Random;

@WebServlet("/profile")
@MultipartConfig(
        fileSizeThreshold = 1024 * 1024 * 2,
        maxFileSize = 1024 * 1024 * 10,
        maxRequestSize = 1024 * 1024 * 20
)
public class ProfileController extends HttpServlet {
    private final UserService userService = new UserServiceImpl();

    private String getSessionKey(HttpSession session) {
        if (session == null) return null;
        if (session.getAttribute("account") != null) return "account";
        if (session.getAttribute("user") != null) return "user";
        return null;
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        String key = getSessionKey(session);
        if (key == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }
        req.setAttribute("profileUser", session.getAttribute(key));
        if ("1".equals(req.getParameter("success"))) {
            req.setAttribute("message", "Cập nhật hồ sơ và email mới thành công!");
        }
        req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        String key = getSessionKey(session);
        if (key == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        User currentUser = (User) session.getAttribute(key);
        String fullname = req.getParameter("fullname");
        String phone = req.getParameter("phone");
        String email = req.getParameter("email");

        if (ValidationUtil.isBlank(fullname) || !ValidationUtil.isValidPhone(phone) || !ValidationUtil.isValidEmail(email)) {
            req.setAttribute("alert", "Thông tin nhập vào không hợp lệ!");
            req.setAttribute("profileUser", currentUser);
            req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
            return;
        }

        String avatarUrl = currentUser.getAvatar();
        Part avatarPart = req.getPart("avatarFile");
        if (avatarPart != null && avatarPart.getSize() > 0) {
            String contentType = avatarPart.getContentType();
            if (contentType == null || !contentType.startsWith("image/")) {
                req.setAttribute("alert", "Chỉ chấp nhận tệp hình ảnh!");
                req.setAttribute("profileUser", currentUser);
                req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
                return;
            }
            avatarUrl = CloudinaryUtil.uploadImage(avatarPart);
        }

        boolean emailChanged = !email.trim().equalsIgnoreCase(currentUser.getEmail());
        if (emailChanged) {
            User pendingUser = new User();
            pendingUser.setId(currentUser.getId());
            pendingUser.setUserName(currentUser.getUserName());
            pendingUser.setPassWord(currentUser.getPassWord());
            pendingUser.setRoleid(currentUser.getRoleid());
            pendingUser.setCreatedDate(currentUser.getCreatedDate());
            pendingUser.setFullName(fullname.trim());
            pendingUser.setPhone(phone.trim());
            pendingUser.setEmail(email.trim());
            pendingUser.setAvatar(avatarUrl);

            String otp = String.format("%06d", new Random().nextInt(1000000));
            EmailUtil.sendEmail(email.trim(), "Xác nhận đổi Email - WebCourse", "Mã OTP xác nhận cập nhật email của bạn là: " + otp);

            session.setAttribute("profileOtp", otp);
            session.setAttribute("pendingProfileUser", pendingUser);
            resp.sendRedirect(req.getContextPath() + "/verify-profile-otp");
            return;
        }

        currentUser.setFullName(fullname.trim());
        currentUser.setPhone(phone.trim());
        currentUser.setAvatar(avatarUrl);
        userService.update(currentUser);
        session.setAttribute(key, currentUser);

        req.setAttribute("message", "Cập nhật hồ sơ thành công!");
        req.setAttribute("profileUser", currentUser);
        req.getRequestDispatcher("/views/profile.jsp").forward(req, resp);
    }
}