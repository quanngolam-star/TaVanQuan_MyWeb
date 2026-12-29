<h2>Quản lý thương hiệu</h2>
<p>Số lượng thương hiệu: <?= count($brands) ?></p>
<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>