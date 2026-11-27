package vn.iotstar.webcourse.controller;

import jakarta.servlet.http.HttpSession;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.webcourse.entity.User;
import vn.iotstar.webcourse.service.UserService;
import vn.iotstar.webcourse.util.SecurityUtil;

@Controller
public class AuthController {
    private final UserService userService;

    public AuthController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping("/login")
    public String loginPage() {
        return "web/login";
    }

    @PostMapping("/login")
    public String doLogin(@RequestParam String username,
                          @RequestParam String password,
                          HttpSession session,
                          Model model) {
        if (!StringUtils.hasText(username) || !StringUtils.hasText(password)) {
            model.addAttribute("alert", "Tài khoản và mật khẩu không được để trống!");
            return "web/login";
        }
        User user = userService.login(username.trim(), password);
        if (user == null) {
            model.addAttribute("alert", "Tài khoản hoặc mật khẩu không chính xác!");
            return "web/login";
        }
        session.setAttribute("account", user);
        return (user.getRoleid() == 1) ? "redirect:/admin/home" : "redirect:/";
    }

    @GetMapping("/register")
    public String registerPage() {
        return "web/register";
    }

    @PostMapping("/register")
    public String doRegister(@RequestParam String fullname,
                             @RequestParam String email,
                             @RequestParam String phone,
                             @RequestParam String username,
                             @RequestParam String password,
                             Model model,
                             RedirectAttributes ra) {
        if (!StringUtils.hasText(username) || !StringUtils.hasText(password) || !StringUtils.hasText(email)) {
            model.addAttribute("alert", "Vui lòng điền đầy đủ thông tin bắt buộc!");
            return "web/register";
        }
        if (userService.existsByUserName(username.trim())) {
            model.addAttribute("alert", "Tài khoản đã tồn tại!");
            return "web/register";
        }
        if (userService.existsByEmail(email.trim())) {
            model.addAttribute("alert", "Email đã được sử dụng!");
            return "web/register";
        }
        User user = new User();
        user.setFullName(fullname.trim());
        user.setEmail(email.trim());
        user.setPhone(phone.trim());
        user.setUserName(username.trim());
        user.setPassWord(SecurityUtil.hashPassword(password));
        user.setRoleid(2);
        userService.save(user);

        ra.addFlashAttribute("message", "Đăng ký thành công! Vui lòng đăng nhập.");
        return "redirect:/login";
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }
}