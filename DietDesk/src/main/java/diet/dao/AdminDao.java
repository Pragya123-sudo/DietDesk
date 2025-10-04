package diet.dao;

import java.sql.*;
import java.sql.Date;
import java.util.*;

import diet.beans.Contact;
import diet.beans.DietitianDetails;
import diet.beans.FeedBack;
import diet.beans.UserDetails;
import diet.dbutils.DBConnection;

public class AdminDao {

	// .........................Method 1 for View
	// Contact............................

	public ArrayList<Contact> allContacts() {
		ArrayList<Contact> contactList = new ArrayList<Contact>();
		Connection con = DBConnection.openConnection();
		PreparedStatement ps = null;
		ResultSet rs = null;
		Contact contact = null;

		String selectQuery = "select * from contact order by date desc";
		try {
			ps = con.prepareStatement(selectQuery);
			rs = ps.executeQuery();
			/* id, name, email, phone, question, date */
			while (rs.next()) {

				String name = rs.getString("name");
				String email = rs.getString("email");
				String phone = rs.getString("phone");
				String question = rs.getString("question");
				Date date = rs.getDate("date");
				int id = rs.getInt("id");

				contact = new Contact(name, email, phone, question, date);// obect creation
				contact.setId(id);
				// ......................adding object into
				// arrayList......................................

				contactList.add(contact);

			}

		} catch (SQLException se) {

			se.printStackTrace();
		} finally {
			try {
				if (rs != null)
					rs.close();
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (SQLException se) {

			}

		}
		return contactList;// returning arrayList to the Caller

	}

	// .........................Method 2 for View
	// Contact.............................

	public ArrayList<UserDetails> allUsers() {
		ArrayList<UserDetails> userList = new ArrayList<UserDetails>();
		Connection con = DBConnection.openConnection();
		PreparedStatement ps = null;
		ResultSet rs = null;
		UserDetails user = null;

		String selectQuery = "select * from user_details";
		try {
			ps = con.prepareStatement(selectQuery);
			rs = ps.executeQuery();
			/* email, password, name, phone, city, profile_pic */
			while (rs.next()) {

				String email = rs.getString("email");
				String password=rs.getString("password");
				String name = rs.getString("name");
				String phone = rs.getString("phone");
				String city = rs.getString("city");
				String profile_pic=rs.getString("profile_pic");
				user = new UserDetails();
				user.setEmail(email);
				user.setPassword(password);
				user.setName(name);
				user.setPhone(phone);
				user.setCity(city);
				user.setProfile_pic(profile_pic);
			
				
				// ......................adding object into
				// arrayList......................................

				userList.add(user);

			}

		} catch (SQLException se) {

			se.printStackTrace();
		} finally {
			try {
				if (rs != null)
					rs.close();
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (SQLException se) {

			}

		}
		return userList;// returning arrayList to the Caller

	}
	
	
	// .........................Method 3 for View
		// Dietitinas.............................

		public ArrayList<DietitianDetails> allDietitians() {
			ArrayList<DietitianDetails> dietList = new ArrayList<DietitianDetails>();
			Connection con = DBConnection.openConnection();
			PreparedStatement ps = null;
			ResultSet rs = null;
			DietitianDetails diet = null;

			String selectQuery = "select * from dietitian_details";
			try {
				ps = con.prepareStatement(selectQuery);
				rs = ps.executeQuery();
				/*email, password, name, phone, qualification, gender, experience, skills, city, registration, profile_pic*/
				while (rs.next()) {

					String email = rs.getString("email");
					String password = rs.getString("password");
					String name = rs.getString("name");
					String phone = rs.getString("phone");
					String qualification = rs.getString("qualification");
					String gender = rs.getString("gender");
					String experience = rs.getString("experience");
					String skills = rs.getString("skills");
					String city=rs.getString("city");
					String registration = rs.getString("registration");
					String profile_pic = rs.getString("profile_pic");

					diet = new DietitianDetails();
					diet.setEmail(email);
					diet.setPassword(password);
					diet.setName(name);
					diet.setPhone(phone);
					diet.setQualification(qualification);
					diet.setGender(gender);
					diet.setExperience(experience);
					diet.setSkills(skills);
					diet.setCity(city);
					diet.setRegistration(registration);
					diet.setProfile_pic(profile_pic);
				
					
					// ......................adding object into
					// arrayList......................................

					dietList.add(diet);

				}

			} catch (SQLException se) {

				se.printStackTrace();
			} finally {
				try {
					if (rs != null)
						rs.close();
					if (ps != null)
						ps.close();
					if (con != null)
						con.close();
				} catch (SQLException se) {

				}

			}
			return dietList;// returning arrayList to the Caller

		}
		
		
		
		
		public ArrayList<DietitianDetails> allDietitiansIndex() {
			ArrayList<DietitianDetails> dietList = new ArrayList<DietitianDetails>();
			Connection con = DBConnection.openConnection();
			PreparedStatement ps = null;
			ResultSet rs = null;
			DietitianDetails diet = null;

			String selectQuery = "select * from dietitian_details order by email desc limit 6";
			try {
				ps = con.prepareStatement(selectQuery);
				rs = ps.executeQuery();
				/*email, password, name, phone, qualification, gender, experience, skills, city, registration, profile_pic*/
				while (rs.next()) {

					String email = rs.getString("email");
					String password = rs.getString("password");
					String name = rs.getString("name");
					String phone = rs.getString("phone");
					String qualification = rs.getString("qualification");
					String gender = rs.getString("gender");
					String experience = rs.getString("experience");
					String skills = rs.getString("skills");
					String city=rs.getString("city");
					String registration = rs.getString("registration");
					String profile_pic = rs.getString("profile_pic");

					diet = new DietitianDetails();
					diet.setEmail(email);
					diet.setPassword(password);
					diet.setName(name);
					diet.setPhone(phone);
					diet.setQualification(qualification);
					diet.setGender(gender);
					diet.setExperience(experience);
					diet.setSkills(skills);
					diet.setCity(city);
					diet.setRegistration(registration);
					diet.setProfile_pic(profile_pic);
				
					
					// ......................adding object into
					// arrayList......................................

					dietList.add(diet);

				}

			} catch (SQLException se) {

				se.printStackTrace();
			} finally {
				try {
					if (rs != null)
						rs.close();
					if (ps != null)
						ps.close();
					if (con != null)
						con.close();
				} catch (SQLException se) {

				}

			}
			return dietList;// returning arrayList to the Caller

		}
		
		
		
		

	//....................Delete contact code..................
	public int deleteContact(String[] array) {
		
		Connection con=DBConnection.openConnection();
		PreparedStatement ps=null;
		String deleteQuery="delete from contact where id=?";
		int status=0;
		
		try {
			ps=con.prepareStatement(deleteQuery);
			con.setAutoCommit(false);
			for(int i=0;i<array.length;i++) {
				
				int id=Integer.parseInt(array[i]);
				ps.setInt(1, id);
				
				// Batch processing ...> for huge amount of we doint batch processing 
				
				ps.addBatch();// it willl add all the data into bufffer
			}
			
			int [] rowsStatus=ps.executeBatch();
			int flag=0;
			for(int i=0;i<rowsStatus.length;i++) {
				if(rowsStatus[i]<0) {
					 flag=1;
					break;
				}
			}
			
			if (flag==0) {
				status=1;
				con.setAutoCommit(true);
			}
			
			
			
		} catch (SQLException se) {
			se.printStackTrace();
		}
		
		return status;
	}
	
	
	//....................Delete feedback code..................
		public int deleteFeedBack(String[] array) {
			
			Connection con=DBConnection.openConnection();
			PreparedStatement ps=null;
			String deleteQuery="delete from feedback where id=?";
			int status=0;
			
			try {
				ps=con.prepareStatement(deleteQuery);
				con.setAutoCommit(false);
				for(int i=0;i<array.length;i++) {
					
					int id=Integer.parseInt(array[i]);
					ps.setInt(1, id);
					
					// Batch processing ...> for huge amount of we doint batch processing 
					
					ps.addBatch();// it willl add all the data into bufffer
				}
				
				int [] rowsStatus=ps.executeBatch();
				int flag=0;
				for(int i=0;i<rowsStatus.length;i++) {
					if(rowsStatus[i]<0) {
						 flag=1;
						break;
					}
				}
				
				if (flag==0) {
					status=1;
					con.setAutoCommit(true);
				}
				
				
				
			} catch (SQLException se) {
				se.printStackTrace();
			}
			
			return status;
		}
	
	public ArrayList<FeedBack> allFeedBacks() { 
		ArrayList<FeedBack> feedbackList = new ArrayList<FeedBack>();

		Connection con = DBConnection.openConnection();
		PreparedStatement ps = null;
		ResultSet rs = null;

		FeedBack feedback = null;

		String selectQuery = "select * from feedback";

		try {
			ps = con.prepareStatement(selectQuery);
			rs = ps.executeQuery();
//id, name, email, rating, review, date
			while (rs.next()) {
				String name = rs.getString("name");
				String email = rs.getString("email");
				String rating = rs.getString("rating");
				String review = rs.getString("review");
				Date date = rs.getDate("date");
				int id = rs.getInt("id");

				// Creating object of UserDetails bean
				feedback = new FeedBack(name, email, rating, review, date);
				feedback.setId(id);

				// Adding object into ArrayList
				feedbackList.add(feedback);
			}

		} catch (SQLException se) {
			se.printStackTrace();
		} finally {
			try {
				if (ps != null)
					ps.close();
				if (con != null)
					con.close();
			} catch (SQLException se) {
				se.printStackTrace();
			}
		}

		// Returning user list
		return feedbackList;
	}

	
	
}