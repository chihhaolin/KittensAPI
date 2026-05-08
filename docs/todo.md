# Kittens API — 進度追蹤

作業內容見 [assignment.md](./assignment.md)。

---

## Part 1 — HTML 版

### Model
- [x] 產 `Kitten` model：`name:string`、`age:integer`、`cuteness:integer`、`softness:integer`
- [x] `rails db:migrate`
- [x] 加基本 validation（至少 `name` presence）

### Routes
- [x] `resources :kittens`（7 個 RESTful actions）
- [x] root 設成 `kittens#index`

### Controller + Views
- [x] `KittensController` 七個 actions：`index` / `show` / `new` / `create` / `edit` / `update` / `destroy`
- [x] Strong params：`params.expect(kitten: [:name, :age, :cuteness, :softness])`
- [x] views：`index.html.erb`、`show.html.erb`、`new.html.erb`、`edit.html.erb`
- [x] `_form.html.erb` partial — `new` 與 `edit` 共用

### UI 細節
- [x] index 每隻 kitten 旁邊有 delete 連結
- [x] show、edit 頁面也有 delete 連結
- [x] flash 訊息：新增 / 編輯 / 刪除成功 + 表單錯誤訊息（layout 裡顯示）

### 測試
- [x] 手動跑 `bin/dev`，走過 create / edit / delete 全流程確認 OK（用 curl 模擬瀏覽器 session 驗過 7 個 actions）

---

## Part 2 — JSON API

- [ ] `bundle add httparty`
- [ ] `index` 用 `respond_to` 同時支援 HTML 與 JSON
- [ ] `show` 用 `respond_to` 同時支援 HTML 與 JSON
- [ ] rails console 測試：
  ```ruby
  HTTParty.get("http://localhost:3000/kittens", headers: { 'Accept' => 'application/json' })
  HTTParty.get("http://localhost:3000/kittens/1", headers: { 'Accept' => 'application/json' })
  ```
- [ ] `create` / `update` / `destroy` **不用**做 API（CSRF 會擋，作業明說不需要）

---

## 備註
- 專案目前是完整 Rails 模式（有 views、Hotwire、Propshaft），不是 `--api` 模式 — 同時做 HTML + JSON 剛好合適。
- 資料庫：SQLite（`storage/development.sqlite3`）。
