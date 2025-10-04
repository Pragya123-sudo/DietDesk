package diet.dietitian.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import diet.dao.DietitianDao;
import diet.dao.UserDao;

/**
 * Servlet implementation class DietitianLogin
 */
@WebServlet("/DietitianLogin")
public class DietitianLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DietitianLogin() {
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
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String dietId=request.getParameter("email");	//fetch the value from name field
		String dietPassword=request.getParameter("password");
		System.out.println("*****Dietitian Login Details*****");
		System.out.println("Dietitian Id is "+dietId);
		System.out.println("Dietition Password is "+dietPassword);
		
		DietitianDao dao=new DietitianDao();
		boolean loginStatus=dao.dietLogin(dietId,dietPassword);
		if(loginStatus==true)
		{
			HttpSession hs=request.getSession();//it will create a session
			hs.setAttribute("sessionKey", dietId);
			hs.setAttribute("role", "dietitian");
			response.sendRedirect("/DietDesk/dietitian/dietitian_home.jsp");
		}
		else
		{
			request.setAttribute("message","Invalid Credentails");
			RequestDispatcher rd=request.getRequestDispatcher("dietitian/dietitian_login.jsp");
			rd.forward(request, response);
		}
	}

}
