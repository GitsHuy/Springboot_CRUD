package vn.iotstar.contentmanager.entity;

import jakarta.persistence.*;
import lombok.Data;

@Data
@Entity
@Table(name = "videos")
public class Video {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;

    @Column(columnDefinition = "nvarchar(255) not null")
    private String title;

    @Column(nullable = false)
    private String url;

    @Column(columnDefinition = "nvarchar(MAX)")
    private String description;
}