package com.elearning.service;

import com.elearning.dto.LessonDTO;
import com.elearning.dto.LessonRequest;
import com.elearning.exception.ResourceNotFoundException;
import com.elearning.exception.UnauthorizedException;
import com.elearning.model.entity.Lesson;
import com.elearning.model.entity.Module;
import com.elearning.repository.LessonRepository;
import com.elearning.repository.ModuleRepository;
import com.elearning.security.UserPrincipal;
import lombok.RequiredArgsConstructor;
import org.modelmapper.ModelMapper;
import org.springframework.security.core.context.SecurityContextHolder;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
@RequiredArgsConstructor
public class LessonService {

    private final LessonRepository lessonRepository;
    private final ModuleRepository moduleRepository;
    private final ModelMapper modelMapper;

    public LessonDTO createLesson(Long moduleId, LessonRequest lessonRequest) {
        Module module = moduleRepository.findById(moduleId)
            .orElseThrow(() -> new ResourceNotFoundException("Module not found with id: " + moduleId));

        verifyInstructor(module.getCourse().getInstructor().getId());

        Lesson lesson = modelMapper.map(lessonRequest, Lesson.class);
        lesson.setModule(module);
        lesson.setIsPublished(false);

        // Set lesson number if not provided
        if (lesson.getLessonNumber() == null) {
            long count = lessonRepository.countByModuleId(moduleId);
            lesson.setLessonNumber((int) count + 1);
        }

        Lesson savedLesson = lessonRepository.save(lesson);
        return modelMapper.map(savedLesson, LessonDTO.class);
    }

    public LessonDTO getLessonById(Long id) {
        Lesson lesson = lessonRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Lesson not found with id: " + id));
        return modelMapper.map(lesson, LessonDTO.class);
    }

    public List<LessonDTO> getLessonsByModule(Long moduleId) {
        return lessonRepository.findByModuleIdOrderByLessonNumberAsc(moduleId).stream()
            .map(lesson -> modelMapper.map(lesson, LessonDTO.class))
            .collect(Collectors.toList());
    }

    public List<LessonDTO> getPublishedLessonsByModule(Long moduleId) {
        return lessonRepository.findPublishedLessonsByModuleId(moduleId).stream()
            .map(lesson -> modelMapper.map(lesson, LessonDTO.class))
            .collect(Collectors.toList());
    }

    public List<LessonDTO> getLessonsByCourse(Long courseId) {
        return lessonRepository.findLessonsByCourseId(courseId).stream()
            .map(lesson -> modelMapper.map(lesson, LessonDTO.class))
            .collect(Collectors.toList());
    }

    public LessonDTO updateLesson(Long id, LessonRequest lessonRequest) {
        Lesson lesson = lessonRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Lesson not found with id: " + id));

        verifyInstructor(lesson.getModule().getCourse().getInstructor().getId());

        if (lessonRequest.getTitle() != null) lesson.setTitle(lessonRequest.getTitle());
        if (lessonRequest.getContent() != null) lesson.setContent(lessonRequest.getContent());
        if (lessonRequest.getVideoUrl() != null) lesson.setVideoUrl(lessonRequest.getVideoUrl());
        if (lessonRequest.getDurationMinutes() != null) lesson.setDurationMinutes(lessonRequest.getDurationMinutes());
        if (lessonRequest.getLessonNumber() != null) lesson.setLessonNumber(lessonRequest.getLessonNumber());

        Lesson updatedLesson = lessonRepository.save(lesson);
        return modelMapper.map(updatedLesson, LessonDTO.class);
    }

    public void deleteLesson(Long id) {
        Lesson lesson = lessonRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Lesson not found with id: " + id));

        verifyInstructor(lesson.getModule().getCourse().getInstructor().getId());
        lessonRepository.delete(lesson);
    }

    public LessonDTO publishLesson(Long id) {
        Lesson lesson = lessonRepository.findById(id)
            .orElseThrow(() -> new ResourceNotFoundException("Lesson not found with id: " + id));

        verifyInstructor(lesson.getModule().getCourse().getInstructor().getId());
        lesson.setIsPublished(true);
        Lesson publishedLesson = lessonRepository.save(lesson);
        return modelMapper.map(publishedLesson, LessonDTO.class);
    }

    private void verifyInstructor(Long instructorId) {
        UserPrincipal userPrincipal = (UserPrincipal) SecurityContextHolder.getContext().getAuthentication().getPrincipal();
        if (!userPrincipal.getId().equals(instructorId) && !userPrincipal.getAuthorities().toString().contains("ADMIN")) {
            throw new UnauthorizedException("You are not authorized to perform this action");
        }
    }
}
