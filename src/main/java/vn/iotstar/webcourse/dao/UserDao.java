package vn.iotstar.webcourse.dao;
import vn.iotstar.webcourse.model.User;

public interface UserDao {
    User get(String username);
    void insert(User user);
    void update(User user);
    boolean checkExistEmail(String email);
    boolean checkExistUsername(String username);
    boolean checkExistPhone(String phone);

}