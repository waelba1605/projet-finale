package com.elearning.dto;

import lombok.*;
import jakarta.validation.constraints.NotBlank;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
public class ModuleRequest {
    @NotBlank(message = "Title is required")
    private String title;

    private String description;

    private Integer moduleOrder;

    private Boolean isPublished = false;
}
