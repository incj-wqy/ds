<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<footer class="site-footer">
    <div class="footer-container">
        <div class="footer-section">
            <h3>关于我们</h3>
            <p>SimpleMall是一个简单易用的在线购物平台，为您提供优质的商品和便捷的购物体验。</p>
        </div>

        <div class="footer-section">
            <h3>客户服务</h3>
            <ul>
                <li><a href="#">帮助中心</a></li>
                <li><a href="#">退换货政策</a></li>
                <li><a href="#">配送说明</a></li>
                <li><a href="#">支付方式</a></li>
            </ul>
        </div>

        <div class="footer-section">
            <h3>联系方式</h3>
            <p><i class="fas fa-phone"></i> 400-123-4567</p>
            <p><i class="fas fa-envelope"></i> service@simplemall.com</p>
            <div class="social-links">
                <a href="#"><i class="fab fa-weixin"></i></a>
                <a href="#"><i class="fab fa-weibo"></i></a>
                <a href="#"><i class="fab fa-qq"></i></a>
            </div>
        </div>
    </div>

    <div class="copyright">
        <p>&copy; 2023 SimpleMall. All rights reserved.</p>
    </div>
</footer>

<script>
$(document).ready(function() {
    // 下拉菜单功能
    $('.dropdown-toggle').click(function(e) {
        e.preventDefault();
        $(this).next('.dropdown-menu').toggleClass('show');
    });

    // 点击页面其他地方关闭下拉菜单
    $(document).click(function(event) {
        if (!$(event.target).closest('.dropdown').length) {
            $('.dropdown-menu').removeClass('show');
        }
    });
});
</script>
</body>
</html>