package vn.iotstar.webcourse.config;

import org.springframework.boot.CommandLineRunner;
import org.springframework.stereotype.Component;
import vn.iotstar.webcourse.entity.Category;
import vn.iotstar.webcourse.entity.User;
import vn.iotstar.webcourse.repository.CategoryRepository;
import vn.iotstar.webcourse.repository.UserRepository;
import vn.iotstar.webcourse.util.SecurityUtil;

import java.util.List;

@Component
public class DataSeeder implements CommandLineRunner {
    private final UserRepository userRepository;
    private final CategoryRepository categoryRepository;

    public DataSeeder(UserRepository userRepository, CategoryRepository categoryRepository) {
        this.userRepository = userRepository;
        this.categoryRepository = categoryRepository;
    }

    @Override
    public void run(String... args) {
        if (!userRepository.existsByUserName("admin")) {
            User admin = new User();
            admin.setUserName("admin");
            admin.setPassWord(SecurityUtil.hashPassword("123456"));
            admin.setFullName("Quản Trị Viên");
            admin.setEmail("admin@webcourse.local");
            admin.setPhone("0900000001");
            admin.setRoleid(1);
            userRepository.save(admin);
        }

        if (!userRepository.existsByUserName("user")) {
            User normalUser = new User();
            normalUser.setUserName("user");
            normalUser.setPassWord(SecurityUtil.hashPassword("123456"));
            normalUser.setFullName("Người Dùng Mẫu");
            normalUser.setEmail("user@webcourse.local");
            normalUser.setPhone("0900000002");
            normalUser.setRoleid(2);
            userRepository.save(normalUser);
        }

        if (categoryRepository.count() == 0) {
            List<String> names = List.of(
                    "Lập trình Java", "Spring Boot", "Cơ sở dữ liệu",
                    "Thiết kế Web", "Thuật toán", "Mạng máy tính"
            );
            for (String n : names) {
                Category c = new Category();
                c.setName(n);
                c.setImages("default.png");
                c.setStatus(1);
                categoryRepository.save(c);
            }
        }
    }
}