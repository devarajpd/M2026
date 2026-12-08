package com.lms.entity;

import jakarta.persistence.*;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import lombok.AllArgsConstructor;
import lombok.Data;
import lombok.NoArgsConstructor;

import java.time.LocalDate;
import java.time.LocalDateTime;

@Entity
@Table(name = "leave_applications")
@Data
@NoArgsConstructor
@AllArgsConstructor
public class LeaveApplication {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long applicationId;

    @ManyToOne(fetch = FetchType.EAGER)
    @JoinColumn(name = "employee_id", nullable = false)
    @NotNull(message = "Employee is required")
    private Employee employee;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    @NotNull(message = "Leave Type is required")
    private LeaveType leaveType;

    @Column(nullable = false)
    @NotNull(message = "From Date is required")
    private LocalDate fromDate;

    @Column(nullable = false)
    @NotNull(message = "To Date is required")
    private LocalDate toDate;

    @NotBlank(message = "Reason is required")
    @Column(nullable = false, columnDefinition = "TEXT")
    private String reason;

    @Column(nullable = false)
    private LocalDateTime applicationDate;

    @Enumerated(EnumType.STRING)
    @Column(nullable = false)
    private LeaveStatus status = LeaveStatus.PENDING;

    @Column(columnDefinition = "TEXT")
    private String remarks;

    @Column(name = "processed_date")
    private LocalDateTime processedDate;

    @PrePersist
    protected void onCreate() {
        if (applicationDate == null) {
            applicationDate = LocalDateTime.now();
        }
        if (status == null) {
            status = LeaveStatus.PENDING;
        }
    }

    public LeaveApplication(Employee employee, LeaveType leaveType, LocalDate fromDate, 
                           LocalDate toDate, String reason) {
        this.employee = employee;
        this.leaveType = leaveType;
        this.fromDate = fromDate;
        this.toDate = toDate;
        this.reason = reason;
        this.applicationDate = LocalDateTime.now();
        this.status = LeaveStatus.PENDING;
    }

    public int getLeaveDays() {
        return (int) (toDate.toEpochDay() - fromDate.toEpochDay() + 1);
    }

    public boolean isPending() {
        return status == LeaveStatus.PENDING;
    }

    public boolean canBeProcessed() {
        return status == LeaveStatus.PENDING;
    }
}
