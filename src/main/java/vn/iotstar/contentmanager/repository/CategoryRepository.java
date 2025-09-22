package vn.iotstar.contentmanager.repository;

import vn.iotstar.contentmanager.entity.Category;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public interface CategoryRepository extends JpaRepository<Category, Integer> {
    
    // Spring Data JPA sẽ tự động hiểu và tạo query cho phương thức này
    List<Category> findByCategoryNameContaining(String name);
}