package diet.user.servlets;

import java.io.IOException;
import java.util.ArrayList;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import diet.beans.DietitianDetails;
import diet.dao.DietitianDao;
import diet.dao.UserDao;

/**
 * Servlet implementation class SearchDietitian
 */
@WebServlet("/SearchDietitian")
public class SearchDietitian extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public SearchDietitian() {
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
		String userCity=request.getParameter("city");	
		System.out.println("*****User Details*****");
		System.out.println(userCity);
		UserDao dao=new UserDao();
		ArrayList<DietitianDetails>list=dao.searchDietitian(userCity);
		request.setAttribute("dlist", list);
		
		RequestDispatcher rd=request.getRequestDispatcher("/user/search_dietitian.jsp");
				rd.forward(request, response);

	}

}
