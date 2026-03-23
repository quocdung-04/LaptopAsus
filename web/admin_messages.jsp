<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="model.ChatItem,model.ContactMessage,model.User" %>
<%@ taglib prefix="c"   uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib prefix="fmt" uri="http://java.sun.com/jsp/jstl/fmt" %>
<%@ taglib prefix="fn"  uri="http://java.sun.com/jsp/jstl/functions" %>

<%
    User me = (User) session.getAttribute("user");
    if (me==null || !"ADMIN".equalsIgnoreCase(me.getRole())) {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
        return;
    }
%>

<c:set var="convos"    value="${requestScope.conversations}"/>
<c:set var="items"     value="${requestScope.chatItems}"/>
<c:set var="messages"  value="${requestScope.messages}"/>
<c:set var="selEmail"  value="${requestScope.selectedEmail}"/>

<!DOCTYPE html>
<html lang="vi">
<head>
  <meta charset="UTF-8"/>
  <title>Quản lý Chat</title>
  <link 
    href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" 
    rel="stylesheet"/>
  <style>
    html,body{height:100%;margin:0;}
    .inbox{display:flex;height:100vh;overflow:hidden;}
    .contacts{
      width:30%;border-right:1px solid #ddd;overflow-y:auto;background:#fff;
    }
    .contacts .item{
      padding:12px;cursor:pointer;border-bottom:1px solid #eee;
    }
    .contacts .item.active{background:#f1f1f1;}
    .contacts .snippet{
      font-size:.9rem;color:#555;
      white-space:nowrap;overflow:hidden;text-overflow:ellipsis;
    }
    .chat{
      flex:1;display:flex;flex-direction:column;background:#e5ddd5;
    }
    .chat-header{
      padding:12px;background:#fff;border-bottom:1px solid #ccc;
    }
    .chat-body{
      flex:1;overflow-y:auto;padding:15px;
    }
    .message{display:flex;margin:8px 0;}
    .message.USER {justify-content:flex-start;}
    .message.ADMIN{justify-content:flex-end;}
    .bubble{
      max-width:70%;padding:10px;border-radius:18px;word-wrap:break-word;
    }
    .bubble.USER{
      background:#fff;border:1px solid #ddd;border-top-left-radius:0;
    }
    .bubble.ADMIN{
      background:#0084ff;color:#fff;border-top-right-radius:0;
    }
    .bubble .ts{
      display:block;font-size:.75rem;color:rgba(0,0,0,.45);
      margin-top:4px;text-align:right;
    }
    .chat-footer{
      padding:10px;border-top:1px solid #ccc;background:#fff;
    }
    .chat-footer .form-control{border-radius:20px;}
    .chat-footer .btn{margin-left:8px;border-radius:20px;}
  </style>
</head>
<body>
  <div class="p-2 bg-light">
    <a href="<c:url value='/admin.jsp'/>" class="btn btn-outline-secondary">
       Dashboard
    </a>
  </div>

  <div class="inbox">
    <!-- LEFT: danh sách conversations -->
    <div class="contacts">
      <c:forEach var="c" items="${convos}">
        <c:url var="u" value="/admin/messages">
          <c:param name="email" value="${c.email}"/>
        </c:url>
        <div class="item ${c.email==selEmail?'active':''}"
             onclick="location.href='${u}'">
          <strong>${c.name}</strong><br/>
          <small class="snippet">${c.message}</small><br/>
          <small class="text-muted">
            <fmt:formatDate value="${c.createdAt}" pattern="MM/dd HH:mm"/>
          </small>
        </div>
      </c:forEach>
    </div>

    <!-- RIGHT: chat window -->
    <div class="chat">
      <div class="chat-header">
        <strong>
          <c:forEach var="c" items="${convos}">
            <c:if test="${c.email==selEmail}">${c.name}</c:if>
          </c:forEach>
        </strong>
      </div>

      <div class="chat-body" id="chatBody">
        <c:forEach var="it" items="${items}">
          <div class="message ${it.sender}">
            <div class="bubble ${it.sender}">
              ${it.text}
              <span class="ts">
                <fmt:formatDate value="${it.time}" pattern="HH:mm"/>
              </span>
            </div>
          </div>
        </c:forEach>
        <c:if test="${empty items}">
          <div class="text-center text-muted mt-5">
            Chưa có tin nhắn.
          </div>
        </c:if>
      </div>

<div class="chat-footer p-2">
  <form action="<c:url value='/admin/reply'/>" method="post">
    <input type="hidden" name="email" value="${selectedEmail}"/>
    <div class="input-group">
      <input
        name="reply"
        type="text"
        class="form-control"
        placeholder="Nhập phản hồi…"
        required
      />
      <button class="btn btn-primary" type="submit">
        Gửi
      </button>
    </div>
  </form>
</div>

    </div>
  </div>
</body>
</html>
