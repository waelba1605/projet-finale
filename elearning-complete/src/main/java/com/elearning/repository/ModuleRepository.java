package com.elearning.repository;

import com.elearning.model.entity.Module;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Optional;

@Repository
public interface ModuleRepository extends JpaRepository<Module, Long> {
    List<Module> findByCourseIdOrderByModuleOrder(Long courseId);

    Optional<Module> findByIdAndCourseId(Long id, Long courseId);

    @Query("SELECT m FROM Module m WHERE m.course.id = :courseId AND m.isPublished = true ORDER BY m.moduleOrder")
    List<Module> findPublishedModulesByCoursId(@Param("courseId") Long courseId);

    long countByCourseId(Long courseId);
}
