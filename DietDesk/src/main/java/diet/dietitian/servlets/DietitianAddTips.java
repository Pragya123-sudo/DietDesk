package diet.dietitian.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import diet.beans.DietitianTips;
import diet.dao.DietitianDao;

/**
 * Servlet implementation class DietitianAddTips
 */
@WebServlet("/DietitianAddTips")
public class DietitianAddTips extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public DietitianAddTips() {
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
		HttpSession hs=request.getSession(false);
		String email=(String)hs.getAttribute("sessionKey");
		String content=request.getParameter("content");	
		System.out.println("*****Dietitian Content*****");
		System.out.println(content);
		System.out.println(email);
		java.util.Date d=new java.util.Date();
		long dt=d.getTime();
		System.out.println("date is "+d);
		java.sql.Date sd=new java.sql.Date(dt);
		System.out.println("sql date is "+sd);
		DietitianTips tips=new DietitianTips(email, content, sd);
		DietitianDao dao=new DietitianDao();
		
		int status=dao.addTips(tips);
		if(status>0)
		{
			request.setAttribute("message", "Tip has been posted.😊");
			RequestDispatcher rd=request.getRequestDispatcher("/dietitian/add_tips.jsp");
			rd.forward(request, response);
		}
	}

}
