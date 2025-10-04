package diet.dbutils;
import java.sql.*;
import java.util.ResourceBundle; //to read data from properties file
public class DBConnection {
	private static Connection con;
	private static ResourceBundle rb;
	public static Connection openConnection()
	{
		try 
		{
			//Creating object of resource bundle with file reference 
			rb=ResourceBundle.getBundle("diet/dbutils/db_info");
			String dbUser=rb.getString("app.dbUserId");//reading data from properties file
			String dbUserPass=rb.getString("app.dbUserPass");
			String dbURL=rb.getString("app.dbURL");
			System.out.println("userId is "+dbUser);
			System.out.println(rb);
			Class.forName("com.mysql.cj.jdbc.Driver");
			//con=DriverManager.getConnection("jdbc:mysql://localhost:3306/diet_db","root","root");
			
			con=DriverManager.getConnection(dbURL,dbUser,dbUserPass);
		}
		catch(ClassNotFoundException | SQLException cse)
		{
			cse.printStackTrace();
		}
		return con;
	}
	
	/*
	 * public static void main(String[] args) { Connection con=openConnection();
	 * System.out.println(con); }
	 */
	 
}
