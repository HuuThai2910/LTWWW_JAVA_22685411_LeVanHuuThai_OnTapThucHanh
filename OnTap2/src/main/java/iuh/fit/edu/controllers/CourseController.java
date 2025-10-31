/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.controllers;

import iuh.fit.edu.entities.Course;
import iuh.fit.edu.entities.Lecture;
import iuh.fit.edu.services.CourseService;
import iuh.fit.edu.services.LectureService;
import jakarta.validation.Valid;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.List;
import java.util.Map;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
@Controller
@RequestMapping("/courses")
public class CourseController {
    private final CourseService courseService;
    private final LectureService lectureService;

    public CourseController(CourseService courseService, LectureService lectureService) {
        this.courseService = courseService;
        this.lectureService = lectureService;
    }
    @GetMapping
    public String getListCourse(Model model){
        Map<Course, Long> courseLongMap = this.courseService.findListCourseAnhCountLectures();
        model.addAttribute("courses", courseLongMap);

        return "list";
    }
    @GetMapping("/add")
    public String getCreateCoursePage(Model model){
        model.addAttribute("course", new Course());
        model.addAttribute("lectures", lectureService.getFindAll());
        return "add";
    }
    @PostMapping("/add")
    public String createCourse(@ModelAttribute("course") @Valid Course course,
                              BindingResult result,
                              Model model){
        if(this.courseService.existsByCourseCode(course.getCourseCode())){
            result.rejectValue("courseCode", null, "Course code has existed");
        }
        if(result.hasErrors()){
            model.addAttribute("lectures", lectureService.getFindAll());
            return "add";
        }

        this.courseService.save(course);
        return "redirect:/courses";
    }
    @PostMapping("/delete/{id}")
    public String deleteCourse(@PathVariable("id") String code, RedirectAttributes ra){
        boolean deleted = this.courseService.delete(code);
        if(!deleted)
            ra.addFlashAttribute("error", "Cannot delete because the course already has an instructor!");
        return "redirect:/courses";
    }
}
