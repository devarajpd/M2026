package com.lms.service;

import com.lms.entity.LeaveApplication;
import com.lms.entity.LeaveStatus;
import com.lms.entity.LeaveType;
import com.lms.repository.LeaveApplicationRepository;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Optional;
import java.util.stream.Collectors;

@Service
@Transactional
public class LeaveApplicationService {

    @Autowired
    private LeaveApplicationRepository leaveApplicationRepository;

    public List<LeaveApplication> getAllLeaveApplications() {
        return leaveApplicationRepository.findAll();
    }

    public Optional<LeaveApplication> getLeaveApplicationById(Long id) {
        return leaveApplicationRepository.findById(id);
    }

    public LeaveApplication submitLeaveApplication(LeaveApplication leaveApplication) {
        leaveApplication.setApplicationDate(LocalDateTime.now());
        leaveApplication.setStatus(LeaveStatus.PENDING);
        return leaveApplicationRepository.save(leaveApplication);
    }

    public List<LeaveApplication> getApplicationsByEmployee(Long employeeId) {
        return leaveApplicationRepository.findByEmployeeEmployeeId(employeeId);
    }

    public List<LeaveApplication> getApplicationsByStatus(LeaveStatus status) {
        return leaveApplicationRepository.findByStatus(status);
    }

    public List<LeaveApplication> getApplicationsByLeaveType(LeaveType leaveType) {
        return leaveApplicationRepository.findByLeaveType(leaveType);
    }

    public LeaveApplication approveLeaveApplication(Long id, String remarks) {
        LeaveApplication application = leaveApplicationRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Leave application not found with id: " + id));

        if (!application.canBeProcessed()) {
            throw new IllegalArgumentException("Cannot approve an application that has already been " + 
                    application.getStatus().getDisplayName().toLowerCase());
        }

        application.setStatus(LeaveStatus.APPROVED);
        application.setRemarks(remarks);
        application.setProcessedDate(LocalDateTime.now());

        return leaveApplicationRepository.save(application);
    }

    public LeaveApplication rejectLeaveApplication(Long id, String remarks) {
        LeaveApplication application = leaveApplicationRepository.findById(id)
                .orElseThrow(() -> new IllegalArgumentException("Leave application not found with id: " + id));

        if (!application.canBeProcessed()) {
            throw new IllegalArgumentException("Cannot reject an application that has already been " + 
                    application.getStatus().getDisplayName().toLowerCase());
        }

        application.setStatus(LeaveStatus.REJECTED);
        application.setRemarks(remarks);
        application.setProcessedDate(LocalDateTime.now());

        return leaveApplicationRepository.save(application);
    }

    public List<LeaveApplication> searchAndFilter(Long employeeId, LeaveStatus status, LeaveType leaveType) {
        List<LeaveApplication> applications;

        if (employeeId != null) {
            applications = leaveApplicationRepository.findByEmployeeEmployeeId(employeeId);
        } else {
            applications = leaveApplicationRepository.findAll();
        }

        if (status != null) {
            applications = applications.stream()
                    .filter(app -> app.getStatus() == status)
                    .collect(Collectors.toList());
        }

        if (leaveType != null) {
            applications = applications.stream()
                    .filter(app -> app.getLeaveType() == leaveType)
                    .collect(Collectors.toList());
        }

        return applications;
    }

    public List<LeaveApplication> getPendingApplications() {
        return leaveApplicationRepository.findByStatus(LeaveStatus.PENDING);
    }
}
