<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>用户注册</title>
  <link rel="stylesheet" href="${pageContext.request.contextPath}/static/css/style.css">
  <script type="text/javascript">
    function checkForm() {
      var u = document.getElementById("username").value.trim();
      var p = document.getElementById("password").value.trim();
      if (u === "" || p === "") {
        alert("用户名和密码不能为空");
        return false;
      }
      return true;
    }
  </script>
</head>
<body>
<h2>用户注册</h2>
<form action="${pageContext.request.contextPath}/UserServlet?action=register" method="post" onsubmit="return checkForm()">
  用户名：<input type="text" id="username" name="username" required><br>
  密  码：<input type="password" id="password" name="password" required><br>
  邮  箱：<input type="email" name="email"><br>
  手机号：<input type="text" name="phone"><br>
  收货地址：<input type="text" name="address"><br>
  <input type="submit" value="注册">
</form>
<div style="color:red;">
  ${msg}
</div>
<a href="${pageContext.request.contextPath}/UserServlet?action=toLogin">已有账号？去登录</a>
</body>
</html>
