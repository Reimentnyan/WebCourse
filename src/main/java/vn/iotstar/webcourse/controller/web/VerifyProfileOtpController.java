package vn.iotstar.webcourse.controller.web;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import vn.iotstar.webcourse.model.User;
import vn.iotstar.webcourse.service.UserService;
import vn.iotstar.webcourse.service.impl.UserServiceImpl;

import java.io.IOException;

@WebServlet("/verify-profile-otp")
public class VerifyProfileOtpController extends HttpServlet {
    private final UserService userService = new UserServiceImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.getRequestDispatcher("/views/verify-profile-otp.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        HttpSession session = req.getSession(false);
        if (session == null) {
            resp.sendRedirect(req.getContextPath() + "/login");
            return;
        }

        String inputOtp = req.getParameter("otp");
        String expectedOtp = (String) session.getAttribute("profileOtp");
        User pendingUser = (User) session.getAttribute("pendingProfileUser");

        if (expectedOtp != null && pendingUser != null && expectedOtp.equals(inputOtp)) {
            userService.update(pendingUser);
            String key = session.getAttribute("account") != null ? "account" : "user";
            session.setAttribute(key, pendingUser);
            session.removeAttribute("profileOtp");
            session.removeAttribute("pendingProfileUser");
            resp.sendRedirect(req.getContextPath() + "/profile?success=1");
        } else {
            req.setAttribute("alert", "Mã OTP không chính xác!");
            req.getRequestDispatcher("/views/verify-profile-otp.jsp").forward(req, resp);
        }
    }
}