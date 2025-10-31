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

import iuh.fit.edu.entities.Employee;

import java.time.LocalDate;
import java.util.List;

public interface EmployeeService {
    Employee handleSaveEmployee(Employee employee);

    void handleDeleteEmployee(Long id);

    List<Employee> handleFindAll();

    Employee handleFindById(Long id);

    List<Employee> handleFindByCompanyId(Long id);

    List<Employee> handleFindByKeyWord(String keyWord);

    List<Employee> handleFindByDate(LocalDate fromDate, LocalDate toDate);
}
