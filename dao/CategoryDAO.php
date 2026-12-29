<?php
require_once __DIR__ . "/../config/DatabasePDO.php";
require_once __DIR__ . "/../models/Category.php";
class CategoryDAO
{
private PDO $conn;
public function __construct()
{
$this->conn = DatabasePDO::getConnection();
}
public function getAll(): array
{
$sql = "SELECT * FROM categories ORDER BY id DESC";
$stmt = $this->conn->query($sql);
$categories = [];
while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
$category = new Category($row["name"]);
$category->id = (int)$row["id"];
$category->slug = $row["slug"];
$category->description = $row["description"];
$category->image = $row["image"];
$category->status = (int)$row["status"];
$category->createdAt = $row["created_at"];
$category->updatedAt = $row["updated_at"];
$categories[] = $category;
}
return $categories;
}
}