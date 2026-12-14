package com.example.demo.controller;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;

import com.example.demo.entity.Student;
import com.example.demo.service.StudentService;

@Controller
public class StudentController {

    private final StudentService service;

    public StudentController(StudentService service) {
        this.service = service;
    }

    // http://localhost:8083/
    @RequestMapping("/")
    public String home() {
        return "index";
    }

    // Open insert form
    @RequestMapping("/insert")
    public String insertPage() {
        return "insert";
    }

    // Save student details
    @RequestMapping(value = "/save", method =
    		RequestMethod.POST)
    public String saveStudent(@RequestParam String name,
                              @RequestParam String email,
                              @RequestParam String course,
                              Model model) {

        Student student = new Student();
        student.setName(name);
        student.setEmail(email);
        student.setCourse(course);

        service.insertStudent(student);
        model.addAttribute("message", "Student inserted successfully!");
        return "message";
    }

    // Display all students
    @RequestMapping("/display")
    public String displayStudents(Model model) {
        model.addAttribute("students", service
        		                  .getAllStudents());
        return "display";
    }

    // Open search page
    @RequestMapping("/search")
    public String searchPage() {
        return "search";
    }

    // Search student by ID
    @RequestMapping("/find")
    public String findStudent(@RequestParam int id, 
    		                         Model model) {
        Student student = service.getStudent(id).
        		                        orElse(null);
        model.addAttribute("student", student);
        return "search-result";
    }

    // Open update form with existing student details
    @RequestMapping("/edit")
    public String editStudent(@RequestParam int id,
    		       Model model) {
        Student student = service.getStudent(id)
        		                  .orElse(null);
        model.addAttribute("student", student);
        return "update";
    }

    // Update student details
    @RequestMapping(value = "/update",
    		       method = RequestMethod.POST)
    public String updateStudent(@RequestParam int id,
                                @RequestParam String name,
                                @RequestParam String email,
                                @RequestParam String course,
                                Model model) {

        Student student = new Student();
        student.setId(id);
        student.setName(name);
        student.setEmail(email);
        student.setCourse(course);

        service.updateStudent(student);
        model.addAttribute("message", "Student updated successfully!");
        return "message";
    }

    // Delete student by ID
    @RequestMapping("/delete")
    public String deleteStudent(@RequestParam int id, Model model) {
        service.deleteStudent(id);
        model.addAttribute("message", "Student deleted successfully!");
        return "message";
    }
}
