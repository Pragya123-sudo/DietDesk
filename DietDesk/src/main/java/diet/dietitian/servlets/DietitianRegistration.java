package diet.dietitian.servlets;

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

import diet.beans.Contact;
import diet.beans.DietitianDetails;
import diet.beans.UserDetails;
import diet.dao.DietitianDao;
import diet.dao.UserDao;

/**
 * Servlet implementation class DietitianRegistration
 */
@MultipartConfig
@WebServlet("/DietitianRegistration")
public class DietitianRegistration extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DietitianRegistration() {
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
		DietitianDao dao=new DietitianDao();
		boolean status=dao.checkEmail(emailId);
		if(status==true)
			pw.print(status);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String DietEmail=request.getParameter("email");
		String DietPassword=request.getParameter("password");
		String DietName=request.getParameter("name");
		String DietPhone=request.getParameter("phone");
		String DietQualification=request.getParameter("qualification"); 
		String DietGender=request.getParameter("gender");
		String DietExperience=request.getParameter("experience");
		String DietSkills=request.getParameter("skills");
		String DietCity=request.getParameter("city");
		String DietRegistration=request.getParameter("registration");
		System.out.println(DietEmail);
		System.out.println(DietPassword);
		System.out.println(DietName);
		System.out.println(DietPhone);
		System.out.println(DietQualification);
		System.out.println(DietGender);
		System.out.println(DietExperience);
		System.out.println(DietSkills);
		System.out.println(DietCity);
		System.out.println(DietRegistration);
		
		Part p=request.getPart("profile_pic");
		String imageName=p.getSubmittedFileName();
		System.out.println("Uploaded image name is "+imageName);
		
		ServletContext sc=getServletContext();//creating object of ServletContext
		String serverPath=sc.getRealPath("");
		System.out.println("Server Path is "+serverPath);
		String folderName="dietitianPic";
		String fullPath=serverPath+folderName;
		File f=new File(fullPath);
		if(f.exists()==false)
		{
			f.mkdir();//it will create folder of dietitianPic Name
			System.out.println("folder created");
		}
		String DBPath=folderName+File.separator+imageName;
		//uploading image into dietitianPic folder
		String imagePathForServer=fullPath+File.separator+imageName;
		p.write(imagePathForServer);
		System.out.println("Image Uploaded on server");
		DietitianDetails diet=new DietitianDetails(DietEmail,DietPassword,DietName,DietPhone,
				DietQualification,DietGender,DietExperience,DietSkills,DietCity,DietRegistration,
				DBPath);
		DietitianDao dao=new DietitianDao();
		int status=dao.registerDiet(diet);
		if(status>0)
		{
			response.sendRedirect("/DietDesk/dietitian/dietitian_login.jsp");
		}
		
		/*
		 * request.setAttribute("message", "User Registered Successfully😊.");
		 * RequestDispatcher
		 * rd=request.getRequestDispatcher("/dietitian/dietitian_registration.jsp");//
		 * relative path rd.forward(request, response);
		 */
		}
}
