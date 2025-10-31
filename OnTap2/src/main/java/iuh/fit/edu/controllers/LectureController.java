/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.controllers;

import iuh.fit.edu.entities.Lecture;
import iuh.fit.edu.repositories.LectureRepository;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
@Controller
@RequestMapping("/lectures")
public class LectureController {
    private final LectureRepository lectureRepository;

    public LectureController(LectureRepository lectureRepository) {
        this.lectureRepository = lectureRepository;
    }

    @GetMapping
    public String getListLecturesByCourse(@RequestParam("code")String code, Model model){
        List<Lecture> lectures = this.lectureRepository.findByCourses_CourseCode(code);
        model.addAttribute("lectures", lectures);
        return "list-lecture";
    }
}
