<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.webservice.webproject22.common.FileUpload" %>
<%@ page import="com.webservice.webproject22.vo.BoardVO" %>
<%@ page import="com.webservice.webproject22.dao.BoardDAO" %>
<%@ page import="com.oreilly.servlet.MultipartRequest" %>

<%
  request.setCharacterEncoding("UTF-8");

  // 1) MultipartRequest 생성
  FileUpload uploader = new FileUpload();
  MultipartRequest multi = uploader.upload(request);

  // 2) multipartRequest로 데이터 받기
  int id = Integer.parseInt(multi.getParameter("id"));
  String oldFilename = multi.getParameter("oldFilename");

  String title = multi.getParameter("title");
  String writer = multi.getParameter("writer");
  String category = multi.getParameter("category");
  String content = multi.getParameter("content");

  // 새 파일 업로드
  String newFilename = multi.getFilesystemName("filename");

  // 3) 파일 처리
  String finalFilename;

  if (newFilename != null) {     // 새 파일 업로드됨
    // 기존파일 삭제
    String realPath = request.getServletContext().getRealPath("/upload/" + oldFilename);
    java.io.File file = new java.io.File(realPath);
    if (file.exists()) file.delete();

    finalFilename = newFilename;
  } else {
    finalFilename = oldFilename;  // 기존 파일 유지
  }

  // 4) DB 저장
  BoardVO vo = new BoardVO();
  vo.setId(id);
  vo.setTitle(title);
  vo.setWriter(writer);
  vo.setCategory(category);
  vo.setContent(content);
  vo.setFilename(finalFilename);

  BoardDAO dao = new BoardDAO();
  int result = dao.updateBoard(vo);

  if (result > 0) {
    response.sendRedirect("view.jsp?id=" + id);
  } else {
%>
<script>
  alert("수정 실패");
  history.back();
</script>
<%
  }
%>
