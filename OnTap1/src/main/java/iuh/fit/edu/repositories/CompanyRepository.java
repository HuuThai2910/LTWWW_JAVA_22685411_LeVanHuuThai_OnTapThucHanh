/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.repositories;

import iuh.fit.edu.entities.Company;
import org.springframework.data.jpa.repository.JpaRepository;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
public interface CompanyRepository extends JpaRepository<Company, Long> {
}
