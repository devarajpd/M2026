package com.lms.repository;

import com.lms.entity.LeaveApplication;
import com.lms.entity.LeaveStatus;
import com.lms.entity.LeaveType;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface LeaveApplicationRepository extends JpaRepository<LeaveApplication, Long> {
    List<LeaveApplication> findByEmployeeEmployeeId(Long employeeId);
    List<LeaveApplication> findByStatus(LeaveStatus status);
    List<LeaveApplication> findByLeaveType(LeaveType leaveType);
    List<LeaveApplication> findByStatusAndLeaveType(LeaveStatus status, LeaveType leaveType);
    List<LeaveApplication> findByEmployeeEmployeeIdAndStatus(Long employeeId, LeaveStatus status);
}
