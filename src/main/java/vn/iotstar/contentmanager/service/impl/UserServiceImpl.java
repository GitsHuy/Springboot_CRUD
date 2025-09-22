package vn.iotstar.contentmanager.service.impl;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import vn.iotstar.contentmanager.entity.User;
import vn.iotstar.contentmanager.repository.UserRepository;
import vn.iotstar.contentmanager.service.UserService;
import java.util.List;

@Service
public class UserServiceImpl implements UserService {
    @Autowired
    private UserRepository userRepository;

    @Override
    public List<User> findAll() {
        return userRepository.findAll();
    }

    @Override
    public User save(User user) {
        // Lưu ý: Mật khẩu đang được lưu dạng plain text theo yêu cầu trước đó
        return userRepository.save(user);
    }

    @Override
    public void deleteById(Integer id) {
        userRepository.deleteById(id);
    }
}