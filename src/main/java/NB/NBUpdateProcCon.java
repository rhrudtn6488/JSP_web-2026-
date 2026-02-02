package NB;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/NBUpdateProcCon.do")
public class NBUpdateProcCon extends HttpServlet {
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

		
		  System.out.println("NBUpdateProcCon 실행됨"); // 👈 추가
		  
		request.setCharacterEncoding("utf-8");
		int num = Integer.parseInt(request.getParameter("num"));
		String subject = request.getParameter("subject");
		String content = request.getParameter("content");

		NBDAO bdao = new NBDAO();
		bdao.UpdateNB(num, subject, content); // update voard set subject=?, content=? where num=?

		request.setAttribute("msg", "0");
		RequestDispatcher dis = request.getRequestDispatcher("NBListCon.do");
		dis.forward(request, response);

	}

}
