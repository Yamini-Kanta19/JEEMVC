package com.Model;

public class Data {
	private Integer userId;
	private String password;
	private String fullname;
	private String email;
	private Long phoneno;
	private String gender;
	public Data() {
		super();
		// TODO Auto-generated constructor stub
	}
	public Data(Integer userId, String password, String fullname, String email, Long phoneno, String gender) {
		super();
		this.userId = userId;
		this.password = password;
		this.fullname = fullname;
		this.email = email;
		this.phoneno = phoneno;
		this.gender = gender;
	}
	public Integer getUserId() {
		return userId;
	}
	public void setUserId(Integer userId) {
		this.userId = userId;
	}
	public String getPassword() {
		return password;
	}
	public void setPassword(String password) {
		this.password = password;
	}
	public String getFullname() {
		return fullname;
	}
	public void setFullname(String fullname) {
		this.fullname = fullname;
	}
	public String getEmail() {
		return email;
	}
	public void setEmail(String email) {
		this.email = email;
	}
	public Long getPhoneno() {
		return phoneno;
	}
	public void setPhoneno(Long phoneno) {
		this.phoneno = phoneno;
	}
	public String getGender() {
		return gender;
	}
	public void setGender(String gender) {
		this.gender = gender;
	}
	@Override
	public String toString() {
		return "Data [userId=" + userId + ", password=" + password + ", fullname=" + fullname + ", email=" + email
				+ ", phoneno=" + phoneno + ", gender=" + gender + "]";
	}
	
	
}
