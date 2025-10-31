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

import iuh.fit.edu.entities.Lecture;

import java.util.List;

public interface LectureService {
    List<Lecture> getListLecturesByCourses(String code);

    List<Lecture> getFindAll();

    List<Lecture> findAllById(List<Long> id);
}
