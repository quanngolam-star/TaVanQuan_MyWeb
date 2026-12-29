<h2>Quản lý danh mục</h2>
<p>Số lượng danh mục: <?= count($categories) ?></p>
<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>
<div class="mb-3">
    <a href="index.php?page=category&action=create" class="btn btn-primary">
        + Thêm danh mục
    </a>
</div>

<div class="table-responsive">
    <table class="table table-bordered table-hover align-middle bg-white">
        <thead class="table-dark">
            <tr>
                <th>ID</th>
                <th>Hình ảnh</th>
                <th>Tên danh mục</th>
                <th>Slug</th>
                <th>Mô tả</th>
                <th>Trạng thái</th>
                <th>Ngày tạo</th>
                <th class="text-center">Thao tác</th>
            </tr>
        </thead>
        <tbody>
            <?php if (!empty($categories)): ?>
                <?php foreach ($categories as $category): ?>
                    <tr>
                        <td><?= htmlspecialchars((string)$category->id) ?></td>
                        <td>
                            <?php if (!empty($category->image)): ?>
                                <img src="<?= htmlspecialchars($category->image) ?>" 
                                     alt="<?= htmlspecialchars($category->name) ?>" 
                                     class="img-thumbnail" 
                                     style="width: 60px; height: 60px; object-fit: cover;">
                            <?php else: ?>
                                <span class="text-muted small">Không có ảnh</span>
                            <?php endif; ?>
                        </td>
                        <td class="fw-semibold"><?= htmlspecialchars($category->name) ?></td>
                        <td><code><?= htmlspecialchars($category->slug ?? '') ?></code></td>
                        <td><?= htmlspecialchars($category->description ?? '') ?></td>
                        <td class="text-center">
                            <?php if ($category->status === 1): ?>
                                <span class="badge bg-success">Hiển thị</span>
                            <?php else: ?>
                                <span class="badge bg-secondary">Ẩn</span>
                            <?php endif; ?>
                        </td>
                        <td><?= htmlspecialchars($category->createdAt ?? '') ?></td>
                        <td class="text-center text-nowrap">
                            <a href="index.php?page=category&action=edit&id=<?= $category->id ?>" 
                               class="btn btn-warning btn-sm">Sửa</a>
                            <a href="index.php?page=category&action=delete&id=<?= $category->id ?>" 
                               class="btn btn-danger btn-sm"
                               onclick="return confirm('Bạn có chắc chắn muốn xóa danh mục này không?');">Xóa</a>
                        </td>
                    </tr>
                <?php endforeach; ?>
            <?php else: ?>
                <tr>
                    <td colspan="8" class="text-center text-muted py-4">
                        Chưa có danh mục nào trong hệ thống.
                    </td>
                </tr>
            <?php endif; ?>
        </tbody>
    </table>
</div>