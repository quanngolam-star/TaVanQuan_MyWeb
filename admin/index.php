<?php
require_once __DIR__ . "/../config/app.php";
require_once PROJECT_ROOT . "/../TaVanQuan_MyWeb/controllers/admin/DashboardController.php";
require_once PROJECT_ROOT . "/../TaVanQuan_MyWeb/controllers/admin/CategoryController.php";
require_once PROJECT_ROOT . "/../TaVanQuan_MyWeb/controllers/admin/BrandController.php";
require_once PROJECT_ROOT . "/../TaVanQuan_MyWeb/controllers/admin/ProductController.php";
require_once PROJECT_ROOT . "/../TaVanQuan_MyWeb/controllers/admin/UserController.php";
// Nhúng Controller
$page = $_GET["page"] ?? "dashboard";
$action = $_GET["action"] ?? "index";
switch ($page) {
    case "dashboard":
        $controller = new DashboardController();
        $controller->index();
        break;
    case "category":
        $controller = new CategoryController();
        $controller->index();
        break;
    case "brand":
        $controller = new BrandController();
        $controller->index();
        break;
    case "product":
        $controller = new ProductController();
        $controller->index();
        break;
    case "user":
        $controller = new UserController();
        $controller->index();
        break;
    default:
        // Trả về mã trạng thái HTTP 404 (Not Found)
        http_response_code(404);
        echo "Trang không tồn tại.";
        break;
}
