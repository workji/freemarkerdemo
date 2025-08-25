<!DOCTYPE html>
<html lang="ja" data-bs-theme="dark">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sci-Fi Dashboard UI (Bootstrap 5)</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <!-- Bootstrap Icons -->
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css">

    <!-- Google Fonts (Inter) -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* 基本のフォントとカスタムスタイル */
        body {
            font-family: 'Inter', sans-serif;
            background-color: #0d1117; /* GitHubダークモード風の背景色 */
        }
        .sidebar {
            background-color: rgba(20, 25, 38, 0.5);
            backdrop-filter: blur(10px);
            border-right: 1px solid rgba(255, 255, 255, 0.1);
        }
        .main-content-bg {
            background-image:
                    linear-gradient(rgba(255, 255, 255, 0.05) 1px, transparent 1px),
                    linear-gradient(90deg, rgba(255, 255, 255, 0.05) 1px, transparent 1px);
            background-size: 2rem 2rem;
        }
        .nav-link {
            color: var(--bs-light-text-emphasis);
        }
        .nav-link:hover, .nav-link.active {
            background-color: rgba(59, 130, 246, 0.1);
            color: var(--bs-light);
        }
        .nav-link .bi {
            margin-right: 0.75rem;
        }
        .form-control, .card {
            background-color: rgba(31, 41, 55, 0.5);
            border-color: rgba(255, 255, 255, 0.2);
        }
        .table {
            --bs-table-bg: transparent;
            --bs-table-hover-bg: rgba(255, 255, 255, 0.07);
        }
        .pagination {
            --bs-pagination-bg: transparent;
            --bs-pagination-border-color: rgba(255, 255, 255, 0.2);
            --bs-pagination-hover-bg: rgba(59, 130, 246, 0.1);
            --bs-pagination-hover-color: var(--bs-light);
            --bs-pagination-active-bg: #3b82f6;
            --bs-pagination-active-border-color: #3b82f6;
            --bs-pagination-disabled-bg: rgba(255, 255, 255, 0.05);
        }
    </style>
</head>
<body>

<div class="d-flex vh-100">
    <!-- ===== サイドバー ===== -->
    <aside class="d-flex flex-column flex-shrink-0 p-3 sidebar" style="width: 280px;">
        <#include "left.ftl">
    </aside>

    <!-- ===== メインコンテンツ ===== -->
    <div class="flex-grow-1 d-flex flex-column overflow-hidden">
        <!-- トップエリア -->
        <header class="p-3 border-bottom" style="background-color: rgba(13, 17, 23, 0.8); backdrop-filter: blur(10px);">
            <div class="d-flex flex-wrap align-items-center justify-content-between">
                <h2 class="fs-4 mb-0 text-white">ダッシュボード</h2>
            </div>
        </header>

        <!-- メインエリア -->
        <main class="flex-grow-1 overflow-auto main-content-bg">
            <#include "${rightTemplate}" />
        </main>
    </div>
</div>

<!-- Bootstrap JS Bundle -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        const selectAllCheckbox = document.getElementById('select-all-checkbox');
        const rowCheckboxes = document.querySelectorAll('.row-checkbox');
        const deleteSelectedBtn = document.getElementById('delete-selected-btn');

        // ヘッダーのチェックボックスで全選択/全解除
        selectAllCheckbox.addEventListener('change', function() {
            rowCheckboxes.forEach(checkbox => {
                checkbox.checked = this.checked;
            });
        });

        // 個別のチェックボックスの状態に応じてヘッダーのチェックボックスの状態を変更
        rowCheckboxes.forEach(checkbox => {
            checkbox.addEventListener('change', () => {
                const allChecked = Array.from(rowCheckboxes).every(cb => cb.checked);
                const someChecked = Array.from(rowCheckboxes).some(cb => cb.checked);
                selectAllCheckbox.checked = allChecked;
                // 中間状態（一部のみチェック）
                selectAllCheckbox.indeterminate = !allChecked && someChecked;
            });
        });

        // 選択した項目を削除ボタンの処理
        deleteSelectedBtn.addEventListener('click', function() {
            const selectedIds = [];
            rowCheckboxes.forEach(checkbox => {
                if (checkbox.checked) {
                    selectedIds.push(checkbox.value);
                }
            });

            if (selectedIds.length === 0) {
                // ここでBootstrapのToastやModalを使って通知するのが望ましい
                console.warn('削除する項目を選択してください。');
                return;
            }

            // ここでBootstrapのModalを使って確認ダイアログを表示するのが望ましい
            // window.confirmの代わりにカスタムモーダルを使用してください
            // console.log(`以下のIDの項目を削除します: \{selectedIds.join(', ')}`);
            // 実際の削除処理をここに追加します
        });
    });
</script>
</body>
</html>
