package vn.iotstar.contentmanager.service;

import vn.iotstar.contentmanager.entity.User;
import java.util.List;

public interface UserService {
    List<User> findAll();
    User save(User user);
    void deleteById(Integer id);
    // Các phương thức khác có thể thêm sau
}