# Radeon VII Full Unlock (MI50 / Radeon Pro VII)

Bộ công cụ tự động kích hoạt đầy đủ tính năng **AMD Software: Adrenalin Edition** (Menu Gaming, Record & Stream, Overlay, WattMan / OverDrive 8), mở khóa các mốc **TDP (190W / 250W / 300W / 350W)** và đổi tên card thành **AMD Radeon VII** dành cho card **AMD Radeon Instinct MI50** đã flash vBIOS **Radeon Pro VII** (hoặc dùng cho Radeon Pro VII).

---

## Tính năng chính

- **Tự động nhận diện GPU trong Registry** (`0000`, `0001`, `0002`, ...): Hoạt động chính xác ngay cả trên máy có bật card đồ họa tích hợp (iGPU).
- **Mở khóa đầy đủ giao diện Adrenalin Edition:**
  - Hiện lại tab **Gaming**, **Record & Stream**, **Radeon Overlay** và các tùy chọn đồ họa game (Anti-Lag, Radeon Boost, Image Sharpening, Enhanced Sync...).
  - Đổi tên hiển thị GPU thành **AMD Radeon VII**.
- **Mở khóa tab Performance > Tuning (WattMan / OverDrive 8):**
  - Bổ sung **SoftPowerPlayTable (SPPT)** từ bảng thông số Radeon VII để kích hoạt đầy đủ các thanh trượt: *Auto Overclock / Undervolt*, *Manual GPU Clock*, *Voltage*, *VRAM HBM2 Clock*, *Fan Curve* và *Power Limit*.
- **Tùy chọn linh hoạt 4 mốc TDP:** `190W`, `250W`, `300W`, `350W` (kèm file `.mpt` và `MorePowerTool.zip` để tinh chỉnh sâu).
- **Tự động mở khóa MSI Afterburner** *(nếu máy đã cài)*: Tắt `EnableULPS` trong Registry, tự động bật `UnlockVoltageControl`, `UnlockVoltageMonitoring`, `UnofficialOverclockingMode` và `ODNX2UnofficialOverclocking` trong `MSIAfterburner.cfg` để mở khóa các thanh trượt chỉnh Core, VRAM, Voltage, Power Limit và Fan.
- **Hỗ trợ khôi phục 1 chạm (`[0]`):** Gỡ bỏ toàn bộ mod TDP và cờ Registry để quay về trạng thái gốc của driver & vBIOS.

---

## Danh sách file trong bộ công cụ

| File | Mô tả |
| :--- | :--- |
| `Kich_Hoat_Radeon_VII.bat` | Script chạy chính (tiếng Việt, tự động xin quyền Administrator). |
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

1. Card **MI50** đã được flash vBIOS **Radeon Pro VII** (hoặc Radeon VII).
2. Windows 10 / Windows 11 đã cài sẵn driver AMD (khuyên dùng **R.ID / Amernime Zone 24.9.1 / 25.3.1** hoặc **AMD Software: PRO Edition** / **Adrenalin 24.9.1**).

---

## Hướng dẫn sử dụng

1. Tải về và giải nén thư mục `Radeon_VII_Full_Unlock`.
2. Nhấp đúp vào file **`Kich_Hoat_Radeon_VII.bat`** (bấm **Yes** nếu Windows hiện hộp thoại xin quyền Administrator).
3. Chọn mốc TDP phù hợp với hệ thống tản nhiệt và nguồn của bạn:
   - **`[1]` 190W:** An toàn, mát mẻ — phù hợp cho tản lồng sóc (blower) server hoặc tản nhỏ.
   - **`[2]` 250W:** Chuẩn Radeon VII *(Khuyên dùng)* — cân bằng tốt giữa hiệu năng và nhiệt độ cho card đã độ tản 2–3 quạt.
   - **`[3]` 300W:** Ép xung cao — yêu cầu tản nhiệt rất tốt và bộ nguồn công suất lớn.
   - **`[4]` 350W:** Mức tối đa — chỉ dành cho tản nhiệt nước custom và nguồn khỏe.
   - **`[5]` Giữ nguyên TDP:** Chỉ mở khóa Menu Gaming, Adrenalin Edition và đổi tên card, không thay đổi bảng TDP hiện tại.
4. Sau khi script báo **`HOAN TAT!`**, nhập **`Y`** rồi nhấn **Enter** để khởi động lại máy (**Restart PC**).
5. Mở **AMD Software** sau khi vào lại Windows để sử dụng đầy đủ tab **Gaming** và **Performance > Tuning (WattMan)**.

---

## Khôi phục về mặc định ban đầu

Nếu muốn quay về trạng thái nguyên bản của driver và vBIOS:
1. Mở lại **`Kich_Hoat_Radeon_VII.bat`**.
2. Chọn phím **`[0]`** rồi nhấn **Enter**.
3. Khởi động lại máy để hoàn tất.

---

## Lưu ý an toàn

- Luôn theo dõi nhiệt độ **GPU Hotspot (Junction)** và **HBM2** khi chơi game hoặc benchmark (như 3DMark Time Spy Stress Test).
- Nên kết hợp **Undervolt** (giảm điện áp GPU trong WattMan) để card chạy mát hơn và giữ xung boost ổn định hơn.
- Nếu gặp hiện tượng nháy/đen màn hình khi lướt web hoặc xem video ở chế độ nhàn rỗi trên Windows 10/11, hãy thử tắt **MPO (Multiplane Overlay)** và tắt *Hardware Acceleration* trong trình duyệt/Discord.
