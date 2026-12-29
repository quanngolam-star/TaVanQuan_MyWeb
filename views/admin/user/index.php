<h2>Quản lý người dùng</h2>
<p>Số lượng người dùng: <?= count($users) ?></p>
<?php if (!empty($error)): ?>
    <div class="alert alert-danger">
        <?= htmlspecialchars($error) ?>
    </div>
<?php endif; ?>