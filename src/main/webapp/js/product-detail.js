


/*quantity event start*/
let quantity = 1;

function updateDisplay() {
    document.getElementById('quantity').innerText = quantity;
    document.getElementById('decrease').disabled = quantity <= 1;
}

function changeQuantity(amount) {
    quantity = Math.max(1, quantity + amount);
    updateDisplay();
}

updateDisplay();

/*hien thi va dong cua so thong bao*/
document.addEventListener("DOMContentLoaded", function() {
    /*lay cac phan tu can thiet*/
    var modal = document.getElementById('notification-modal');
    var btn = document.getElementById('add-to-cart-btn');
    var span = document.getElementsByClassName("close")[0];

    /*su kien khi nhan nut them gio hang*/
    btn.onclick = function () {
        modal.style.display = "block"; /*hien thi modal*/
        setTimeout(function (){
            modal.style.display = "none"; /*tu dong dong modal sau 3s*/
        }, 3000);
    }

    /*tat modal khi nhan dau x*/
    span.onclick = function () {
        modal.style.display = "none";
    }

    /*khi nguoi dung nhap bat ki ngoai cua so modal, dong lai*/
    window.onclick = function (event) {
        if (event.target === modal) {
            modal.style.display = "none";
        }
    }
});
/*quantity event end*/

/*popover-img start*/
const thumbnails = document.querySelectorAll('.review-img');
const popover = document.getElementById('img-popover');
const popoverImage = popover.querySelector('.popover-img');
const closeBtn = popover.querySelector('.close-popover');

/*hien popover*/
thumbnails.forEach(thumbnail =>{
    thumbnail.addEventListener('click', () => {
        popoverImage.src = thumbnail.src;
        popover.style.display = 'flex';
    });
});

/*tat popover khi nhan vao dau x*/
closeBtn.addEventListener('click', () => {
    popover.style.display = 'none';
});
popover.addEventListener('click', (e) => {
    if (e.target === popover) {
        popover.style.display = 'none';
    }
});
/*popover-img end*/