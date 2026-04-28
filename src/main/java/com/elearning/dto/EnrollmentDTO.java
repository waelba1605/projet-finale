package com.elearning.dto;

import com.fasterxml.jackson.annotation.JsonInclude;
import lombok.*;

import java.time.LocalDateTime;

@Getter
@Setter
@NoArgsConstructor
@AllArgsConstructor
@Builder
@JsonInclude(JsonInclude.Include.NON_NULL)
public class EnrollmentDTO {
    private Long id;
    private Long studentId;
    private String studentName;
    private String studentEmail;
    private Long courseId;
    private String courseName;
    private String enrollmentStatus;
    private Integer progressPercentage;
    private Boolean certificateEarned;
    private LocalDateTime enrolledAt;
    private LocalDateTime completedAt;
}
