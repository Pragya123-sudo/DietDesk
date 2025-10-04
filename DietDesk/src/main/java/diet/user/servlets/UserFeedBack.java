package diet.user.servlets;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import diet.beans.Contact;
import diet.beans.FeedBack;
import diet.dao.CommonDao;
import diet.dao.UserDao;

/**
 * Servlet implementation class UserFeedBack
 */
@WebServlet("/UserFeedBack")
public class UserFeedBack extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public UserFeedBack() {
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
		String userEmail=request.getParameter("email");	//fetch the value from name field
		String userName=request.getParameter("name");
		String userRating=request.getParameter("rating");
		String userReview=request.getParameter("review");
		java.util.Date d=new java.util.Date();
		long dt=d.getTime();
		System.out.println("date is "+d);
		java.sql.Date sd=new java.sql.Date(dt);
		System.out.println("sql date is "+sd);
		
		//create object of bean class
		FeedBack fb=new FeedBack(userEmail,userName,userRating,userReview,sd);
		//create object of dao class
		UserDao dao=new UserDao();
		int status=dao.addFeedBack(fb);
		if(status>0)
		{
			request.setAttribute("message", "Thankyou for your feedback.😊");
			RequestDispatcher rd=request.getRequestDispatcher("/user/user_feedback.jsp");
			rd.forward(request, response);
		}
	}

}
