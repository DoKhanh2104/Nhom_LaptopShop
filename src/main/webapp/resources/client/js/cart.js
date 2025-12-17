document.addEventListener('DOMContentLoaded', function () {
    if (typeof toast === 'undefined') {
        window.toast = new Toast();
    }
    
    const forms = document.querySelectorAll('.add-to-cart-form');
    
    forms.forEach(form => {
        form.addEventListener('submit', function(e) {
            e.preventDefault();
            
            const formData = new FormData(this);
            const productName = this.closest('.card-body').querySelector('.card-title').textContent;
            const action = this.action;
            
            fetch(action, {
                method: 'POST',
                body: formData,
                redirect: 'manual'
            })
            .then(response => {
                console.log('Response status:', response.status);
                if (response.ok || response.status === 0) {
                    toast.success('Thành công', `${productName} đã được thêm vào giỏ hàng`);
                    const cartBadge = document.getElementById('cartBadge');
                    if (cartBadge) {
                        cartBadge.textContent = parseInt(cartBadge.textContent) + 1;
                    }
                } else {
                    toast.error('Lỗi', 'Không thể thêm sản phẩm vào giỏ hàng');
                }
            })
            .catch(error => {
                console.error('Error:', error);
                toast.error('Lỗi', 'Có lỗi xảy ra');
            });
        });
    });
});
