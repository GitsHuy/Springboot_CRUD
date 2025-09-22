package vn.iotstar.contentmanager.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.iotstar.contentmanager.entity.User;
import java.util.Optional;

public interface UserRepository extends JpaRepository<User, Integer> {
    Optional<User> findByUsername(String username);
}