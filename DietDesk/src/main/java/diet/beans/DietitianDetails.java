package diet.beans;

public class DietitianDetails {
	private String email, password, name, phone, qualification, gender, experience, skills, city, registration, profile_pic;
	
	public DietitianDetails() {
		super();
		// TODO Auto-generated constructor stub
	}
	
	public DietitianDetails(String email, String name, String phone, String qualification, String gender,
			String experience, String skills, String city, String registration, String profile_pic) {
		super();
		this.email = email;
		this.name = name;
		this.phone = phone;
		this.qualification = qualification;
		this.gender = gender;
		this.experience = experience;
		this.skills = skills;
		this.city = city;
		this.registration = registration;
		this.profile_pic = profile_pic;
	}

	public DietitianDetails(String email, String password, String name, String phone, String qualification,
			String gender, String experience, String skills, String city, String registration, String profile_pic) {
		super();
		this.email = email;
		this.password = password;
		this.name = name;
		this.phone = phone;
		this.qualification = qualification;
		this.gender = gender;
		this.experience = experience;
		this.skills = skills;
		this.city = city;
		this.registration = registration;
		this.profile_pic = profile_pic;
	}

	public String getEmail() {
		return email;
	}

	public void setEmail(String email) {
		this.email = email;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getName() {
		return name;
	}

	public void setName(String name) {
		this.name = name;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}

	public String getQualification() {
		return qualification;
	}

	public void setQualification(String qualification) {
		this.qualification = qualification;
	}

	public String getGender() {
		return gender;
	}

	public void setGender(String gender) {
		this.gender = gender;
	}

	public String getExperience() {
		return experience;
	}

	public void setExperience(String experience) {
		this.experience = experience;
	}

	public String getSkills() {
		return skills;
	}

	public void setSkills(String skills) {
		this.skills = skills;
	}

	public String getCity() {
		return city;
	}

	public void setCity(String city) {
		this.city = city;
	}

	public String getRegistration() {
		return registration;
	}

	public void setRegistration(String registration) {
		this.registration = registration;
	}

	public String getProfile_pic() {
		return profile_pic;
	}

	public void setProfile_pic(String profile_pic) {
		this.profile_pic = profile_pic;
	}
	
}
