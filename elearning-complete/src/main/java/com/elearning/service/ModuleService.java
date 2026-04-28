package com.elearning.service;

import com.elearning.dto.ModuleDTO;
import com.elearning.dto.ModuleRequest;
import com.elearning.exception.ResourceNotFoundException;
import com.elearning.model.entity.Course;
import com.elearning.model.entity.Module;
import com.elearning.repository.CourseRepository;
import com.elearning.repository.ModuleRepository;
import lombok.RequiredArgsConstructor;
import org.modelmapper.ModelMapper;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.stream.Collectors;

@Service
@Transactional
@RequiredArgsConstructor
public class ModuleService {
    private final ModuleRepository moduleRepository;
    private final CourseRepository courseRepository;
    private final ModelMapper modelMapper;

    public ModuleDTO createModule(Long courseId, ModuleRequest request) {
        Course course = courseRepository.findById(courseId)
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with id: " + courseId));

        Module module = modelMapper.map(request, Module.class);
        module.setCourse(course);

        // Set module order if not provided
        if (module.getModuleOrder() == null) {
            long count = moduleRepository.countByCourseId(courseId);
            module.setModuleOrder((int) count + 1);
        }

        Module savedModule = moduleRepository.save(module);
        return modelMapper.map(savedModule, ModuleDTO.class);
    }

    public ModuleDTO getModuleById(Long moduleId) {
        Module module = moduleRepository.findById(moduleId)
                .orElseThrow(() -> new ResourceNotFoundException("Module not found with id: " + moduleId));
        return modelMapper.map(module, ModuleDTO.class);
    }

    public ModuleDTO getModuleByIdAndCourseId(Long moduleId, Long courseId) {
        Module module = moduleRepository.findByIdAndCourseId(moduleId, courseId)
                .orElseThrow(() -> new ResourceNotFoundException("Module not found with id: " + moduleId + " for course: " + courseId));
        return modelMapper.map(module, ModuleDTO.class);
    }

    public List<ModuleDTO> getModulesByCourseId(Long courseId) {
        courseRepository.findById(courseId)
                .orElseThrow(() -> new ResourceNotFoundException("Course not found with id: " + courseId));

        return moduleRepository.findByCourseIdOrderByModuleOrder(courseId)
                .stream()
                .map(module -> modelMapper.map(module, ModuleDTO.class))
                .collect(Collectors.toList());
    }

    public List<ModuleDTO> getPublishedModulesByCourseId(Long courseId) {
        return moduleRepository.findPublishedModulesByCoursId(courseId)
                .stream()
                .map(module -> modelMapper.map(module, ModuleDTO.class))
                .collect(Collectors.toList());
    }

    public ModuleDTO updateModule(Long moduleId, ModuleRequest request) {
        Module module = moduleRepository.findById(moduleId)
                .orElseThrow(() -> new ResourceNotFoundException("Module not found with id: " + moduleId));

        module.setTitle(request.getTitle());
        module.setDescription(request.getDescription());
        if (request.getModuleOrder() != null) {
            module.setModuleOrder(request.getModuleOrder());
        }
        if (request.getIsPublished() != null) {
            module.setIsPublished(request.getIsPublished());
        }

        Module updatedModule = moduleRepository.save(module);
        return modelMapper.map(updatedModule, ModuleDTO.class);
    }

    public void deleteModule(Long moduleId) {
        Module module = moduleRepository.findById(moduleId)
                .orElseThrow(() -> new ResourceNotFoundException("Module not found with id: " + moduleId));

        moduleRepository.delete(module);
    }

    public void deleteModuleByCourseId(Long courseId) {
        List<Module> modules = moduleRepository.findByCourseIdOrderByModuleOrder(courseId);
        moduleRepository.deleteAll(modules);
    }
}
