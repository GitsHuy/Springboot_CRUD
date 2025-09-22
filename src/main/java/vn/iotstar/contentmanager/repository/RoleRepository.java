package vn.iotstar.contentmanager.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.iotstar.contentmanager.entity.Role;

public interface RoleRepository extends JpaRepository<Role, Integer> {
}