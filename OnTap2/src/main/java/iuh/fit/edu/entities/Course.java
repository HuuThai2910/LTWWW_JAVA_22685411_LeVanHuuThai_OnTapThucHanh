/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.entities;

import jakarta.persistence.*;
import jakarta.validation.constraints.*;
import lombok.AllArgsConstructor;
import lombok.Getter;
import lombok.NoArgsConstructor;
import lombok.Setter;
import org.springframework.format.annotation.DateTimeFormat;

import java.time.LocalDate;
import java.util.List;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "course")
public class Course {
    @Id
    @NotBlank(message = "Course code is required")
    @Size(max = 20, message = "Max 20 characters")
    @Pattern(regexp = "^[A-Z0-9]+$", message = "Course code must contain only uppercase letters and numbers")
    private String courseCode;

    @NotBlank(message = "Course name is required")
    @Size(max = 100, message = "Max 100 characters")
    private String courseName;

    @NotNull(message = "Start date cannot be null")
    @PastOrPresent(message = "Start date must not be greater than the current date")
    @DateTimeFormat(pattern = "yyyy-MM-dd")
    private LocalDate startDate;

    @NotNull(message = "Credit is required")
    @Min(value = 1, message = "Credit must be between 1 and 10")
    @Max(value = 10, message = "Credit must be between 1 and 10")
    private Integer credit;

    @ManyToMany
    @JoinTable(name = "course_lecture",
                joinColumns = @JoinColumn(name = "course_code"),
                inverseJoinColumns = @JoinColumn(name = "lecture_id"))
    private List<Lecture> lectures;
}
