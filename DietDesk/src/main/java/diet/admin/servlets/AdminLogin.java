package diet.admin.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import diet.dao.AdminDao;
import diet.dao.UserDao;

/**
 * Servlet implementation class AdminLogin
 */
@WebServlet("/AdminLogin")
public class AdminLogin extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public AdminLogin() {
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
		String projectPath=request.getContextPath(); 
		String adminId=request.getParameter("email").trim();	//fetch the value from name field
		String adminPassword=request.getParameter("password");
		System.out.println("*****Admin Login Details*****");
		System.out.println("Admin Id is "+adminId);
		System.out.println("Admin Password is "+adminPassword);
		if(adminId.equalsIgnoreCase("admin@gmail.com") && adminPassword.equals("admin123"))
		{
			HttpSession hs=request.getSession();
			System.out.println("session Id is : "+hs.getId());
			hs.setAttribute("sessionKey", adminId);
			hs.setAttribute("role", "admin");
			response.sendRedirect(projectPath+"/admin/admin_home.jsp");
		}
		else {
			request.setAttribute("message","Invalid Credentials");
			RequestDispatcher rd=request.getRequestDispatcher("/admin/admin_login.jsp");
			rd.forward(request, response);
		}
		
	}

}
