package diet.user.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import diet.dao.UserDao;

/**
 * Servlet implementation class UserLogin
 */
@WebServlet("/UserLogin")
public class UserLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserLogin() {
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
		String userId=request.getParameter("email");	//fetch the value from name field
		String userPassword=request.getParameter("password");
		System.out.println("*****User Login Details*****");
		System.out.println("User Id is "+userId);
		System.out.println("User Password is "+userPassword);
		
		//No need of bean class object as there is less data
		UserDao dao=new UserDao();
		boolean loginStatus=dao.userLogin(userId,userPassword);
		if(loginStatus==true)
		{
			HttpSession hs=request.getSession();//it will create a session
			hs.setAttribute("sessionKey", userId);
			hs.setAttribute("role", "user");
			response.sendRedirect("/DietDesk/user/user_home.jsp");
		}
		else
		{
			request.setAttribute("message","Invalid Credentails");
			RequestDispatcher rd=request.getRequestDispatcher("user/user_login.jsp");
			rd.forward(request, response);
		}
	
	}

}
