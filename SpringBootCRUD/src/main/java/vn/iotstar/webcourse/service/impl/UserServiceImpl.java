package vn.iotstar.webcourse.service.impl;

import org.springframework.data.domain.Page;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;
import vn.iotstar.webcourse.entity.User;
import vn.iotstar.webcourse.repository.UserRepository;
import vn.iotstar.webcourse.service.UserService;
import vn.iotstar.webcourse.util.SecurityUtil;

import java.util.Optional;

@Service
public class UserServiceImpl implements UserService {
    private final UserRepository userRepository;

    public UserServiceImpl(UserRepository userRepository) {
        this.userRepository = userRepository;
    }

    @Override
    public User login(String username, String rawPassword) {
        Optional<User> opt = userRepository.findByUserName(username);
        if (opt.isPresent()) {
            User user = opt.get();
            String hashed = SecurityUtil.hashPassword(rawPassword);
            if (hashed.equals(user.getPassWord()) || rawPassword.equals(user.getPassWord())) {
                return user;
            }
        }
        return null;
    }

    @Override
    public boolean existsByUserName(String username) { return userRepository.existsByUserName(username); }

    @Override
    public boolean existsByEmail(String email) { return userRepository.existsByEmail(email); }

    @Override
    public Page<User> search(String keyword, Pageable pageable) {
        return userRepository.findByUserNameContainingOrFullNameContainingOrEmailContaining(
                keyword, keyword, keyword, pageable);
    }

    @Override
    public Page<User> findAll(Pageable pageable) { return userRepository.findAll(pageable); }

    @Override
    public Optional<User> findById(Long id) { return userRepository.findById(id); }

    @Override
    public User save(User user) { return userRepository.save(user); }

    @Override
    public void deleteById(Long id) { userRepository.deleteById(id); }

    @Override
    public long count() { return userRepository.count(); }
}