package diet.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import diet.beans.DietitianDetails;
import diet.beans.DietitianTips;
import diet.beans.UserDetails;
import diet.dbutils.DBConnection;

public class DietitianDao {

	public int registerDiet(DietitianDetails diet) {
		int status=0;
		Connection con=DBConnection.openConnection();
		String insertQuery="insert into dietitian_details(email, password, name, phone, qualification, gender, experience, skills, city, registration, profile_pic) values(?,?,?,?,?,?,?,?,?,?,?)";
		PreparedStatement ps=null;//responsible to communicate with database table
		try
		{
			ps=con.prepareStatement(insertQuery);//it passes the query to mysql and
			//compiler compile the query and ps holds the address of compiled query
			
			//code for inserting data into the table
			ps.setString(1, diet.getEmail());
			ps.setString(2, diet.getPassword());
			ps.setString(3, diet.getName());
			ps.setString(4, diet.getPhone());
			ps.setString(5, diet.getQualification());
			ps.setString(6, diet.getGender());
			ps.setString(7, diet.getExperience());
			ps.setString(8, diet.getSkills());
			ps.setString(9, diet.getCity());
			ps.setString(10, diet.getRegistration());
			ps.setString(11, diet.getProfile_pic());
			System.out.println(ps);//for sql testing
			//method calling for executing insert query
			status=ps.executeUpdate();
		}
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		finally
		{
			try
			{
				if(ps!=null)
					ps.close();
				if(con!=null)
					con.close();
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
		}
		return status;
	}

	public boolean dietLogin(String dietId, String dietPassword) {
		Connection con=DBConnection.openConnection();
		String selectQuery="select * from dietitian_details where email=? and password=?";
		PreparedStatement ps=null;
		ResultSet rs=null;//it will hold the data returned by select query
		try
		{
			ps=con.prepareStatement(selectQuery);
			ps.setString(1, dietId);
			ps.setString(2, dietPassword);
			System.out.println(ps);
			//code to send this sql to database
			rs=ps.executeQuery();//rs will hold the reference of the rows returned by dbms
			if(rs.next()==true)//if there will data
			{
				return true;
			}
		}
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		finally
		{
			try
			{
				if(rs!=null)
					rs.close();
				if(ps!=null)
					ps.close();
				if(con!=null)
					con.close();
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
		}
		return false;
	}
	
	//method 4 for dietitian profile
		public DietitianDetails dietProfile(String dietId)
		{
			Connection con=DBConnection.openConnection();
			String selectQuery="select * from dietitian_details where email=?";
			PreparedStatement ps=null;
			ResultSet rs=null;
			DietitianDetails diet=null;//creating reference of Bean class
			try
			{
				ps=con.prepareStatement(selectQuery);
				ps.setString(1, dietId);
				System.out.println(ps);
				rs=ps.executeQuery();
				rs.next();//to put the cursor on that row
				String DietName=rs.getString("name");//read column value
				String DietPhone=rs.getString("phone");
				String DietQualification=rs.getString("qualification");
				String DietGender=rs.getString("gender");
				String DietExperience=rs.getString("experience");
				String DietSkills=rs.getString("skills");
				String DietCity=rs.getString("city");
				String DietRegistration=rs.getString("registration");
				String DietitianPic=rs.getString("profile_pic");
				diet=new DietitianDetails();//creating bean class object
				diet.setName(DietName);
				diet.setPhone(DietPhone);
				diet.setQualification(DietQualification);
				diet.setGender(DietGender);
				diet.setExperience(DietExperience);
				diet.setSkills(DietSkills);
				diet.setCity(DietCity);
				diet.setRegistration(DietRegistration);
				diet.setProfile_pic(DietitianPic);
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
			finally
			{
				try
				{
					if(rs!=null)
						rs.close();
					if(ps!=null)
						ps.close();
					if(con!=null)
						con.close();
				}
				catch(SQLException se)
				{
					se.printStackTrace();
				}
			}
			return diet;
		}

		public int editProfile(DietitianDetails diet) {
			Connection con=DBConnection.openConnection();
			PreparedStatement ps=null;
			String updateQuery="update dietitian_details set phone=?,qualification=?,experience=?,skills=?,city=? where email=?";
			int status=0;
			try {
				ps=con.prepareStatement(updateQuery);
				ps.setString(1, diet.getPhone());
				ps.setString(2, diet.getQualification());
				ps.setString(3, diet.getExperience());
				ps.setString(4, diet.getSkills());
				ps.setString(5, diet.getCity());
				ps.setString(6, diet.getEmail());
				System.out.println(ps);
				status=ps.executeUpdate();//insert,update,delete
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
			return status;
		}
		
		//Method to post tips by dietitian
		public int addTips(DietitianTips tips) {
			int status=0;
			Connection con=DBConnection.openConnection();
			String insertQuery="insert into dietitian_tips(email, content, date) values(?,?,?)";
			PreparedStatement ps=null;
			try
			{
				ps=con.prepareStatement(insertQuery);
				ps.setString(1, tips.getEmail());
				ps.setString(2, tips.getContent());
				ps.setDate(3, tips.getDate());
			System.out.println(ps);
			status=ps.executeUpdate();
			}
		catch(SQLException se)
		{
			se.printStackTrace();
		}
		finally
		{
			try
			{
				if(ps!=null)
					ps.close();
				if(con!=null)
					con.close();
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
		}
		return status;
		}

		public boolean checkEmail(String emailId) {
			Connection con=DBConnection.openConnection();
			PreparedStatement ps=null;
			ResultSet rs=null;
			String selectQuery="select email from dietitian_details where email=?";
			try {
				ps=con.prepareStatement(selectQuery);
				ps.setString(1, emailId);
				System.out.println(ps);
				rs=ps.executeQuery();
				if(rs.next())
				{
					return true;
				}
			}
			catch(SQLException se)
			{
				se.printStackTrace();
			}
			finally
			{
				try
				{
					if(rs!=null)
						rs.close();
					if(ps!=null)
						ps.close();
					if(con!=null)
						con.close();
				}
				catch(SQLException se)
				{
					se.printStackTrace();
				}
			}
			return false;
		}
}
