<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.webservice.webproject22.dao.BoardDAO" %>
<%@ page import="com.webservice.webproject22.vo.BoardVO" %>

<%
  request.setCharacterEncoding("UTF-8");

  // id 파라미터 받기
  int id = Integer.parseInt(request.getParameter("id"));

  // 1) 먼저 게시글 내용을 조회해서 filename 확인
  BoardVO paramVo = new BoardVO();
  paramVo.setId(id);

  BoardDAO dao = new BoardDAO();
  BoardVO vo = dao.selectBoard(paramVo);

  if (vo == null) {
%>
<script>
  alert("게시글을 찾을 수 없습니다.");
  location.href="list.jsp";
</script>
<%
    return;
  }

  // 2) upload 폴더에서 실제 파일 삭제
  String filename = vo.getFilename();

  if (filename != null && !filename.isEmpty()) {
    String realPath = request.getServletContext().getRealPath("/upload/" + filename);
    java.io.File file = new java.io.File(realPath);

    if (file.exists()) {
      file.delete();   // ★ 실제 파일 삭제
    }
  }

  // 3) DB 게시글 삭제
  int result = dao.deleteBoard(vo);

  if (result > 0) {
%>
<script>
  alert("삭제되었습니다.");
  location.href="list.jsp";
</script>
<%
} else {
%>
<script>
  alert("삭제에 실패했습니다.");
  history.back();
</script>
<%
  }
%>
