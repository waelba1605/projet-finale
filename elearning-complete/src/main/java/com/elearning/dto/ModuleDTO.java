package com.elearning.dto;

import lombok.*;
import java.time.LocalDateTime;
import java.util.Set;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ModuleDTO {
    private Long id;
    private String title;
    private String description;
    private Integer moduleOrder;
    private Boolean isPublished;
    private Long courseId;
    private Set<LessonDTO> lessons;
    private LocalDateTime createdAt;
    private LocalDateTime updatedAt;
}
