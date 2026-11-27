package vn.iotstar.webcourse.controller.admin;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Controller;
import org.springframework.ui.ModelMap;
import org.springframework.util.StringUtils;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import vn.iotstar.webcourse.entity.User;
import vn.iotstar.webcourse.service.UserService;
import vn.iotstar.webcourse.util.SecurityUtil;

import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;
import java.util.stream.IntStream;

@Controller
@RequestMapping("/admin/users")
public class AdminUserController {
    private final UserService userService;

    public AdminUserController(UserService userService) {
        this.userService = userService;
    }

    @GetMapping({"", "/", "/searchpaginated"})
    public String search(ModelMap model,
                         @RequestParam(name = "keyword", required = false) String keyword,
                         @RequestParam("page") Optional<Integer> page,
                         @RequestParam("size") Optional<Integer> size) {
        int currentPage = Math.max(1, page.orElse(1));
        int pageSize = size.orElse(5);

        Pageable pageable = PageRequest.of(currentPage - 1, pageSize, Sort.by("userName"));
        Page<User> resultPage;

        if (StringUtils.hasText(keyword)) {
            resultPage = userService.search(keyword.trim(), pageable);
            model.addAttribute("keyword", keyword.trim());
        } else {
            resultPage = userService.findAll(pageable);
        }

        int totalPages = resultPage.getTotalPages();
        if (totalPages > 0) {
            int start = Math.max(1, currentPage - 2);
            int end = Math.min(currentPage + 2, totalPages);
            if (totalPages > 5) {
                if (end == totalPages) start = Math.max(1, end - 4);
                else if (start == 1) end = Math.min(totalPages, start + 4);
            }
            List<Integer> pageNumbers = IntStream.rangeClosed(start, end)
                    .boxed()
                    .collect(Collectors.toList());
            model.addAttribute("pageNumbers", pageNumbers);
        }

        model.addAttribute("userPage", resultPage);
        return "admin/user/list";
    }

    @GetMapping("/add")
    public String add(ModelMap model) {
        model.addAttribute("user", new User());
        model.addAttribute("isEdit", false);
        return "admin/user/addOrEdit";
    }

    @GetMapping("/edit/{id}")
    public String edit(@PathVariable Long id, ModelMap model, RedirectAttributes ra) {
        Optional<User> opt = userService.findById(id);
        if (opt.isEmpty()) {
            ra.addFlashAttribute("message", "Không tìm thấy người dùng!");
            return "redirect:/admin/users/searchpaginated";
        }
        model.addAttribute("user", opt.get());
        model.addAttribute("isEdit", true);
        return "admin/user/addOrEdit";
    }

    @PostMapping("/saveOrUpdate")
    public String saveOrUpdate(@ModelAttribute User formUser, RedirectAttributes ra) {
        if (formUser.getId() != null) {
            User existing = userService.findById(formUser.getId()).orElseThrow();
            existing.setFullName(formUser.getFullName());
            existing.setEmail(formUser.getEmail());
            existing.setPhone(formUser.getPhone());
            existing.setAvatar(formUser.getAvatar());
            existing.setRoleid(formUser.getRoleid());
            if (StringUtils.hasText(formUser.getPassWord())) {
                existing.setPassWord(SecurityUtil.hashPassword(formUser.getPassWord()));
            }
            userService.save(existing);
            ra.addFlashAttribute("message", "Cập nhật người dùng thành công!");
        } else {
            if (userService.existsByUserName(formUser.getUserName()) || userService.existsByEmail(formUser.getEmail())) {
                ra.addFlashAttribute("message", "Tài khoản hoặc email đã tồn tại!");
                return "redirect:/admin/users/searchpaginated";
            }
            formUser.setPassWord(SecurityUtil.hashPassword(formUser.getPassWord()));
            userService.save(formUser);
            ra.addFlashAttribute("message", "Thêm người dùng thành công!");
        }
        return "redirect:/admin/users/searchpaginated";
    }

    @GetMapping("/delete/{id}")
    public String delete(@PathVariable Long id, RedirectAttributes ra) {
        userService.deleteById(id);
        ra.addFlashAttribute("message", "Xóa người dùng thành công!");
        return "redirect:/admin/users/searchpaginated";
    }
}