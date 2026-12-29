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

    private function map(array $row): Category
    {
        $c = new Category($row["name"]);
        $c->id = (int)$row["id"];
        $c->slug = $row["slug"];
        $c->description = $row["description"];
        $c->image = $row["image"];
        $c->status = (int)$row["status"];
        $c->createdAt = $row["created_at"];
        $c->updatedAt = $row["updated_at"];
        return $c;
    }

    public function getAll(): array
    {
        $stmt = $this->conn->query("SELECT * FROM categories ORDER BY id DESC");
        $list = [];
        while ($row = $stmt->fetch(PDO::FETCH_ASSOC)) {
            $list[] = $this->map($row);
        }
        return $list;
    }

    public function getById(int $id): ?Category
    {
        $stmt = $this->conn->prepare("SELECT * FROM categories WHERE id = :id");
        $stmt->execute(["id" => $id]);
        $row = $stmt->fetch(PDO::FETCH_ASSOC);
        return $row ? $this->map($row) : null;
    }

    public function insert(Category $c): bool
    {
        $sql = "INSERT INTO categories (name, slug, description, status)
                VALUES (:name, :slug, :description, :status)";
        return $this->conn->prepare($sql)->execute([
            "name" => $c->name, "slug" => $c->slug,
            "description" => $c->description, "status" => $c->status
        ]);
    }

    public function update(Category $c): bool
    {
        $sql = "UPDATE categories SET name=:name, slug=:slug,
                description=:description, status=:status WHERE id=:id";
        return $this->conn->prepare($sql)->execute([
            "name" => $c->name, "slug" => $c->slug,
            "description" => $c->description, "status" => $c->status,
            "id" => $c->id
        ]);
    }

    public function delete(int $id): bool
    {
        $stmt = $this->conn->prepare("DELETE FROM categories WHERE id = :id");
        $stmt->execute(["id" => $id]);
        return $stmt->rowCount() > 0;
    }
}