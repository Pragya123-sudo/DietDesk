package diet.dietitian.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import diet.beans.DietitianDetails;
import diet.beans.UserDetails;
import diet.dao.DietitianDao;
import diet.dao.UserDao;

/**
 * Servlet implementation class UserEditProfile
 */
@WebServlet("/DietitianEditProfile")
public class DietitianEditProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DietitianEditProfile() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException 
	{	
		String phoneNumber=request.getParameter("phone");	
		String qualification=request.getParameter("qualification");
		String experience=request.getParameter("experience");	
		String skills=request.getParameter("skills");	
		String cityName=request.getParameter("city");
		HttpSession hs=request.getSession(false);
		String dietEmail=(String)hs.getAttribute("sessionKey");
		DietitianDetails diet=new DietitianDetails();
		diet.setPhone(phoneNumber);
		diet.setQualification(qualification);
		diet.setExperience(experience);
		diet.setSkills(skills);
		diet.setCity(cityName);
		diet.setEmail(dietEmail);
		DietitianDao dao=new DietitianDao();
		int status=dao.editProfile(diet);
		if(status>0)
		{
			response.sendRedirect("/DietDesk/dietitian/dietitian_home.jsp");
		}
	}
}
