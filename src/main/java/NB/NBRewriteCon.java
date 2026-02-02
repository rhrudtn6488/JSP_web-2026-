package NB;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/NBRewriteCon.do")
public class NBRewriteCon extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		reqPro(request, response);
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		reqPro(request, response);
	}

	protected void reqPro(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		request.setCharacterEncoding("utf-8");

		request.setAttribute("ref", request.getParameter("ref"));
		request.setAttribute("re_step", request.getParameter("re_step"));
		request.setAttribute("re_level", request.getParameter("re_level"));

		RequestDispatcher dis = request.getRequestDispatcher("NBRewrite.jsp");
		dis.forward(request, response);

	}

}
