/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.repositories;/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */

import iuh.fit.edu.entities.Employee;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import org.springframework.data.repository.query.Param;


import java.time.LocalDate;
import java.util.List;

public interface EmployeeRepository extends JpaRepository<Employee, Long> {
    List<Employee> findByCompany_Id(Long companyId);

    List<Employee> findByDobBetween(LocalDate dobAfter, LocalDate dobBefore);

    @Query("select e from Employee e where " +
            "lower(cast(e.id as string)) like lower(concat('%', :keyWord, '%')) or " +
            "lower(e.firstName) like lower(concat('%', :keyWord, '%')) or " +
            "lower(e.lastName) like lower(concat('%', :keyWord, '%')) or " +
            "lower(e.email) like lower(concat('%', :keyWord, '%')) or " +
            "lower(e.phone) like lower(concat('%', :keyWord, '%'))")
    List<Employee> findByKeyWord(@Param("keyWord") String keyWord);
}
