package com.elearning.repository;

import com.elearning.model.entity.Lesson;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface LessonRepository extends JpaRepository<Lesson, Long> {
    List<Lesson> findByModuleIdOrderByLessonNumberAsc(Long moduleId);

    @Query("SELECT l FROM Lesson l WHERE l.module.course.id = :courseId ORDER BY l.module.moduleOrder, l.lessonNumber")
    List<Lesson> findLessonsByCourseId(@Param("courseId") Long courseId);

    @Query("SELECT l FROM Lesson l WHERE l.module.id = :moduleId AND l.isPublished = true ORDER BY l.lessonNumber")
    List<Lesson> findPublishedLessonsByModuleId(@Param("moduleId") Long moduleId);

    Optional<Lesson> findByIdAndModuleId(Long id, Long moduleId);

    long countByModuleId(Long moduleId);
}

