package diet.user.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import diet.beans.UserDetails;
import diet.dao.UserDao;

/**
 * Servlet implementation class UserEditProfile
 */
@WebServlet("/UserEditProfile")
public class UserEditProfile extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserEditProfile() {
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
		String cityName=request.getParameter("city");	
		String phoneNumber=request.getParameter("phone");	
		HttpSession hs=request.getSession(false);
		String userEmail=(String)hs.getAttribute("sessionKey");
		UserDetails user=new UserDetails();
		user.setCity(cityName);
		user.setPhone(phoneNumber);
		user.setEmail(userEmail);
		UserDao dao=new UserDao();
		int status=dao.editProfile(user);
		if(status>0)
		{
			response.sendRedirect("/DietDesk/user/user_home.jsp");
		}
	}
}
