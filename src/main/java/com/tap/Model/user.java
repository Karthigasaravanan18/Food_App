package com.tap.Model;

import java.sql.Timestamp;

public class user {
	int userId;
	private String userName;
	private  String password;
	private String email;
	private String address;
	private String role;
	private Timestamp createdDate;
	private Timestamp lastlogindate;
	
	public user() {
		
	}
	

	public user(int userId, String userName, String password, String email, String address, String role,
			Timestamp createdDate, Timestamp lastlogindate) {
		super();
		this.userId = userId;
		this.userName = userName;
		this.password = password;
		this.email = email;
		this.address = address;
		this.role = role;
		this.createdDate = createdDate;
		this.lastlogindate = lastlogindate;
	}


	public user(String userName, String password, String email, String address, String role) {
		super();
		this.userName = userName;
		this.password = password;
		this.email = email;
		this.address = address;
		this.role = role;
		
	}

	public int getUserId() {
		return userId;
	}

	public void setUserId(int userId) {
		this.userId = userId;
	}

	public String getUserName() {
		return userName;
	}

	public void setUserName(String userName) {
		this.userName = userName;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getAddress() {
		return address;
	}

	public void setAddress(String address) {
		this.address = address;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public Timestamp getCreatedDate() {
		return createdDate;
	}

	public void setCreatedDate(Timestamp createdDate) {
		this.createdDate = createdDate;
	}

	public Timestamp getLastLoginDate() {
	    return lastlogindate;
	}

	public void setLastLoginDate(Timestamp lastLoginDate) {
	    this.lastlogindate = lastLoginDate;
	}

	@Override
	public String toString() {
		return "user [userId=" + userId + ", userName=" + userName + ", password=" + password + ", email=" + email
				+ ", address=" + address + ", role=" + role + ", createdDate=" + createdDate + ", lastlogindate="
				+ lastlogindate + "]";
	}
	
	

}

	