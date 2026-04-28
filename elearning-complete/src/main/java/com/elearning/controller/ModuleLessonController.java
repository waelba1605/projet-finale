package com.elearning.controller;

import com.elearning.dto.LessonDTO;
import com.elearning.dto.LessonRequest;
import com.elearning.service.LessonService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;

@RestController
@RequestMapping("/api/modules/{moduleId}/lessons")
@RequiredArgsConstructor
public class ModuleLessonController {
    private final LessonService lessonService;

    @PostMapping
    @PreAuthorize("hasRole('INSTRUCTOR') or hasRole('ADMIN')")
    public ResponseEntity<LessonDTO> createLesson(
            @PathVariable Long moduleId,
            @Valid @RequestBody LessonRequest request) {
        LessonDTO lessonDTO = lessonService.createLesson(moduleId, request);
        return ResponseEntity.status(HttpStatus.CREATED).body(lessonDTO);
    }

    @GetMapping
    public ResponseEntity<List<LessonDTO>> getModuleLessons(@PathVariable Long moduleId) {
        List<LessonDTO> lessons = lessonService.getLessonsByModule(moduleId);
        return ResponseEntity.ok(lessons);
    }

    @GetMapping("/published")
    public ResponseEntity<List<LessonDTO>> getPublishedLessons(@PathVariable Long moduleId) {
        List<LessonDTO> lessons = lessonService.getPublishedLessonsByModule(moduleId);
        return ResponseEntity.ok(lessons);
    }

    @GetMapping("/{lessonId}")
    public ResponseEntity<LessonDTO> getLesson(
            @PathVariable Long moduleId,
            @PathVariable Long lessonId) {
        LessonDTO lessonDTO = lessonService.getLessonById(lessonId);
        return ResponseEntity.ok(lessonDTO);
    }

    @PutMapping("/{lessonId}")
    @PreAuthorize("hasRole('INSTRUCTOR') or hasRole('ADMIN')")
    public ResponseEntity<LessonDTO> updateLesson(
            @PathVariable Long moduleId,
            @PathVariable Long lessonId,
            @Valid @RequestBody LessonRequest request) {
        LessonDTO lessonDTO = lessonService.updateLesson(lessonId, request);
        return ResponseEntity.ok(lessonDTO);
    }

    @DeleteMapping("/{lessonId}")
    @PreAuthorize("hasRole('INSTRUCTOR') or hasRole('ADMIN')")
    public ResponseEntity<Void> deleteLesson(
            @PathVariable Long moduleId,
            @PathVariable Long lessonId) {
        lessonService.deleteLesson(lessonId);
        return ResponseEntity.noContent().build();
    }

    @PutMapping("/{lessonId}/publish")
    @PreAuthorize("hasRole('INSTRUCTOR') or hasRole('ADMIN')")
    public ResponseEntity<LessonDTO> publishLesson(
            @PathVariable Long moduleId,
            @PathVariable Long lessonId) {
        LessonDTO lessonDTO = lessonService.publishLesson(lessonId);
        return ResponseEntity.ok(lessonDTO);
    }
}
