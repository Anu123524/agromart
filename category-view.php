<?php

session_start();

require_once 'include/config.php';

if (empty($_SESSION['isLogin'])) {
    echo "<script>alert('Kindly login to proceed');location.href='index.php'</script>";
}

require_once 'include/header.php';

// Get user info
$email = $_SESSION['email'];
$sql = "SELECT * FROM user WHERE email = '$email'";
$res = mysqli_query($conn, $sql);

if ($res) { 
    if (mysqli_num_rows($res) > 0) {
        $row = mysqli_fetch_assoc($res);
        $userid = $row['id'];
    }
}

// Get all active categories
$categorySql = "SELECT * FROM category WHERE status = 1";
$categoryResult = mysqli_query($conn, $categorySql);
$categories = [];

if (mysqli_num_rows($categoryResult) > 0) {
    while ($categoryRow = mysqli_fetch_assoc($categoryResult)) {
        $categories[] = $categoryRow;
    }
}
?>

<!-- Single Page Header start -->
<div class="container-fluid page-header py-5">
    <h1 class="text-center text-white display-6">Category Products</h1>
    <ol class="breadcrumb justify-content-center mb-0">
        <li class="breadcrumb-item"><a href="#">Home</a></li>
        <li class="breadcrumb-item"><a href="#">Pages</a></li>
        <li class="breadcrumb-item active text-white">Category Products</li>
    </ol>
</div>
<!-- Single Page Header End -->

<div class="container-fluid fruite py-5">
    <div class="container py-5">
        <div class="tab-class text-center">
            <div class="row g-4">
                <div class="col-lg-4 text-start">
                    <h1>Our Organic Products</h1>
                </div>
                <div class="col-lg-8 text-end">
                    <ul class="nav nav-pills d-inline-flex text-center mb-5">
                        <?php
                        // Display category tabs dynamically
                        foreach ($categories as $index => $category) {
                            $activeClass = ($index == 0) ? 'active' : '';
                            echo '<li class="nav-item">
                                <a class="d-flex m-2 py-2 bg-light rounded-pill ' . $activeClass . '" data-bs-toggle="pill" href="#tab-' . $category['id'] . '">
                                    <span class="text-dark" style="width: 130px;">' . $category['category_name'] . '</span>
                                </a>
                            </li>';
                        }
                        ?>
                    </ul>
                </div>
            </div>
            <div class="tab-content">
                <?php
                // Display products for each category dynamically
                foreach ($categories as $index => $category) {
                    $activeClass = ($index == 0) ? 'active' : '';
                    ?>
                    <div id="tab-<?php echo $category['id']; ?>" class="tab-pane fade show p-0 <?php echo $activeClass; ?>">
                        <div class="row g-4">
                            <div class="col-lg-12">
                                <div class="row g-4">
                                    <?php
                                    $sql = "SELECT * FROM product WHERE categoryid = " . $category['id'] . " AND status = 1";
                                    $res = mysqli_query($conn, $sql);

                                    if (mysqli_num_rows($res) > 0) {
                                        while ($row = mysqli_fetch_array($res)) {
                                            $productid = $row['id'];
                                            ?>
                                            <div class="col-md-6 col-lg-4 col-xl-3">
                                                <div class="rounded position-relative fruite-item">
                                                    <div class="fruite-img">
                                                        <img src="images/<?php echo $row['image']; ?>" class="img-fluid w-100 rounded-top" alt="<?php echo $row['pname']; ?>">
                                                    </div>
                                                    <div class="text-white bg-secondary px-3 py-1 rounded position-absolute" style="top: 10px; left: 10px;"><?php echo $category['category_name']; ?></div>
                                                    <div class="p-4 border border-secondary border-top-0 rounded-bottom">
                                                        <h4><?php echo $row['pname']; ?></h4>
                                                        <p><?php echo $row['description']; ?></p>
                                                        <div class="d-flex justify-content-between flex-lg-wrap">
                                                            <p class="text-dark fs-5 fw-bold mb-0">Rs. <?php echo $row['price']; ?> / kg</p>
                                                            <a href="single-product.php?productid=<?php echo $productid; ?>" class="btn border border-secondary rounded-pill px-3 text-primary"><i class="fa fa-shopping-bag me-2 text-primary"></i> View Product</a>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                            <?php
                                        }
                                    } else {
                                        echo '<div class="col-12 text-center"><p>No products available in this category.</p></div>';
                                    }
                                    ?>
                                </div>
                            </div>
                        </div>
                    </div>
                    <?php
                }
                ?>
            </div>
        </div>      
    </div>
</div>

<?php
require_once 'include/footer.php';
?>