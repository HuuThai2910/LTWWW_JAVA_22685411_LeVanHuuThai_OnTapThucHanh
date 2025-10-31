/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.services.impl;

import iuh.fit.edu.entities.Course;
import iuh.fit.edu.repositories.CourseRepository;
import lombok.AllArgsConstructor;
import lombok.NoArgsConstructor;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
@Service
public class CourseServiceImpl implements iuh.fit.edu.services.CourseService {
    private final CourseRepository courseRepository;

    public CourseServiceImpl(CourseRepository courseRepository) {
        this.courseRepository = courseRepository;
    }

    @Override
    public Map<Course, Long> findListCourseAnhCountLectures(){
        List<Course> courses = this.courseRepository.findAll();
        return courses.stream()
                .collect(Collectors.toMap(
                        course -> course,
                        course -> course.getLectures() == null ? 0L : (long) course.getLectures().size()
                ));
    }
    @Override
    public Course save(Course course){
        return this.courseRepository.save(course);
    }
    @Override
    public boolean delete(String code){
        Course course = this.courseRepository.findById(code).orElse(null);
        if(course == null) return false;
        if(course.getLectures().isEmpty()) {
            this.courseRepository.deleteById(code);
            return true;
        }
        return false;
    }
    @Override
    public boolean existsByCourseCode(String code){
        return this.courseRepository.existsById(code);
    }


}
