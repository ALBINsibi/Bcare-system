package com.luminar.entity;

import jakarta.persistence.*;

@Entity
@Table(name = "babysitter_details")
public class BabysitterDetails {

	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	@Column(name = "b_id")
	private Long bId;

	@ManyToOne
	@JoinColumn(name = "u_id")
	private User user;

	private String name;
	private String experience;

	@Column(name = "hour_rate")
	private String hourRate;

	private String phone;
	private String address;

	// getters & setters
	public Long getbId() {
		return bId;
	}

	public void setbId(Long bId) {
		this.bId = bId;
	}

	public User getUser() {
		return user;
	}

	public void setUser(User user) {
		this.user = user;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getExperience() {
		return experience;
	}

	public void setExperience(String experience) {
		this.experience = experience;
	}

	public String getHourRate() {
		return hourRate;
	}

	public void setHourRate(String hourRate) {
		this.hourRate = hourRate;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}
}
