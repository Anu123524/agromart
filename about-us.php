<?php

session_start();

require_once 'include/config.php';

if (empty($_SESSION['isLogin'])) {

    echo "<script>alert('Kindly login to proceed');location.href='index.php'</script>";
}

require_once 'include/header.php';

?>
 <!-- Single Page Header start -->
 <div class="container-fluid page-header py-5">
    <h1 class="text-center text-white display-6">About Us</h1>
    <ol class="breadcrumb justify-content-center mb-0">
        <li class="breadcrumb-item"><a href="#">Home</a></li>
        <li class="breadcrumb-item"><a href="#">Pages</a></li>
        <li class="breadcrumb-item active text-white">About Us</li>
    </ol>
</div>
<!-- Single Page Header End -->

<div class="container py-5">
    <div class="row">
        <div class="col-lg-8 mx-auto">
            <h2 class="text-dark mb-4">Welcome to Our Company</h2>
            <p class="lead">
            AgroMart is an online platform that connects farmers, buyers, and agricultural suppliers.
            The website provides a marketplace where users can buy and sell fresh produce, seeds, fertilizers, equipment, and other farm-related products.
            With features like product listings, secure login, user-friendly navigation, and interactive cards for item details,
            AgroMart aims to simplify and modernize agricultural trade, making it more accessible and efficient for everyone in the farming community.
            </p>
            <p class="lead">
            <p>
            Our team is passionate about providing top-quality seeds, farming equipment, organic fertilizers, and 
            innovative agricultural solutions. At AgroMart, we believe in empowering farmers with the right tools and 
            knowledge to cultivate success. From expert advice to premium products, we are here to help you grow your future.
            </p>
            <p class="lead">
                If you have any questions or would like to learn more about us, feel free to contact us.
            </p>
        </div>
    </div>
</div>
<?php
require_once 'include/footer.php';
?>
