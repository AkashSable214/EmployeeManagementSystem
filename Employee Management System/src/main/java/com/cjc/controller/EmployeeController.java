package com.cjc.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.cjc.model.Employee;
import com.cjc.service.EmployeeServicei;

@Controller
public class EmployeeController {

	@Autowired
	private EmployeeServicei esi;

	// Open login page as default page
	@RequestMapping("/")
	public String preLogin() {
		return "login";
	}

	// Open registration page
	@RequestMapping("registerPage")
	public String preRegister() {
		return "register";
	}

	// Save new employee data into the database
	@RequestMapping("registerEmployee")
	public String saveEmployee(@ModelAttribute Employee employee) {
		esi.addEmployeeData(employee);
		return "login";
	}

//    back to login Page
	@RequestMapping("loginPage")
	public String loginPage() {

		return "login";
	}

	// Validate login credentials and display employee list on success
	@RequestMapping("login")
	public String loginEmployee(@RequestParam("username") String un, @RequestParam("password") String ps, Model m) {

		List<Employee> list = esi.checkLoginEmployee(un, ps);

		if (list != null && !list.isEmpty()) {
			m.addAttribute("data", list);
			return "success";
		} else {
			m.addAttribute("msg", "Invalid UserName and Password");
			return "login";
		}
	}

	// Delete employee by ID and refresh employee list
	@RequestMapping("delete")
	public String deleteEmployee(@RequestParam("id") int id, Model m) {
		List<Employee> list = esi.deleteEmployeeById(id);
		m.addAttribute("data", list);
		return "success";
	}

	// Open edit page with selected employee data
	@RequestMapping("editpage")
	public String updateEmployeeInfo(@RequestParam("id") int id, Model m) {
		Employee emp = esi.getSingleEmployee(id);
		m.addAttribute("e", emp);
		return "edit";
	}

	// Update employee data and display updated list
	@RequestMapping("update")
	public String updateEmployee(@ModelAttribute Employee emp, Model m) {
		List<Employee> employee = esi.getEmployee(emp);
		m.addAttribute("data", employee);
		return "success";
	}

	// Fetch employee data with pagination
	@RequestMapping("paging")
	public String pagingOfEmployee(@RequestParam("pageno") int pageno, Model m) {
		int pageSize = 3;
		List<Employee> list = esi.pagingOfEployee(pageno, pageSize);
		m.addAttribute("data", list);
		return "success";
	}
}
