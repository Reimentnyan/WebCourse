package vn.iotstar.webcourse.service;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import vn.iotstar.webcourse.entity.User;

import java.util.Optional;

public interface UserService {
    User login(String username, String rawPassword);
    boolean existsByUserName(String username);
    boolean existsByEmail(String email);
    Page<User> search(String keyword, Pageable pageable);
    Page<User> findAll(Pageable pageable);
    Optional<User> findById(Long id);
    User save(User user);
    void deleteById(Long id);
    long count();
}