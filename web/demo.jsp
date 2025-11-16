<!doctype html>
<html lang="vi">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Thêm s?n ph?m</title>

  <!-- Bootstrap CSS -->
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

  <style>
    .image-preview {
      border: 1px dashed #dee2e6;
      padding: 10px;
      border-radius: 8px;
      text-align: center;
      background: #f8f9fa;
      min-height: 120px;
    }
  </style>
</head>
<body class="bg-light">

  <div class="container py-4">
    <div class="card shadow-sm">
      <div class="card-body">
        <h1 class="h4 mb-3">Thêm s?n ph?m</h1>
        <p class="text-muted">Nh?p thông tin chi ti?t s?n ph?m. Các tr??ng có d?u * là b?t bu?c.</p>

        <form class="row g-3 needs-validation" method="post" action="/products/add" enctype="multipart/form-data" novalidate>
          <!-- NAME -->
          <div class="col-md-6">
            <label for="name" class="form-label">Tên s?n ph?m *</label>
            <input type="text" class="form-control" id="name" name="name" required placeholder="VD: Tai nghe Bluetooth XYZ">
            <div class="invalid-feedback">Tên s?n ph?m là b?t bu?c.</div>
          </div>

          <!-- PRICE -->
          <div class="col-md-6">
            <label for="price" class="form-label">Giá (VND) *</label>
            <input type="number" step="0.01" min="0.01" class="form-control" id="price" name="price" required placeholder="VD: 199000">
            <div class="invalid-feedback">Vui lòng nh?p giá h?p l?.</div>
          </div>

          <!-- QUANTITY -->
          <div class="col-md-6">
            <label for="quantity" class="form-label">S? l??ng</label>
            <input type="number" step="1" min="0" class="form-control" id="quantity" name="quantity" value="0">
          </div>

          <!-- CATEGORY -->
          <div class="col-md-6">
            <label for="category" class="form-label">Th? lo?i / Category</label>
            <input type="text" class="form-control" id="category" name="category" list="categoryList" placeholder="VD: ?i?n t?, Ph? ki?n">
            <datalist id="categoryList">
              <option value="?i?n t?">
              <option value="Ph? ki?n">
              <option value="Qu?n áo">
              <option value="Gia d?ng">
              <option value="Th? thao">
            </datalist>
          </div>

          <!-- BRAND -->
          <div class="col-md-6">
            <label for="brand" class="form-label">Th??ng hi?u / Brand</label>
            <input type="text" class="form-control" id="brand" name="brand" placeholder="VD: Sony, Samsung...">
          </div>

          <!-- ORIGIN -->
          <div class="col-md-6">
            <label for="origin" class="form-label">Xu?t x? / Origin</label>
            <input type="text" class="form-control" id="origin" name="origin" placeholder="VD: Vi?t Nam, Nh?t B?n...">
          </div>

          <!-- IMAGE -->
          <div class="col-md-6">
            <label for="image" class="form-label">?nh s?n ph?m</label>
            <input type="file" class="form-control" id="image" name="image" accept="image/*">
            <div class="form-text">Ch?p nh?n file ?nh (jpg, png...).</div>
          </div>

          <!-- DESCRIPTION -->
          <div class="col-12">
            <label for="description" class="form-label">Mô t?</label>
            <textarea class="form-control" id="description" name="description" rows="4" placeholder="Mô t? ng?n g?n, tính n?ng, thông s?..."></textarea>
          </div>

          <!-- IMAGE PREVIEW (t?nh) -->
          <div class="col-12 col-md-6">
            <div class="image-preview">
              <p class="mb-0 text-muted">Xem tr??c ?nh (hi?n th? sau khi t?i lên)</p>
            </div>
          </div>

          <!-- SUMMARY (t?nh) -->
          <div class="col-12 col-md-6">
            <div class="border rounded p-3 bg-light">
              <p class="mb-2 fw-semibold">Tóm t?t</p>
              <div class="text-muted small">
                <div><strong>Tên:</strong> ?</div>
                <div><strong>Giá:</strong> ?</div>
                <div><strong>S? l??ng:</strong> ?</div>
              </div>
            </div>
          </div>

          <!-- ACTIONS -->
          <div class="col-12 d-flex justify-content-between align-items-center mt-3">
            <div>
              <button type="submit" class="btn btn-primary">L?u s?n ph?m</button>
              <button type="reset" class="btn btn-outline-secondary">Làm l?i</button>
            </div>
            <div class="text-muted small">(*) Tr??ng b?t bu?c</div>
          </div>
        </form>
      </div>
    </div>
  </div>

  <!-- Bootstrap JS (ch? ?? h? tr? form, không có JS riêng c?a mình) -->
  <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
