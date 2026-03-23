<%@ page contentType="text/html; charset=UTF-8" language="java" session="true"%>
<%@ page import="model.User"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null) {
        // chưa login thì không hiển thị
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8"/>
  <title>Chat với Admin</title>
  <link 
    rel="stylesheet" 
    href="https://stackpath.bootstrapcdn.com/bootstrap/4.5.2/css/bootstrap.min.css"/>
  <script src="https://code.jquery.com/jquery-3.5.1.min.js"></script>
  <style>
    #chatWidget { position:fixed; bottom:20px; right:20px; width:300px;
      background:#fff; box-shadow:0 0 8px rgba(0,0,0,0.2);
      border-radius:8px; overflow:hidden; z-index:1000; font-family:Arial;}
    #chatHeader { background:#007bff; color:#fff; padding:10px;
      cursor:pointer; user-select:none; }
    #chatBody { display:none; max-height:300px; overflow-y:auto;
      padding:10px; background:#f8f9fa; }
    #chatInput { display:none; border-top:1px solid #ddd;
      padding:8px; background:#fff; }

    .chat-msg { margin-bottom:8px; clear:both; }
    .bubble { padding:6px 10px; max-width:75%; border-radius:12px;
      position:relative; display:inline-block; }
    .bubble .ts { display:block; font-size:.7em; color:#666;
      margin-top:4px; text-align:right; }

    /* User = xanh, phải */
    .chat-msg.user .bubble {
      background:#dcf8c6; float:right;
      border-radius:12px 12px 0 12px;
    }
    /* Admin = trắng, trái */
    .chat-msg.admin .bubble {
      background:#fff; float:left;
      border:1px solid #ddd;
      border-radius:12px 12px 12px 0;
      /* THAY THẾ TOÀN BỘ PHẦN CSS CŨ BẰNG ĐOẠN NÀY */
#chatBody {
    display: none;
    max-height: 300px;
    overflow-y: auto;
    padding: 10px;
    background: #f5f5f5;
    display: flex;
    flex-direction: column;
}

.chat-msg {
    margin-bottom: 10px;
    max-width: 80%;
    align-self: flex-start; /* Mặc định là trái (admin) */
}

.chat-msg.user {
    align-self: flex-end; /* User sẽ sang phải */
}

.bubble {
    padding: 8px 12px;
    border-radius: 15px;
    position: relative;
    word-wrap: break-word;
}

/* Bubble user (xanh, phải) */
.chat-msg.user .bubble {
    background: #dcf8c6;
    border-radius: 15px 15px 0 15px;
    margin-left: 20%;
}

/* Bubble admin (trắng, trái) */
.chat-msg.admin .bubble {
    background: #fff;
    border: 1px solid #ddd;
    border-radius: 15px 15px 15px 0;
    margin-right: 20%;
}

.bubble .ts {
    display: block;
    font-size: 0.7em;
    color: #666;
    margin-top: 4px;
    text-align: right;
}
    }
  </style>
</head>
<body>
  <div id="chatWidget">
    <div id="chatHeader">💬 Chat với Admin</div>
    <div id="chatBody"></div>
    <div id="chatInput">
      <div class="input-group">
        <input id="chatText" class="form-control" type="text"
               placeholder="Gõ tin nhắn và Enter..."/>
        <div class="input-group-append">
<button id="sendBtn" class="btn btn-primary">Gửi</button>
        </div>
      </div>
    </div>
  </div>

  <script>
  $(function(){
    const $h = $('#chatHeader'),
          $b = $('#chatBody'),
          $i = $('#chatInput'),
          $t = $('#chatText');

    function loadChat() {
      $b.load('${pageContext.request.contextPath}/simpleChat', function(){
        $b.scrollTop($b.prop('scrollHeight'));
      });
    }

    $h.click(function(){
      $b.toggle();
      $i.toggle();
      if ($b.is(':visible')) loadChat();
    });

    function sendMsg() {
      const m = $t.val().trim();
      if (!m) return;
      $.post('${pageContext.request.contextPath}/simpleChat',
             { message: m },
             function(){
               $t.val('');
               loadChat();
             });
    }

    $t.on('keypress', e => { if (e.which === 13) sendMsg(); });
    $('#sendBtn').click(sendMsg);

    setInterval(function(){
      if ($b.is(':visible')) loadChat();
    }, 3000);
  });
  </script>
</body>
</html>