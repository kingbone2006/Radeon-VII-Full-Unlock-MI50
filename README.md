# Radeon VII Full Unlock (MI50 / Radeon Pro VII)

![Windows](https://img.shields.io/badge/OS-Windows%2010%20%2F%2011-0078D6?logo=windows&logoColor=white)
![GPU](https://img.shields.io/badge/GPU-AMD%20MI50%20%2F%20Pro%20VII%20(Vega%2020)-ED1C24?logo=amd&logoColor=white)
![ReBAR](https://img.shields.io/badge/Resizable%20BAR-16GB%20VRAM%20Unlocked-success)
![License](https://img.shields.io/badge/License-MIT-blue.svg)
![GitHub stars](https://img.shields.io/github/stars/kingbone2006/Radeon-VII-Full-Unlock-MI50?style=social)

Bộ công cụ tự động cho **AMD Radeon Instinct MI50** (đã flash vBIOS **Radeon Pro VII** / **Radeon VII**) giúp kích hoạt đầy đủ **AMD Software: Adrenalin Edition** (Menu Gaming, Record & Stream, Overlay, WattMan / OverDrive 8), mở khóa **4 mốc TDP (190W / 250W / 300W / 350W)**, **Resizable BAR / Smart Access Memory (SAM)** và đổi tên hiển thị thành **AMD Radeon VII**.

---

## Tính năng chính

- **Tự động nhận diện GPU trong Registry** (`0000`, `0001`, `0002`, ...): Hoạt động chính xác ngay cả trên hệ thống có bật iGPU.
- **Giao diện tích chọn linh hoạt (`[X]` = Bật / `[ ]` = Tắt):** Cho phép bật/tắt độc lập từng tính năng trước khi áp dụng, hỗ trợ phím tắt `A` (Chọn/Bỏ tất cả), `S` (Bắt đầu) và `B` (Quay lại).
- **Mở khóa đầy đủ giao diện Adrenalin Edition:**
  - Hiện lại tab **Gaming**, **Record & Stream**, **Radeon Overlay** và các tính năng đồ họa (Anti-Lag, Radeon Boost, Image Sharpening, Enhanced Sync...).
- **Đồng bộ tên `AMD Radeon VII`:** Đổi tên card trong cả AMD Software lẫn Windows Device Manager.
- **Kích hoạt Resizable BAR / Smart Access Memory (SAM):**
  - Bổ sung 3 khóa Registry (`KMD_RebarControlMode`, `KMD_RebarControlSupport`, `KMD_EnableRebarForLegacyASIC`) giúp mở khóa **BAR0 = 16384 MB (16 GB VRAM)** trên kiến trúc Vega 20 (đã kiểm chứng nhận `Resizable BAR: Enabled` trên GPU-Z).
- **Mở khóa Performance > Tuning (WattMan / OverDrive 8) & 4 mốc TDP:**
  - Nạp **SoftPowerPlayTable (SPPT)** với 4 mức công suất: **`190W`**, **`250W`** *(Khuyên dùng)*, **`300W`**, **`350W`** để mở khóa thanh trượt *Auto Overclock / Undervolt*, *Manual GPU Clock*, *Voltage*, *VRAM HBM2 Clock*, *Fan Curve* và *Power Limit*.
  - Kèm sẵn file `.mpt` và `MorePowerTool.zip` để tinh chỉnh sâu nếu cần.
- **Khôi phục 1 chạm (`[0]`):** Gỡ bỏ toàn bộ mod TDP, Adrenalin, Resizable BAR và tên card để quay về trạng thái nguyên bản của driver & vBIOS.

---

## Danh sách file trong bộ công cụ

| File | Mô tả |
| :--- | :--- |
| `Kich_Hoat_Radeon_VII.bat` | Script chạy chính (tự động xin quyền Administrator, nhận diện GPU & menu tích chọn). |
| `adrenalin_unlock.reg` | Khóa Registry chuyển driver sang Adrenalin Edition, mở Gaming/WattMan và đổi tên `AMD Radeon VII`. |
| `sppt_190W.reg` | SoftPowerPlayTable mở khóa OverDrive 8 với mức công suất **190W**. |
| `sppt_250W.reg` | SoftPowerPlayTable mở khóa OverDrive 8 với mức công suất **250W** (Chuẩn Radeon VII). |
| `sppt_300W.reg` | SoftPowerPlayTable mở khóa OverDrive 8 với mức công suất **300W**. |
| `sppt_350W.reg` | SoftPowerPlayTable mở khóa OverDrive 8 với mức công suất **350W**. |
| `sppt_*.mpt` | Các file profile gốc tương ứng để mở/tùy chỉnh thêm trong MorePowerTool. |
| `MorePowerTool.zip` | Công cụ MorePowerTool (Igor's LAB) để chỉnh sửa sâu thông số PowerPlay nếu cần. |
| `Huong_Dan_Su_Dung.txt` | Hướng dẫn nhanh offline. |

---

## Yêu cầu trước khi sử dụng

1. Card **MI50** đã được flash vBIOS **Radeon Pro VII** (hoặc dùng trực tiếp cho Radeon Pro VII / Radeon VII).
2. Windows 10 / Windows 11 (64-bit, chuẩn **UEFI / GPT**) đã cài sẵn driver AMD (khuyên dùng **R.ID / Amernime Zone 24.9.1 / 25.3.1** hoặc **AMD Software: PRO Edition** / **Adrenalin 24.9.1**).
3. **Để dùng Resizable BAR (SAM):** Trong BIOS/UEFI của mainboard cần bật:
   - `Above 4G Decoding`: **Enabled**
   - `Resizable BAR Support`: **Enabled** (hoặc *Auto*)
   - `CSM (Compatibility Support Module)`: **Disabled**

---

## Tải về & Cài đặt nhanh (Quick Download & Install)

> [!TIP]
> **Không cần biết dùng Git hay lập trình!** Bạn chỉ cần tải file `.zip` đóng gói sẵn theo 3 bước dưới đây:

1. **Tải về:** Bấm vào trang **[Releases (Phiên bản mới nhất)](https://github.com/kingbone2006/Radeon-VII-Full-Unlock-MI50/releases/latest)** → kéo xuống mục **Assets** → bấm tải file **`Radeon-VII-Full-Unlock-MI50-v1.0.0.zip`**.
   *(Hoặc tải trực tiếp: [Radeon-VII-Full-Unlock-MI50-v1.0.0.zip](https://github.com/kingbone2006/Radeon-VII-Full-Unlock-MI50/releases/download/v1.0.0/Radeon-VII-Full-Unlock-MI50-v1.0.0.zip))*
2. **Giải nén:** Chuột phải vào file `.zip` vừa tải → chọn **Extract All...** (hoặc dùng WinRAR / 7-Zip giải nén ra một thư mục riêng, **không chạy trực tiếp bên trong file nén**).
3. **Chạy công cụ:** Nhấp đúp vào **`Kich_Hoat_Radeon_VII.bat`** → bấm **Yes** nếu Windows hỏi quyền Administrator → làm theo hướng dẫn bên dưới.

*(Dành cho developer muốn dùng Git: `git clone https://github.com/kingbone2006/Radeon-VII-Full-Unlock-MI50.git`)*

---

## Hướng dẫn sử dụng chi tiết

1. Mở **`Kich_Hoat_Radeon_VII.bat`** (bấm **Yes** khi Windows hỏi quyền Administrator).
3. **Bước 1 — Chọn mốc TDP** (hoặc chọn `[5]` để giữ nguyên TDP):
   - **`[1]` 190W:** An toàn, mát mẻ — phù hợp cho tản lồng sóc (blower) server hoặc tản nhỏ.
   - **`[2]` 250W:** Chuẩn Radeon VII *(Khuyên dùng)* — cân bằng tốt giữa hiệu năng và nhiệt độ cho card đã độ tản 2–3 quạt.
   - **`[3]` 300W:** Ép xung cao — yêu cầu tản nhiệt rất tốt và bộ nguồn công suất lớn.
   - **`[4]` 350W:** Mức tối đa — chỉ dành cho tản nhiệt nước custom và nguồn khỏe.
   - **`[5]` Tùy chỉnh tính năng:** Không thay đổi bảng TDP mặc định.
4. **Bước 2 — Tích chọn tính năng cần kích hoạt:**
   - Nhập số **`1`–`4`** để bật/tắt (`[X]` = Bật, `[ ]` = Tắt) từng mục:
     - `[1]` Mở khóa Menu Gaming, WattMan, Adrenalin Edition
     - `[2]` Đồng bộ tên `"AMD Radeon VII"` trong Device Manager
     - `[3]` Kích hoạt Resizable BAR (Smart Access Memory - SAM)
     - `[4]` Nạp bảng PowerPlay mở khóa TDP
   - Nhấn **`A`** để chọn tất cả / bỏ chọn tất cả.
   - Nhấn **`S`** để **Bắt đầu thực hiện**, hoặc **`B`** để **Quay trở lại** Menu chính.
5. Sau khi script báo **`HOAN TAT!`**, nhập **`Y`** rồi nhấn **Enter** để khởi động lại máy (**Restart PC**).
6. Sau khi vào lại Windows:
   - Mở **AMD Software** để kiểm tra tab **Gaming** và **Performance > Tuning (WattMan)**.
   - Mở **GPU-Z > Advanced > PCIe Resizable BAR** để xác nhận `Resizable BAR: Enabled` và `BAR0: 16384 MB`.

---

## Kết quả thực tế (Verified Result)

- **Giao diện công cụ (`Kich_Hoat_Radeon_VII.bat`):** Tự động nhận diện nhánh Registry GPU và cho phép chọn mốc TDP + tích chọn tính năng:
  ![Giao diện Kich_Hoat_Radeon_VII.bat](assets/tool-ui.png)

Sau khi chạy script kích hoạt và khởi động lại máy:

- **Tab Gaming (AMD Software: Adrenalin Edition):** Mở khóa đầy đủ *Radeon Anti-Lag, Radeon Chill, Image Sharpening, Enhanced Sync, FreeSync* và hiển thị `AMD Radeon VII`:
  ![AMD Software Gaming Tab](assets/adrenalin-gaming.png)

- **Tab Performance > Tuning:** Nhận diện `AMD Radeon VII (Primary/Discrete)` và bật **Resizable BAR (SAM)**:
  ![AMD Software Resizable BAR Enabled](assets/adrenalin-rebar.png)

- **GPU-Z:** Xác nhận `Resizable BAR: Enabled` và **`BAR0: 16384 MB`** (mở đủ 16 GB HBM2 VRAM):
  ![GPU-Z Resizable BAR Enabled 16384 MB](assets/gpuz-rebar.png)

- **FurMark Stress Test:** Nhận diện `AMD Radeon VII` và công suất đẩy lên **~248W** (mốc `250W` SPPT):
  ![FurMark 250W TDP Unlocked](assets/furmark-250w.png)

---

## Khôi phục về mặc định ban đầu

1. Chạy lại **`Kich_Hoat_Radeon_VII.bat`**.
2. Chọn **`[0]`** rồi nhấn **Enter** để xóa toàn bộ SoftPowerPlayTable, cờ Adrenalin, Resizable BAR và tên tùy chỉnh.
3. Khởi động lại máy để hoàn tất.

---

## Lưu ý an toàn

- Luôn theo dõi nhiệt độ **GPU Hotspot (Junction)** và **HBM2** khi chơi game hoặc benchmark (như 3DMark Time Spy Stress Test).
- Nên kết hợp **Undervolt** (giảm điện áp GPU trong WattMan) để card chạy mát hơn và giữ xung boost ổn định hơn.
- Nếu gặp hiện tượng nháy/đen màn hình khi lướt web hoặc xem video ở chế độ nhàn rỗi trên Windows 10/11, hãy thử tắt **MPO (Multiplane Overlay)** và tắt *Hardware Acceleration* trong trình duyệt/Discord.

---

## English Overview

One-click Windows batch toolkit for **AMD Radeon Instinct MI50** (flashed with **Radeon Pro VII** / **Radeon VII** vBIOS) to unlock:
- **AMD Software: Adrenalin Edition** UI (Gaming tab, Record & Stream, Overlay, Anti-Lag, Radeon Boost, Image Sharpening)
- **Performance > Tuning (WattMan / OverDrive 8)** with selectable **SoftPowerPlayTable (SPPT)** TDP presets (**190W / 250W / 300W / 350W**)
- **Resizable BAR / Smart Access Memory (SAM)** (`BAR0: 16384 MB` on Vega 20 via `KMD_RebarControlMode`, `KMD_RebarControlSupport`, `KMD_EnableRebarForLegacyASIC`)
- **Device Manager & Driver Rename** to `AMD Radeon VII`
- **Interactive `[X]`/`[ ]` Checklist** (`S` to Start, `B` to Back, `A` to Toggle All) and **1-Click Reset (`[0]`)**

*(Note: For Resizable BAR, enable **Above 4G Decoding** & **Resizable BAR** and disable **CSM** in your motherboard BIOS/UEFI).*

---

Nếu thấy dự án hữu ích, hãy tặng mình **1 Star ⭐** trên GitHub để nhiều anh em dùng MI50 / Radeon Pro VII biết đến hơn nhé!
