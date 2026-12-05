---
paths:
  - "lib/**/*.dart"
  - "test/**/*.dart"
---

# Rule code Flutter: BLoC Clean Architecture

Áp dụng cho code mới và phần code đang sửa. Không tự ý refactor code cũ ngoài phạm vi công việc.

## 1. Một class, một việc

- Mô tả được class bằng một câu không có chữ "và". Không được thì tách.
- Mỗi file một class public, tên file là snake_case của tên class. Ngoại lệ: `sealed class` cùng các lớp con, và `State` của `StatefulWidget`.
- Không đặt tên chung chung: `Helper`, `Manager`, `Utils`, `CommonWidget`.
- Dấu hiệu phải tách (ngưỡng để xem lại, không phải luật cứng): file trên 200 dòng, `build` trên 50 dòng, widget lồng quá 4 cấp, constructor trên 6 tham số.

## 2. Widget

- **Không viết hàm trả về widget** (`Widget _buildHeader()`). Tách thành class widget riêng.
- Tách khi một khối có tên gọi riêng, được lặp lại, rebuild độc lập, hoặc có state riêng. Không bọc một `Padding` / `SizedBox` đơn lẻ thành class mới.
- Ưu tiên `StatelessWidget` và constructor `const`. `StatefulWidget` chỉ cho state thuần UI (animation, controller, focus, đóng mở), và phải `dispose` đủ.
- Widget nhận đúng dữ liệu nó cần (`String title`, `int streak`), không nhận cả `State` hay cả entity lớn nếu chỉ dùng một hai trường.
- Widget con báo sự kiện lên qua callback (`VoidCallback`, `ValueChanged<T>`). Không tự điều hướng, không tự gọi repository.
- Danh sách dài dùng `ListView.builder` / sliver.
- `build` không có side effect: không gọi API, không tạo controller, không tính toán nặng.

### Vị trí

| Loại | Thư mục | Được đọc Cubit |
|---|---|---|
| Page: ghép bố cục màn hình | `features/<f>/presentation/pages/` | Có |
| Section: một vùng của màn | `features/<f>/presentation/widgets/` | Có |
| Widget hiển thị | `features/<f>/presentation/widgets/` | Không |
| Dùng chung từ 2 feature | `design_system/widgets/` | Không |

Widget trong `design_system` không import gì từ `features`.

### Style

- Màu, khoảng cách, bo góc, chữ lấy từ `ThemeExtension`. Không hardcode `Color(0x...)` hay `TextStyle` rời.
- Icon dùng `AppIcon`.

## 3. Phụ thuộc giữa các layer

```
presentation → domain ← data
```

| Layer | Được import | Cấm |
|---|---|---|
| `domain` | Dart, `dartz`, `freezed_annotation`, `injectable`, `core/error` | Flutter, Dio, `data`, `presentation` |
| `data` | `domain`, `core`, Dio, SDK ngoài | `presentation` |
| `presentation` | `domain`, `design_system`, `core` | `data`, Dio |

## 4. Domain

- **Entity**: `freezed`, bất biến, không có `fromJson`.
- **Repository**: interface trừu tượng, trả `Future<Either<ApiFailure, T>>`.
- **UseCase**: một hành động nghiệp vụ, một hàm `call()`, `@lazySingleton`. Tên là động từ: `LoadHomeUseCase`, `CompleteSessionUseCase`. Cubit chỉ gọi UseCase, không gọi thẳng repository.

## 5. Data

- **DataSource**: chỉ gọi API / storage và parse. Path đặt trong `ApiEndpoints`.
- **Model**: JSON và `toEntity()`. Model không đi ra khỏi `data`.
- **RepositoryImpl**: bọc lời gọi bằng `guardApiCall`, không chứa logic UI. `@LazySingleton(as: X)`.

## 6. Cubit và State

- Dự án dùng **Cubit**, không dùng Bloc kiểu event.
- Một Cubit quản một luồng của một màn. Có hai nhóm state không liên quan thì tách hai Cubit.
- State là `freezed`, bất biến, nằm ở file riêng `<name>_state.dart`.
- Cubit không import `material.dart`, không giữ `BuildContext`, không điều hướng, không hiện dialog / snackbar.
- Sau mỗi `await`, kiểm tra `isClosed` trước khi `emit`.
- Timer, StreamSubscription phải huỷ trong `close()`.
- Logic phức tạp trong Cubit (đếm lượt, lưu transcript, quản kết nối) tách thành class riêng, test được độc lập.
- Cubit đăng ký `@injectable` (mỗi màn một instance mới).

## 7. Nối Cubit với UI

- `BlocSelector` / `context.select` để rebuild đúng phần cần. `BlocBuilder` đặt càng sâu càng tốt, có `buildWhen` khi chỉ phụ thuộc vài trường.
- `BlocListener` cho việc một lần: snackbar, dialog, điều hướng.
- `context.read` trong callback; `context.watch` chỉ trong `build`.
- `BlocProvider` và callback điều hướng khai báo ở `app_router.dart`.

## 8. DI và test

- Phụ thuộc đi qua constructor. `locator<T>()` chỉ dùng ở router và lúc khởi động app.
- Sửa annotation / model thì chạy lại `build_runner`.
- Test parser của model, UseCase, Cubit bằng fake viết tay; widget test cho tương tác chính.

## 9. Checklist trước khi xong

- [ ] Mỗi class đúng một việc, không còn hàm `_buildX`
- [ ] Không import ngược layer
- [ ] Cubit không dính UI, UI không dính data
- [ ] `const` ở những chỗ có thể
- [ ] `analyze`, `test`, `format` chạy sạch bằng Flutter 3.32.0
