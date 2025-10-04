package diet.admin.servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import diet.dao.AdminDao;


@WebServlet("/DeleteFeedBack")
public class DeleteFeedBack extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    
    public DeleteFeedBack() {
       
    }
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
	}

	
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String[] array=request.getParameterValues("chk");
		
		
		AdminDao dao=new AdminDao();
	    int status=dao.deleteFeedBack(array);
	    if(status>0)
	    	response.sendRedirect("/DietDesk/admin/all_feedbacks.jsp");
	}

}