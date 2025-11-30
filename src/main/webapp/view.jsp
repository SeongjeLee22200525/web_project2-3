<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<%@ page import="com.webservice.webproject22.dao.BoardDAO" %>
<%@ page import="com.webservice.webproject22.vo.BoardVO" %>

<%
  request.setCharacterEncoding("UTF-8");

  // URL 에서 id 가져오기
  int id = Integer.parseInt(request.getParameter("id"));

  // VO 객체 생성 및 id 세팅
  BoardVO paramVo = new BoardVO();
  paramVo.setId(id);

  // DAO 호출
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
%>

<!DOCTYPE html>
<html lang="ko">
<head>
  <meta charset="UTF-8">
  <title>게시글 보기</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="container mt-5">

<h2 class="mb-4">📄 게시글 상세</h2>

<!-- 제목 -->
<div class="mb-3">
  <h3><%= vo.getTitle() %></h3>
</div>

<!-- 작성정보 -->
<div class="mb-2 text-muted">
  작성자 : <%= vo.getWriter() %>
  | 카테고리 : <%= vo.getCategory() %>
  | 등록일 : <%= vo.getRegdate() %>
  | 조회수 : <%= vo.getCnt() %>
</div>

<hr>

<!-- 내용 -->
<div class="mb-4" style="white-space: pre-line; font-size: 1.1rem;">
  <%= vo.getContent() %>
</div>

<!-- 파일 영역 -->
<%
  String filename = vo.getFilename();
  if (filename != null && !filename.isEmpty()) {
%>
<h5>📎 첨부파일</h5>

<%-- 이미지 파일이면 화면에 표시 --%>
<%
  String lowercase = filename.toLowerCase();
  boolean isImage = lowercase.endsWith(".jpg") ||
          lowercase.endsWith(".jpeg") ||
          lowercase.endsWith(".png") ||
          lowercase.endsWith(".gif") ||
          lowercase.endsWith(".webp");
%>

<%
  if (isImage) {
%>
<img src="upload/<%= filename %>" style="max-width: 400px; margin-bottom: 20px;">
<%
  }
%>

<%-- 다운로드 링크 제공 --%>
<p>
  <a href="upload/<%= filename %>" download class="btn btn-outline-primary btn-sm">
    파일 다운로드
  </a>
</p>
<%
  }
%>

<hr>

<!-- 버튼 영역 -->
<div class="d-flex gap-2 mt-4">
  <a href="edit.jsp?id=<%= vo.getId() %>" class="btn btn-warning">수정</a>
  <a href="delete_ok.jsp?id=<%= vo.getId() %>" class="btn btn-danger"
     onclick="return confirm('정말 삭제하시겠습니까?');">삭제</a>
  <a href="list.jsp" class="btn btn-secondary">목록</a>
</div>

</body>
</html>
