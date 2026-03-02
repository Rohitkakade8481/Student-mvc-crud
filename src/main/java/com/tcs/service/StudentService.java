package com.tcs.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.tcs.model.Student;
import com.tcs.repo.StudentRepository;

@Service
public class StudentService {
	
	private StudentRepository repo;

	public StudentService(StudentRepository repo) {
		this.repo = repo;
	}
	   public List<Student> getAllStudents() {
	        return repo.findAll();
	    }

	    public Student getStudentById(Long id) {
	        return repo.findById(id).orElse(null);
	    }

	    public void saveStudent(Student student) {
	        repo.save(student); 
	    }

	    public void deleteStudent(Long id) {
	        repo.deleteById(id);
	    }

}
