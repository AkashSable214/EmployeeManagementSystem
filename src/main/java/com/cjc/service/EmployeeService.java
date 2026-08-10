package com.cjc.service;

import java.util.List;
import java.util.Optional;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.data.domain.PageRequest;
import org.springframework.data.domain.Pageable;
import org.springframework.stereotype.Service;

import com.cjc.model.Employee;
import com.cjc.repository.EmployeeRepository;

@Service
public class EmployeeService implements EmployeeServicei {

	@Autowired
	private EmployeeRepository er;

	// Save employee data into database
	@Override
	public void addEmployeeData(Employee emp) {
		er.save(emp);
	}

	// Validate login credentials and return employee list
	// Admin user can view all employee records
	@Override
	public List<Employee> checkLoginEmployee(String un, String ps) {

		if (un.equals("admin") && ps.equals("admin")) {
			return er.findAll();
		} else {
			return er.findByUsernameAndPassword(un, ps);
		}
	}

	// Fetch all employee records
	public List<Employee> getAllInfo() {
		return er.findAll();
	}

	// Delete employee by ID and return updated list
	@Override
	public List<Employee> deleteEmployeeById(int id) {
		er.deleteById(id);
		return er.findAll();
	}

	// Fetch a single employee record by ID
	@Override
	public Employee getSingleEmployee(int id) {
		Optional<Employee> op = er.findById(id);

		if (op.isPresent()) {
			return op.get();
		}
		return null;
	}

	// Update employee data and return updated employee list
	@Override
	public List<Employee> getEmployee(Employee emp) {
		er.save(emp);
		return er.findAll();
	}

	// Fetch employee records using pagination
	@Override
	public List<Employee> pagingOfEployee(int pageno, int pageSize) {
		Pageable pageable = PageRequest.of(pageno, pageSize);
		return er.findAll(pageable).getContent();
	}
}
