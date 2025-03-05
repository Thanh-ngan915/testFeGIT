<form action="cart" method="post">
    <input type="hidden" name="productId" value="${product.id}"/>
    <input type="number" name="quantity" value="1" min="1"/>
    <button type="submit">Thêm vào giỏ hàng</button>
</form>