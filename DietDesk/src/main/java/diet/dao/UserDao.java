package diet.dao;
import java.sql.*;
import java.util.ArrayList;

import diet.beans.DietitianDetails;
import diet.beans.FeedBack;
import diet.beans.UserDetails;
import diet.dbutils.DBConnection;

public class UserDao {

	public int addFeedBack(FeedBack fb) {
		int status=0;
		//create connection with database
		Connection con=DBConnection.openConnection();
		String insertQuery="insert into feedback(email, name, rating, review, date) values(?,?,?,?,?)";
		PreparedStatement ps=null;//responsible to communicate with database table
		try
		{
			ps=con.prepareStatement(insertQuery);//it passes the query to mysql and
			//compiler compile the query and ps holds the address of compiled query
			
			//code for inserting data into the table
			/* ps.setString(1, fb.getId()); */
			ps.setString(1, fb.getEmail());
			ps.setString(2, fb.getName());
			ps.setString(3, fb.getRating());
			ps.setString(4, fb.getReview());
			ps.setDate(5, fb.getDate());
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
	
	//------Method 2 for user Registration--------
	public int registerUser(UserDetails user) {
		int status=0;
		Connection con=DBConnection.openConnection();
		String insertQuery="insert into user_details(email, password, name, phone, city, profile_pic) values(?,?,?,?,?,?)";
		PreparedStatement ps=null;//responsible to communicate with database table
		try
		{
			ps=con.prepareStatement(insertQuery);//it passes the query to mysql and
			//compiler compile the query and ps holds the address of compiled query
			
			//code for inserting data into the table
			ps.setString(1, user.getEmail());
			ps.setString(2, user.getPassword());
			ps.setString(3, user.getName());
			ps.setString(4, user.getPhone());
			ps.setString(5, user.getCity());
			ps.setString(6, user.getProfile_pic());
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
	//========Method 3 for userlogin=========
	public boolean userLogin(String userId, String userPassword) {
		Connection con=DBConnection.openConnection();
		String selectQuery="select * from user_details where email=? and password=?";
		PreparedStatement ps=null;
		ResultSet rs=null;//it will hold the data returned by select query
		try
		{
			ps=con.prepareStatement(selectQuery);
			ps.setString(1, userId);
			ps.setString(2, userPassword);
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
	
	//method 4 for user profile
	public UserDetails userProfile(String userId)
	{
		Connection con=DBConnection.openConnection();
		String selectQuery="select * from user_details where email=?";
		PreparedStatement ps=null;
		ResultSet rs=null;
		UserDetails user=null;//creating reference of Bean class
		try
		{
			ps=con.prepareStatement(selectQuery);
			ps.setString(1, userId);
			System.out.println(ps);
			rs=ps.executeQuery();
			rs.next();//to put the cursor on that row
			String UserName=rs.getString("name");//read column value
			String UserPhone=rs.getString("phone");
			String UserCity=rs.getString("city");
			String UserPic=rs.getString("profile_pic");
			user=new UserDetails();//creating bean class object
			user.setCity(UserCity);
			user.setEmail(userId);
			user.setName(UserName);
			user.setPhone(UserPhone);
			user.setProfile_pic(UserPic);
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
		return user;
	}

	public int editProfile(UserDetails user) 
	{
		Connection con=DBConnection.openConnection();
		PreparedStatement ps=null;
		String updateQuery="update user_details set city=?,phone=? where email=?";
		int status=0;
		try {
			ps=con.prepareStatement(updateQuery);
			ps.setString(1, user.getCity());
			ps.setString(2, user.getPhone());
			ps.setString(3, user.getEmail());
			System.out.println(ps);
			status=ps.executeUpdate();//insert,update,delete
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

	//Method to search Dietitian
		public ArrayList<DietitianDetails> searchDietitian(String userCity) {
		ArrayList<DietitianDetails>list=new ArrayList<DietitianDetails>();
		Connection con=DBConnection.openConnection();
		PreparedStatement ps=null;
		DietitianDetails diet=null;
		int status=0;
		ResultSet rs=null;
		String searchQuery="Select * from dietitian_details where city like ?";
		try {
			ps=con.prepareStatement(searchQuery);
			ps.setString(1, userCity+"%");
			System.out.println(ps);
			rs=ps.executeQuery();
			while (rs.next()) {
			String email=rs.getString("email");
			String name=rs.getString("name");
			String phone=rs.getString("phone");
			String qualification=rs.getString("qualification");
			String gender=rs.getString("gender");
			String experience=rs.getString("experience");
			String skills=rs.getString("skills");
			String city=rs.getString("city");
			String registration=rs.getString("registration");
			String profile_pic=rs.getString("profile_pic");
			diet=new DietitianDetails(email, name, phone, qualification, gender, experience, skills, city, registration, profile_pic);
			list.add(diet);
			}
			
			System.out.println("total dietitian is "+list.size());
			
		} 
		catch (SQLException se) 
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
		return list;
	}

		//---------AJAX Email checking code----------
		public boolean checkEmail(String emailId) {
			Connection con=DBConnection.openConnection();
			PreparedStatement ps=null;
			ResultSet rs=null;
			String selectQuery="select email from user_details where email=?";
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
