/*
 * @ (#) .java    1.0
 * Copyright (c)  IUH. All rights reserved.
 */
package iuh.fit.edu.services.impl;

import iuh.fit.edu.entities.Company;
import iuh.fit.edu.repositories.CompanyRepository;
import org.springframework.stereotype.Service;

import java.util.List;

/*
 * @description
 * @author: Huu Thai
 * @date:
 * @version: 1.0
 */
@Service
public class CompanyServiceImpl implements iuh.fit.edu.services.CompanyService {
    private final CompanyRepository companyRepository;

    public CompanyServiceImpl(CompanyRepository companyRepository) {
        this.companyRepository = companyRepository;
    }

    @Override
    public List<Company> handleFindAll(){
        return this.companyRepository.findAll();
    }
}
