package vn.iotstar.contentmanager.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import vn.iotstar.contentmanager.entity.Video;
import java.util.List;

public interface VideoRepository extends JpaRepository<Video, Integer> {
    // Phương thức tìm kiếm video theo tiêu đề
    List<Video> findByTitleContaining(String title);
}