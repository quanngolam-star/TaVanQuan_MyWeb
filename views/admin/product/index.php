<h2>Quản lý sản phẩm</h2>
<p>Số lượng sản phẩm: <?= count($products) ?></p>
<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>