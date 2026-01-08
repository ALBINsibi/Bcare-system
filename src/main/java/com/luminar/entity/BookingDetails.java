package com.luminar.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "booking_details")
public class BookingDetails {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "booking_id")
    private Long bookingId;

    @ManyToOne
    @JoinColumn(name = "parent_id")
    private ParentDetails parent;

    @ManyToOne
    @JoinColumn(name = "babysitter_id")
    private BabysitterDetails babysitter;

    private String bookingDate;
    private String startTime;
    private String endTime;

    // Getters & Setters
    public Long getBookingId() {
        return bookingId;
    }

    public void setBookingId(Long bookingId) {
        this.bookingId = bookingId;
    }

    public ParentDetails getParent() {
        return parent;
    }

    public void setParent(ParentDetails parent) {
        this.parent = parent;
    }

    public BabysitterDetails getBabysitter() {
        return babysitter;
    }

    public void setBabysitter(BabysitterDetails babysitter) {
        this.babysitter = babysitter;
    }

    public String getBookingDate() {
        return bookingDate;
    }

    public void setBookingDate(String bookingDate) {
        this.bookingDate = bookingDate;
    }

    public String getStartTime() {
        return startTime;
    }

    public void setStartTime(String startTime) {
        this.startTime = startTime;
    }

    public String getEndTime() {
        return endTime;
    }

    public void setEndTime(String endTime) {
        this.endTime = endTime;
    }

   //for jsp 
    public Long getParentId() {
        return parent != null ? parent.getParentId() : null;
    }

    public Long getBabysitterId() {
        return babysitter != null ? babysitter.getbId() : null;
    }
}
