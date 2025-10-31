/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.services;/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */

import iuh.fit.edu.entities.Course;

import java.util.Map;

public interface CourseService {
    Map<Course, Long> findListCourseAnhCountLectures();

    Course save(Course course);

    boolean delete(String code);

    boolean existsByCourseCode(String code);
}
