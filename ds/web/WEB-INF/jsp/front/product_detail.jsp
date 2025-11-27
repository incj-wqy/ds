<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.mall.model.Product" %>
<jsp:include page="header.jsp">
    <jsp:param name="title" value="商品详情" />
</jsp:include>

<div class="container">
    <% Product p = (Product) request.getAttribute("product"); %>

    <div class="card">
        <div style="display:flex; gap: 40px; flex-wrap: wrap;">
            <div style="flex: 0 0 400px;">
                <img id="mainImg"
                     src="<%= (p.getImage()==null || p.getImage().trim().isEmpty() ? "https://via.placeholder.com/400" : p.getImage()) %>"
                     style="width:100%; height:400px; object-fit:cover; border-radius:4px; border:1px solid #eee;">

                <div style="margin-top:10px; display:flex; gap:10px; overflow-x:auto;">
                    <%
                        String imgs = p.getImages();
                        if(imgs!=null && !imgs.isEmpty()){
                            for(String img : imgs.split(",")) {
                    %>
                    <img src="<%=img%>" style="width:60px; height:60px; object-fit:cover; cursor:pointer; border:1px solid #ddd;"
                         onclick="document.getElementById('mainImg').src=this.src">
                    <% }} %>
                </div>
            </div>

            <div style="flex:1;">
                <h2 style="border:none; padding:0; font-size:28px;"><%=p.getName()%></h2>
                <div style="color:var(--danger-color); font-size:32px; font-weight:bold; margin: 15px 0;">
                    ￥<%=p.getPrice()%>
                </div>

                <div style="background:#f9f9f9; padding:15px; border-radius:4px; margin-bottom:20px;">
                    <p>库存状态：<%= p.getStock() > 0 ? "<span style='color:green'><i class='fas fa-check-circle'></i> 有货</span>" : "<span style='color:red'>缺货</span>" %></p>
                    <p style="margin-top:5px;">商品编号：<%=p.getId()%></p>
                </div>

                <form action="${pageContext.request.contextPath}/CartServlet?action=add" method="post">
                    <input type="hidden" name="productId" value="<%=p.getId()%>">

                    <div style="margin-bottom:20px;">
                        <label>购买数量：</label>
                        <input type="number" name="quantity" value="1" min="1" max="<%=p.getStock()%>" style="width:100px; display:inline-block; margin:0;">
                    </div>

                    <button type="submit" class="btn" style="padding: 15px 40px; font-size:18px;">
                        <i class="fas fa-cart-plus"></i> 加入购物车
                    </button>
                </form>

                <hr style="margin: 30px 0; border:0; border-top:1px solid #eee;">

                <h3>商品详情</h3>
                <div style="color:#666; line-height:1.8;">
                    <%= (p.getDescription()==null ? "暂无描述" : p.getDescription()) %>
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="footer.jsp" %>
