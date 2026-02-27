<?php

session_start();

require_once 'include/config.php';

if (empty($_SESSION['isLogin'])) {

    echo "<script>alert('Kindly login to proceed');location.href='index.php'</script>";
}

require_once 'include/header.php';

?>

<?php

$email = $_SESSION['email'];
$sql = "SELECT * FROM user WHERE email = '$email'";
$res = mysqli_query($conn, $sql);

if ($res) { 
    if (mysqli_num_rows($res) > 0) {
        $row = mysqli_fetch_assoc($res);
        $userid = $row['id'];
    }
}

if (isset($_GET['productid'])) {

    $productid = $_GET['productid'];
}
if (isset($_GET['amount'])) {

    $amount = $_GET['amount'];
}

if (isset($_POST['add_submit'])) {

    $status = 1;
    $paymentno = 'PAY' . rand(100000, 999999);
    $date = date('Y-m-d H:i:s');

    $insertQuery = "INSERT INTO payment (userid, productid, payment_number, status, date, price) VALUES ('$userid', '$productid', '$paymentno', '$status', '$date', '$amount')";

    if (mysqli_query($conn, $insertQuery)) {

        echo "<script>alert('Product booked successfully');location.href='single-product.php?productid=$productid'</script>";
    } else {
        echo "<script>alert('Unable to process your request!');location.href='single-product.php?productid=$productid'</script>";
    }
}
?>

<!-- Single Page Header start -->
<div class="container-fluid page-header py-5">
    <h1 class="text-center text-white display-6">Payment</h1>
    <ol class="breadcrumb justify-content-center mb-0">
        <li class="breadcrumb-item"><a href="#">Home</a></li>
        <li class="breadcrumb-item"><a href="#">Pages</a></li>
        <li class="breadcrumb-item active text-white">Payment</li>
    </ol>
</div>
        <!-- Single Page Header End -->


     
<!-- Single Product Start -->
<div class="container-fluid py-5 mt-5">
    <div class="container py-5">
        <div class="row g-4 mb-5">
            <div class="col-lg-8">
                <div class="card">
                    <div class="card-body">
                        <h4 class="card-title mb-4">Payment Details</h4>
                        <form id="paymentForm" action="" method="POST">
                            <div class="mb-3">
                                <label for="card_number" class="form-label">Card Number</label>
                                <input type="text" class="form-control" id="card_number" required name="card_number" placeholder="Enter Card Number" maxlength="16">
                            </div>
                            <div class="row">
                                <div class="col">
                                    <div class="mb-3">
                                        <label for="expiration_date" class="form-label">Expiration Date</label>
                                        <input type="text" class="form-control" id="expiration_date" required name="expiration_date" placeholder="MM/YY">
                                    </div>
                                </div>
                                <div class="col">
                                    <div class="mb-3">
                                        <label for="cvv" class="form-label">CVV</label>
                                        <input type="text" class="form-control" id="cvv" required name="cvv" placeholder="Enter CVV" maxlength="3">
                                    </div>
                                </div>
                            </div>
                            <div class="mb-3">
                                <label for="cardholder_name" class="form-label">Cardholder Name</label>
                                <input type="text" class="form-control" id="cardholder_name" required name="cardholder_name" placeholder="Enter Name on Card">
                            </div>
                            <button type="submit" name="add_submit" class="btn btn-primary btn-lg px-4">
                                <i class="fa fa-credit-card me-2"></i> Pay Now
                            </button>
                        </form>
                    </div>
                </div>
            </div>
            <div class="col-lg-4">
                <div class="card">
                    <div class="card-header bg-primary text-white">
                        <h5 class="card-title mb-0">Order Summary</h5>
                    </div>
                    <div class="card-body">
                        <?php
                        // Get product details
                        if(isset($productid)) {
                            $productSql = "SELECT * FROM product WHERE id = $productid";
                            $productRes = mysqli_query($conn, $productSql);
                            if($productRes && mysqli_num_rows($productRes) > 0) {
                                $productData = mysqli_fetch_assoc($productRes);
                                ?>
                                <div class="d-flex align-items-center mb-3">
                                    <img src="images/<?php echo $productData['image']; ?>" alt="<?php echo $productData['pname']; ?>" class="img-fluid rounded me-3" style="width: 60px; height: 60px; object-fit: cover;">
                                    <div>
                                        <h6 class="mb-0"><?php echo $productData['pname']; ?></h6>
                                        <small class="text-muted">Unit Price: Rs. <?php echo $productData['price']; ?></small>
                                    </div>
                                </div>
                                <?php
                            }
                        }
                        ?>
                        <hr>
                        <div class="d-flex justify-content-between mb-2">
                            <span>Subtotal:</span>
                            <span>Rs. <?php echo $amount; ?></span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span>Tax:</span>
                            <span></span>
                        </div>
                        <div class="d-flex justify-content-between mb-2">
                            <span>Shipping:</span>
                            <span></span>
                        </div>
                        <hr>
                        <div class="d-flex justify-content-between fw-bold">
                            <span>Total Amount:</span>
                            <span class="text-primary">Rs. <?php echo $amount; ?></span>
                        </div>
                        <div class="mt-4">
                            <div class="alert alert-info d-flex align-items-center" role="alert">
                                <i class="fa fa-info-circle me-2"></i>
                                <small>Your payment information is encrypted and secure.</small>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>


<?php
require_once 'include/footer.php';
?>
