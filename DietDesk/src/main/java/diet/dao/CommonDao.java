package diet.dao;

import diet.beans.Contact;
import diet.beans.DietitianDetails;
import diet.beans.DietitianTips;
import diet.beans.FeedBack;
import diet.beans.UserDetails;
import diet.dbutils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
public class CommonDao {

	
	//view all feedbacks method
	public ArrayList<FeedBack> allFeedBacks()
	{
		Connection con=DBConnection.openConnection();
		PreparedStatement ps=null;
		ResultSet rs=null;
		ArrayList<FeedBack>feedbackList=new ArrayList<>();
		String selectQuery="select f.name,f.rating,f.review,f.date,u.profile_pic from feedback f,user_details u where f.email=u.email order by f.date desc limit 3";
		try {
			ps=con.prepareStatement(selectQuery);
			rs=ps.executeQuery();
			while(rs.next())
			{
				String name=rs.getString("name");
				String rating=rs.getString("rating");
				String review=rs.getString("review");
				String profile_pic=rs.getString("profile_pic");
				//UserDetails object to set Pic
				UserDetails user=new UserDetails();
				user.setProfile_pic(profile_pic);
				//FeedBack Bean Object to set feedback details along with pic
				FeedBack feedback=new FeedBack();
				feedback.setName(name);
				feedback.setRating(rating);
				feedback.setReview(review);
				feedback.setUser(user);//HAS-A-Relationship
				//Adding Feedback object into ArrayList
				feedbackList.add(feedback);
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
		return feedbackList;
	}
	
	public int addContact(Contact c) 
	{
		int status=0;
		//create connection with database
		Connection con=DBConnection.openConnection();
		String insertQuery="insert into contact(name, email, phone, question, date) values(?,?,?,?,?)";
		PreparedStatement ps=null;//responsible to communicate with database table
		try
		{
			ps=con.prepareStatement(insertQuery);//it passes the query to mysql and
			//compiler compile the query and ps holds the address of compiled query
			
			//code for inserting data into the table
			ps.setString(1, c.getName());
			ps.setString(2, c.getEmail());
			ps.setString(3, c.getPhone());
			ps.setString(4, c.getQuestion());
			ps.setDate(5, c.getDate());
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
	
	
	public ArrayList<DietitianTips> allDietitianTips()
	{
		Connection con=DBConnection.openConnection();
		String insertQuery="select * from dietitian_tips order by date desc limit 3";
		PreparedStatement ps=null;
		ResultSet rs=null;
		ArrayList<DietitianTips> tipsList=new ArrayList<>();
		try
		{
			ps=con.prepareStatement(insertQuery);
			System.out.println(ps);
		rs=ps.executeQuery();
		while(rs.next())
		{
		String email=rs.getString("email");
		String content=rs.getString("content");
		Date date=rs.getDate("date");
		
		DietitianDetails dietitian=new DietitianDetails();
		
		DietitianTips dietitianTips=new DietitianTips();
		dietitianTips.setEmail(email);
		dietitianTips.setContent(content);
		dietitianTips.setDate(date);
		
		tipsList.add(dietitianTips);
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
		return tipsList;
	}

	
}
