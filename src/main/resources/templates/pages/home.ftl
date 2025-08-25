<#import "/common/base.ftl" as l>

<@l.layout title="ホーム">
<div class="p-4">
    <!-- 検索フォーム -->
    <div class="card p-4 mb-4">
        <h3 class="fs-5 mb-3 border-start border-primary border-4 ps-2">検索条件</h3>
        <form>
            <div class="row g-3">
                <div class="col-md-6">
                    <label for="input1" class="form-label">入力フィールド 1</label>
                    <input type="text" class="form-control" id="input1" placeholder="キーワードを入力...">
                </div>
                <div class="col-md-6">
                    <label for="input2" class="form-label">入力フィールド 2</label>
                    <input type="text" class="form-control" id="input2" placeholder="詳細条件を入力...">
                </div>
            </div>
            <div class="d-flex justify-content-end mt-4">
                <button type="reset" class="btn btn-secondary me-2">リセット</button>
                <button type="submit" class="btn btn-primary">検索</button>
            </div>
        </form>
    </div>

    <!-- 検索結果テーブル -->
    <div class="card p-4">
        <div class="d-flex justify-content-between align-items-center mb-3">
            <h3 class="fs-5 mb-0 border-start border-primary border-4 ps-2">検索結果</h3>
            <div>
                <button type="button" class="btn btn-sm btn-outline-danger" id="delete-selected-btn">
                    <i class="bi bi-trash-fill me-1"></i> 選択した項目を削除
                </button>
                <button type="button" class="btn btn-sm btn-primary" id="add-new-btn">
                    <i class="bi bi-plus-lg me-1"></i> 新規追加
                </button>
            </div>
        </div>
        <div class="table-responsive">
            <table class="table table-hover align-middle">
                <thead>
                <tr>
                    <th scope="col" class="text-center" style="width: 5%;"><input class="form-check-input" type="checkbox" id="select-all-checkbox"></th>
                    <th scope="col">No</th>
                    <th scope="col">Column1</th>
                    <th scope="col">Column2</th>
                    <th scope="col">Column3</th>
                    <th scope="col">Column4</th>
                    <th scope="col" class="text-center">操作</th>
                </tr>
                </thead>
                <tbody>
                <tr>
                    <td class="text-center"><input class="form-check-input row-checkbox" type="checkbox" value="1"></td>
                    <th scope="row">1</th>
                    <td>a</td>
                    <td>a</td>
                    <td>a</td>
                    <td>a</td>
                    <td class="text-center">
                        <button type="button" class="btn btn-sm btn-outline-success">編集</button>
                    </td>
                </tr>
                <tr>
                    <td class="text-center"><input class="form-check-input row-checkbox" type="checkbox" value="2"></td>
                    <th scope="row">2</th>
                    <td>b</td>
                    <td>b</td>
                    <td>b</td>
                    <td>b</td>
                    <td class="text-center">
                        <button type="button" class="btn btn-sm btn-outline-success">編集</button>
                    </td>
                </tr>
                <tr>
                    <td class="text-center"><input class="form-check-input row-checkbox" type="checkbox" value="3"></td>
                    <th scope="row">3</th>
                    <td>c</td>
                    <td>c</td>
                    <td>c</td>
                    <td>c</td>
                    <td class="text-center">
                        <button type="button" class="btn btn-sm btn-outline-success">編集</button>
                    </td>
                </tr>
                </tbody>
            </table>
        </div>
        <!-- ===== ページネーション ===== -->
        <nav aria-label="Page navigation" class="d-flex justify-content-center mt-3">
            <ul class="pagination">
                <li class="page-item disabled">
                    <a class="page-link" href="#" tabindex="-1" aria-disabled="true">前へ</a>
                </li>
                <li class="page-item active" aria-current="page"><a class="page-link" href="#">1</a></li>
                <li class="page-item"><a class="page-link" href="#">2</a></li>
                <li class="page-item"><a class="page-link" href="#">3</a></li>
                <li class="page-item">
                    <a class="page-link" href="#">次へ</a>
                </li>
            </ul>
        </nav>
    </div>
</div>
</@l.layout>