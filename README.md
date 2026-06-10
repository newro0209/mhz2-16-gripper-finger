# MHZ2-16 그리퍼 핑거 어태치먼트 (OpenSCAD)

SMC **MHZ2-16D** 평행 에어 그리퍼의 핑거에 M3 볼트 2개로 체결하는 3D 프린팅용 핑거 어태치먼트 파라메트릭 모델입니다.

## 파일

- `mhz2-16_finger.scad` — 메인 모델 (완전 파라메트릭, Customizer 지원)

## 사용법

OpenSCAD에서 열고 상단 파라미터를 조정합니다.

| 파라미터 | 기본값 | 설명 |
|---|---|---|
| `render_mode` | `"print"` | `print`(프린트 배치 2개) / `assembly`(닫힘 조립 미리보기) / `single` |
| `grip_style` | `"vee"` | `flat`(평면) / `vee`(수직 V홈, 원통 파지) / `serrated`(톱니) |
| `grip_diameter` | 10.0 | V홈 파지 대상 원통 지름 |
| `tip_extension` | 15.0 | 핑거 끝단 위로 연장되는 파지부 길이 |
| `use_locating_lip` | `true` | 핑거 윗면에 걸리는 위치결정 턱 |

STL 내보내기 (CLI):

```
openscad -o finger_print.stl -D render_mode="\"print\"" mhz2-16_finger.scad
```

## ⚠ 제작 전 확인 사항

`[그리퍼 인터페이스]` 섹션의 치수는 SMC MHZ2-16D 카탈로그 기준 추정값입니다.
**반드시 SMC 공식 외형도(Best Pneumatics, MHZ2 시리즈)와 대조**하거나 실물을 실측한 뒤 아래 값을 수정하세요:

- `finger_width` (14.0) — 핑거 플레이트 폭
- `finger_thickness` (5.0) — 핑거 플레이트 두께
- `hole_spacing` (8.0) — M3 탭 홀 2개 수직 간격
- `hole_top_offset` (4.0) — 핑거 끝단 → 첫 홀 중심 거리
- `closed_face_gap` (4.0) — 닫힘 상태 핑거 내측면 간격 (조립 미리보기용)

## 체결

- 볼트: **M3 SHCS × 2** (어태치먼트 파지면 쪽에서 삽입 → 핑거 탭 관통홀에 체결)
- 볼트 길이 = 카운터보어 깊이(3.2) 제외 플레이트 잔여 두께(≈2.8) + 핑거 나사 체결 깊이(4~5mm) → **M3×8 권장**

## 프린팅 권장

- 장착면이 베드에 닿는 배치(`render_mode="print"`)로 출력
- 레이어 0.2mm, 외벽 3줄 이상, 인필 50%+, PETG/ABS/PA 권장 (반복 파지 하중)
