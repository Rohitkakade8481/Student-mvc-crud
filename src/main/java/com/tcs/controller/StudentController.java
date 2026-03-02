package com.tcs.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;

import com.tcs.model.Student;
import com.tcs.service.StudentService;

@Controller
public class StudentController {

	 private StudentService service;

	 public StudentController(StudentService service) {
		this.service = service;
	 }
	  @GetMapping("/")
	    public String list(Model model) {
	        model.addAttribute("students", service.getAllStudents());
	        return "students";
	    }

	    @GetMapping("/add")
	    public String addForm(Model model) {
	        model.addAttribute("student", new Student());
	        return "add-student";
	    }

	    @PostMapping("/save")
	    public String save(@ModelAttribute Student student) {
	        service.saveStudent(student);
	        return "redirect:/";
	    }

	    @GetMapping("/edit/{id}")
	    public String edit(@PathVariable Long id, Model model) {
	       Student student=service.getStudentById(id);
	       model.addAttribute("student", student);
	       return "add-student";
	    }

	    @GetMapping("/delete/{id}")
	    public String delete(@PathVariable Long id) {
	        service.deleteStudent(id);
	        return "redirect:/";
	    }
	 
}
