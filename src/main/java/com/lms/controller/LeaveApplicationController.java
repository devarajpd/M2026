package com.lms.controller;

import com.lms.entity.Employee;
import com.lms.entity.LeaveApplication;
import com.lms.entity.LeaveStatus;
import com.lms.entity.LeaveType;
import com.lms.service.EmployeeService;
import com.lms.service.LeaveApplicationService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.validation.BindingResult;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import jakarta.validation.Valid;
import java.util.List;
import java.util.Optional;

@Controller
@RequestMapping("/leaves")
public class LeaveApplicationController {

    @Autowired
    private LeaveApplicationService leaveApplicationService;

    @Autowired
    private EmployeeService employeeService;

    // Employee Leave Application Pages
    @GetMapping
    public String listLeaveApplications(Model model) {
        List<LeaveApplication> applications = leaveApplicationService.getAllLeaveApplications();
        model.addAttribute("applications", applications);
        model.addAttribute("statuses", LeaveStatus.values());
        model.addAttribute("leaveTypes", LeaveType.values());
        return "leaves/list";
    }

    @GetMapping("/apply")
    public String showApplyForm(Model model) {
        model.addAttribute("leaveApplication", new LeaveApplication());
        model.addAttribute("employees", employeeService.getAllEmployees());
        model.addAttribute("leaveTypes", LeaveType.values());
        return "leaves/apply";
    }

    @PostMapping("/apply")
    public String submitLeaveApplication(@Valid @ModelAttribute LeaveApplication leaveApplication,
                                        BindingResult result, Model model, RedirectAttributes redirectAttributes) {
        if (result.hasErrors()) {
            model.addAttribute("employees", employeeService.getAllEmployees());
            model.addAttribute("leaveTypes", LeaveType.values());
            return "leaves/apply";
        }

        try {
            leaveApplicationService.submitLeaveApplication(leaveApplication);
            redirectAttributes.addFlashAttribute("message", "Leave application submitted successfully!");
            return "redirect:/lms/leaves";
        } catch (Exception e) {
            redirectAttributes.addFlashAttribute("error", "Error submitting leave application: " + e.getMessage());
            return "redirect:/lms/leaves/apply";
        }
    }

    @GetMapping("/{id}")
    public String viewLeaveApplication(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        Optional<LeaveApplication> application = leaveApplicationService.getLeaveApplicationById(id);
        if (application.isPresent()) {
            model.addAttribute("application", application.get());
            return "leaves/view";
        } else {
            redirectAttributes.addFlashAttribute("error", "Leave application not found!");
            return "redirect:/lms/leaves";
        }
    }

    // Manager/Admin Leave Application Management Pages
    @GetMapping("/manage")
    public String manageLeaveApplications(
            @RequestParam(required = false) Long employeeId,
            @RequestParam(required = false) LeaveStatus status,
            @RequestParam(required = false) LeaveType leaveType,
            Model model) {
        
        List<LeaveApplication> applications = leaveApplicationService.searchAndFilter(employeeId, status, leaveType);
        
        model.addAttribute("applications", applications);
        model.addAttribute("employees", employeeService.getAllEmployees());
        model.addAttribute("statuses", LeaveStatus.values());
        model.addAttribute("leaveTypes", LeaveType.values());
        model.addAttribute("selectedEmployeeId", employeeId);
        model.addAttribute("selectedStatus", status);
        model.addAttribute("selectedLeaveType", leaveType);
        
        return "leaves/manage";
    }

    @GetMapping("/manage/{id}")
    public String viewApplicationForManagement(@PathVariable Long id, Model model, RedirectAttributes redirectAttributes) {
        Optional<LeaveApplication> application = leaveApplicationService.getLeaveApplicationById(id);
        if (application.isPresent()) {
            model.addAttribute("application", application.get());
            return "leaves/manage-view";
        } else {
            redirectAttributes.addFlashAttribute("error", "Leave application not found!");
            return "redirect:/lms/leaves/manage";
        }
    }

    @PostMapping("/approve/{id}")
    public String approveLeaveApplication(@PathVariable Long id,
                                         @RequestParam(required = false) String remarks,
                                         RedirectAttributes redirectAttributes) {
        try {
            leaveApplicationService.approveLeaveApplication(id, remarks != null ? remarks : "");
            redirectAttributes.addFlashAttribute("message", "Leave application approved successfully!");
            return "redirect:/lms/leaves/manage/" + id;
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/lms/leaves/manage/" + id;
        }
    }

    @PostMapping("/reject/{id}")
    public String rejectLeaveApplication(@PathVariable Long id,
                                        @RequestParam(required = false) String remarks,
                                        RedirectAttributes redirectAttributes) {
        try {
            leaveApplicationService.rejectLeaveApplication(id, remarks != null ? remarks : "");
            redirectAttributes.addFlashAttribute("message", "Leave application rejected successfully!");
            return "redirect:/lms/leaves/manage/" + id;
        } catch (IllegalArgumentException e) {
            redirectAttributes.addFlashAttribute("error", e.getMessage());
            return "redirect:/lms/leaves/manage/" + id;
        }
    }

    @GetMapping("/employee/{employeeId}")
    public String getEmployeeLeaves(@PathVariable Long employeeId, Model model, RedirectAttributes redirectAttributes) {
        Optional<Employee> employee = employeeService.getEmployeeById(employeeId);
        if (employee.isPresent()) {
            List<LeaveApplication> applications = leaveApplicationService.getApplicationsByEmployee(employeeId);
            model.addAttribute("employee", employee.get());
            model.addAttribute("applications", applications);
            return "leaves/employee-leaves";
        } else {
            redirectAttributes.addFlashAttribute("error", "Employee not found!");
            return "redirect:/lms/leaves";
        }
    }
}
