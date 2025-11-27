<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>后台首页</title>
  <link rel="stylesheet" href="<%=request.getContextPath()%>/static/css/style.css">
</head>
<body>

<jsp:include page="admin_nav.jsp" />

<%
  Double totalSalesObj = (Double) request.getAttribute("totalSales");
  Integer orderCountObj = (Integer) request.getAttribute("orderCount");
  Integer userCountObj = (Integer) request.getAttribute("userCount");

  double totalSales = totalSalesObj == null ? 0 : totalSalesObj;
  int orderCount = orderCountObj == null ? 0 : orderCountObj;
  int userCount = userCountObj == null ? 0 : userCountObj;
%>

<h2>后台管理首页</h2>

<div>
  <p>总销售额：<b>￥<%=totalSales%></b></p>
  <p>订单总数：<b><%=orderCount%></b></p>
  <p>用户总数：<b><%=userCount%></b></p>
</div>

</body>
</html>
