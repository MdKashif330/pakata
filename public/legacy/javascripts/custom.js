$(document).ready(function () {
    $("#search").focusin(function () {
        console.log("called");
        getLocation();
    });
});

function getLocation() {
    if (navigator.geolocation) {
        console.log("supported");
        navigator.geolocation.getCurrentPosition(showPosition);
    } else {
        alert("Geolocation is not supported by this browser.");
    }
}

function showPosition(position) {
    var latitude = position.coords.latitude;
    var longitude = position.coords.longitude;
    if (latitude && longitude) {
        $("#latitude").val(latitude);
        $("#longitude").val(longitude);
    }
}

$(".qtybutton").on("click", function () {
    let $button = $(this);
    let input = $button.parent().find("input")
    var oldValue = input.val();
    let buttonClass = $button.find('i').attr('class')
    if (buttonClass == "fa fa-plus") {
        var newVal = parseFloat(oldValue) + 1;
    } else {
        // Don't allow decrementing below zero
        if (oldValue > 0) {
            var newVal = parseFloat(oldValue) - 1;
        } else {
            newVal = 0;
        }
    }
    $button.parent().find("input").val(newVal);
});

function add_cart_line_item(e) {
    e.preventDefault()
    var q = $('#product_quantity').val();
    if (!q || q == '') q = 1
    product_id = $('#product_id').val();
    size_id = $('#size_id').val();
    color_id = $('#color_id').val();

    if (parseInt(q) < 2147483647) {
        $.ajax({
            url: '/carts',
            method: "POST",
            data: {
                "product_id": product_id,
                "quantity": q,
                "size_id": size_id,
                "color_id": color_id
            },
            format: 'js',
            success: function (data) {
                $('.close').click();
                $('#product_quantity').val(1);
                $('#myModal').modal('show');
            }
        });
    } else {
        alert("quantity should be less than 2147483647");
        $('#product_quantity').val(1);
    }
}

function changelanguage(selected_language) {
    $.ajax({
        url: 'home/set_session?lang=' + selected_language,
        method: 'GET',
        success: function (data) {

            window.location.reload();
        }
    });
}
function quantitychange(quantity, line_item_id) {
    if (quantity < 2147483646) {
        $.ajax({
            url: 'line_items/changequantity?quantity=' + quantity + '&line_item_id=' + line_item_id,
            method: 'GET',
            success: function (data) {
                // $("#main_cart").html(data);
            }
        });
    }
    else {
        alert("quantity should be less than 2147483646");
    }
}

$(function () {
    $(".btnsubmit_signup").click(function () {
        var password = $("#customer_password").val();
        var confirmPassword = $("#customer_password_confirmation").val();
        if (password != confirmPassword) {
            alert("Passwords do not match.");
            return false;
        }
        return true;
    });
});
