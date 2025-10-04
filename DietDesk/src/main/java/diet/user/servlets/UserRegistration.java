package diet.user.servlets;

import java.io.File;
import java.io.IOException;
import java.io.PrintWriter;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletContext;
import javax.servlet.ServletException;
import javax.servlet.annotation.MultipartConfig;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.Part;

import diet.beans.UserDetails;
import diet.dao.UserDao;

/**
 * Servlet implementation class UserRegistration
 */
@MultipartConfig
@WebServlet("/UserRegistration")
public class UserRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserRegistration() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		response.setContentType("text/html");
		PrintWriter pw=response.getWriter();//pw->print data on browser
		String emailId=request.getParameter("uEmail");
		System.out.println("Email id of user is "+emailId);
		UserDao dao=new UserDao();
		boolean status=dao.checkEmail(emailId);
		if(status==true)
			pw.print(status);
		/*{
			pw.print("Email Id Already Exists");
		}*/
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String UserEmail=request.getParameter("email");
		String UserPassword=request.getParameter("password");
		String UserName=request.getParameter("name");
		String UserPhone=request.getParameter("phone");
		String UserCity=request.getParameter("city");
		
		System.out.println("*****User Registration Details*****");
		System.out.println("User Email = "+UserEmail);
		System.out.println("User Password = "+UserPassword);
		System.out.println("User Name = "+UserName);
		System.out.println("User Phone = "+UserPhone);
		System.out.println("User City = "+UserCity);
		
		Part p=request.getPart("profile_pic");
		String imageName=p.getSubmittedFileName();
		System.out.println("Uploaded image name is "+imageName);
		
		//to find the path of server where website is getting hosted
		ServletContext sc=getServletContext();//creating object of ServletContext
		String serverPath=sc.getRealPath("");
		System.out.println("Server Path is "+serverPath);
		String folderName="userPic";
		String fullPath=serverPath+folderName;
		File f=new File(fullPath);
		if(f.exists()==false)
		{
			f.mkdir();//it will create folder of userPic Name
			System.out.println("folder created");
		}
		String DBPath=folderName+File.separator+imageName;
		//uploading image into userPic folder
		String imagePathForServer=fullPath+File.separator+imageName;
		p.write(imagePathForServer);
		System.out.println("Image Uploaded on server");
		//image uploading code ends
		
		//User Registration code for DB
		//create class object
		UserDetails user=new UserDetails(UserEmail,UserPassword,UserName,UserPhone,UserCity,DBPath);
		UserDao dao=new UserDao();
		int status=dao.registerUser(user);
		if(status>0)
		{
			response.sendRedirect("/DietDesk/user/user_login.jsp");
		}
		 
	}

}
