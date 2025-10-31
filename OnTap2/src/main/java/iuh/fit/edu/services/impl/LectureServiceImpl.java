/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.services.impl;

import iuh.fit.edu.entities.Lecture;
import iuh.fit.edu.repositories.LectureRepository;
import org.springframework.stereotype.Service;

import java.util.List;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
@Service
public class LectureServiceImpl implements iuh.fit.edu.services.LectureService {
    private final LectureRepository lectureRepository;

    public LectureServiceImpl(LectureRepository lectureRepository) {
        this.lectureRepository = lectureRepository;
    }
    @Override
    public List<Lecture> getListLecturesByCourses(String code){
        return this.lectureRepository.findByCourses_CourseCode(code);
    }
    @Override
    public List<Lecture> getFindAll(){
        return this.lectureRepository.findAll();
    }
    @Override
    public List<Lecture> findAllById(List<Long> id){
        return this.lectureRepository.findAllById(id);
    }
}
