package com.elearning.controller;

import com.elearning.dto.ModuleDTO;
import com.elearning.dto.ModuleRequest;
import com.elearning.service.ModuleService;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import jakarta.validation.Valid;
import java.util.List;

@RestController
@RequestMapping("/api/courses/{courseId}/modules")
@RequiredArgsConstructor
public class ModuleController {
    private final ModuleService moduleService;

    @PostMapping
    @PreAuthorize("hasRole('INSTRUCTOR') or hasRole('ADMIN')")
    public ResponseEntity<ModuleDTO> createModule(
            @PathVariable Long courseId,
            @Valid @RequestBody ModuleRequest request) {
        ModuleDTO moduleDTO = moduleService.createModule(courseId, request);
        return ResponseEntity.status(HttpStatus.CREATED).body(moduleDTO);
    }

    @GetMapping
    public ResponseEntity<List<ModuleDTO>> getCourseModules(@PathVariable Long courseId) {
        List<ModuleDTO> modules = moduleService.getModulesByCourseId(courseId);
        return ResponseEntity.ok(modules);
    }

    @GetMapping("/published")
    public ResponseEntity<List<ModuleDTO>> getPublishedModules(@PathVariable Long courseId) {
        List<ModuleDTO> modules = moduleService.getPublishedModulesByCourseId(courseId);
        return ResponseEntity.ok(modules);
    }

    @GetMapping("/{moduleId}")
    public ResponseEntity<ModuleDTO> getModule(
            @PathVariable Long courseId,
            @PathVariable Long moduleId) {
        ModuleDTO moduleDTO = moduleService.getModuleByIdAndCourseId(moduleId, courseId);
        return ResponseEntity.ok(moduleDTO);
    }

    @PutMapping("/{moduleId}")
    @PreAuthorize("hasRole('INSTRUCTOR') or hasRole('ADMIN')")
    public ResponseEntity<ModuleDTO> updateModule(
            @PathVariable Long courseId,
            @PathVariable Long moduleId,
            @Valid @RequestBody ModuleRequest request) {
        ModuleDTO moduleDTO = moduleService.updateModule(moduleId, request);
        return ResponseEntity.ok(moduleDTO);
    }

    @DeleteMapping("/{moduleId}")
    @PreAuthorize("hasRole('INSTRUCTOR') or hasRole('ADMIN')")
    public ResponseEntity<Void> deleteModule(
            @PathVariable Long courseId,
            @PathVariable Long moduleId) {
        moduleService.deleteModule(moduleId);
        return ResponseEntity.noContent().build();
    }
}
