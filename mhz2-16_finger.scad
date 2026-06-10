// =============================================================
//  SMC MHZ2-16 평행 그리퍼용 핑거 어태치먼트 (3D 프린팅용)
// =============================================================
//  - M3 SHCS(육각 소켓 볼트) 2개로 그리퍼 핑거의 탭 홀에 체결
//  - 어태치먼트는 핑거 '바깥쪽' 면에 장착 (볼트는 바깥에서 삽입)
//  - 발톱이 핑거 윗면을 타고 넘어 안쪽으로 들어오는 외측 장착 클로:
//    파지면은 평행 유지, 등쪽/양옆이 끝으로 갈수록 좁아짐
//  - 좌/우 핑거는 미러 대칭 쌍으로 생성
//  - 등쪽 경사는 45° 이하로 자동 제한되어 print 배치 시 서포트 불필요
//  - render_mode 로 출력 형태 선택:
//      "print"    : 프린트 배치 (장착면이 바닥, 2개 나란히, 서포트 불필요)
//      "assembly" : 닫힘 상태 조립 미리보기 (마주보는 쌍)
//      "single"   : 단품 1개
//
//  ⚠ 그리퍼 인터페이스 치수는 SMC MHZ2-16D 카탈로그 기준 값입니다.
//    제작 전 반드시 실물 도면(SMC Best Pneumatics, MHZ2-16D 외형도)과
//    대조하여 아래 [그리퍼 인터페이스] 섹션 값을 확인하세요.
// =============================================================

/* [출력 모드] */
render_mode = "print"; // ["print", "assembly", "single"]

/* [그리퍼 인터페이스 — MHZ2-16D 도면과 대조할 것] */
// 핑거 플레이트 폭 (그리퍼 X 방향)
finger_width        = 14.0;
// 핑거 플레이트 두께 (파지 방향)
finger_thickness    = 5.0;
// 핑거의 M3 탭 홀 2개 수직 간격
hole_spacing        = 7.5;
// 핑거 윗면(끝단)에서 첫 번째 홀 중심까지 거리
hole_top_offset     = 4.0;
// 닫힘 상태에서 양쪽 핑거 내측면 사이 간격
closed_face_gap     = 4.0;
// 핑거 1개당 개방 스트로크 (전체 6mm / 2)
stroke_per_finger   = 3.0;

/* [체결 — M3 SHCS] */
// M3 볼트 관통 구멍 지름 (여유 포함)
screw_clear_d       = 3.4;
// 볼트 머리 카운터보어 지름 (M3 SHCS 머리 Ø5.5 + 여유)
screw_head_d        = 6.2;
// 볼트 머리 카운터보어 깊이
screw_head_depth    = 3.2;

/* [어태치먼트 형상 — 외측 장착 집게발(클로) 타입] */
// 장착부 플레이트 두께 (핑거 외측면에서 바깥 방향)
plate_thickness     = 6.0;
// 핑거 끝단 위로 연장되는 파지부(발톱) 길이
tip_extension       = 15.0;
// 발톱 끝이 핑거 내측면을 지나 안쪽으로 돌출하는 양
// (closed_face_gap/2 로 하면 닫힘 시 양쪽 파지면이 정확히 맞닿음)
tip_protrusion      = 2.0;
// 발톱 끝 두께 (등쪽이 비스듬히 깎여 끝으로 갈수록 얇아짐)
tip_end_thickness   = 2.0;
// 발톱 끝 폭 (양옆이 좁아져 끝으로 갈수록 뾰족해짐)
tip_end_width       = 6.0;
// 어태치먼트 폭 (finger_width 이상 권장)
attachment_width    = 14.0;

/* [파지면 옵션] */
// 파지면 형태: 평면 / 수직 V홈(원통 파지) / 톱니
grip_style          = "serrated"; // ["flat", "vee", "serrated"]
// V홈: 파지 대상 원통 지름
grip_diameter       = 10.0;
// V홈 각도 (전체 각)
vee_angle           = 90;
// 톱니: 피치 / 깊이
serration_pitch     = 2.0;
serration_depth     = 0.6;

/* [품질] */
$fn = 48;

// =============================================================
//  파생 치수
// =============================================================
// 장착부 높이 = 턱 + 홀 2개 커버 + 아래 여유
plate_height = hole_top_offset + hole_spacing + 3.5;
// 전체 높이 (장착부 + 팁 연장)
total_height = plate_height + tip_extension;

// 좌표계 (단품 기준):
//   X: 핑거 폭 방향 (중심 0)
//   Y: 파지 방향 (+Y 가 파지 대상 방향). y=0 이 핑거 '내측면',
//      핑거는 y∈[-finger_thickness, 0] 을 차지,
//      장착 플레이트는 핑거 '외측면' 바깥(y < -finger_thickness)에 붙음
//   Z: 위쪽 (Z=0 이 핑거 윗면 높이, 장착부는 -Z 로 내려감)

// =============================================================
//  메인
// =============================================================
if (render_mode == "print") {
    // 장착면(플레이트 외측면)을 바닥에 눕혀 2개 배치 — 서포트 불필요:
    //   - 등쪽 경사면: 베드 기준 45° 이상 (claw_tip 에서 자동 보장)
    //   - 폭 테이퍼면: 수직벽 / 파지면(톱니·V홈): 윗면
    //   - 볼트 홀: 수직 (카운터보어가 베드 쪽, 6.2→3.4 환형 브리지만 출력)
    for (i = [0, 1])
        translate([i * (attachment_width + 8),
                   0,
                   finger_thickness + plate_thickness])
            rotate([90, 0, 0])
                finger_attachment();
} else if (render_mode == "assembly") {
    half_gap = closed_face_gap / 2;
    // 마주보는 쌍 (닫힘 상태)
    translate([0, -half_gap, 0]) finger_attachment();
    translate([0,  half_gap, 0]) mirror([0, 1, 0]) finger_attachment();
    // 핑거 더미 (참고용, 반투명)
    %for (s = [-1, 1])
        translate([-finger_width/2,
                   s == -1 ? -half_gap - finger_thickness : half_gap,
                   -plate_height])
            cube([finger_width, finger_thickness, plate_height]);
} else {
    finger_attachment();
}

// =============================================================
//  모듈
// =============================================================

// 어태치먼트 본체 (플레이트 내측면 y=-finger_thickness 가 핑거 외측면에 닿음)
module finger_attachment() {
    difference() {
        attachment_body();
        screw_holes();
        grip_surface_cut();
    }
}

// 본체: 외측 장착 플레이트 + 발톱(클로) 팁
// 발톱 뿌리가 핑거 윗면(z=0)에 얹히므로 별도 위치결정 턱 불필요
module attachment_body() {
    union() {
        // 장착 플레이트 (핑거 외측면에서 바깥(-Y)으로 두께)
        translate([-attachment_width/2,
                   -(finger_thickness + plate_thickness),
                   -plate_height])
            cube([attachment_width, plate_thickness, plate_height + 0.01]);
        // 발톱 팁 (핑거 윗면을 타고 넘어 안쪽으로)
        claw_tip();
    }
}

// 발톱 팁: 플레이트 외측면에서 핑거 위를 넘어 파지면(y=tip_protrusion)까지
// 이어지고, 등쪽(-Y)과 양옆이 끝으로 갈수록 좁아지는 집게발 형상
module claw_tip() {
    y_back  = -(finger_thickness + plate_thickness); // 발톱 등쪽 = 플레이트 외측면
    y_front = tip_protrusion;                        // 파지면
    // 등쪽 경사의 수평 진행량 (파지 방향 두께 감소량)
    claw_depth    = (y_front - tip_end_thickness) - y_back;
    // 등쪽 경사가 45° 이상(베드 기준)이 되도록 뿌리에 수직 구간을 자동 추가
    // → 장착면을 바닥으로 출력 시 서포트 불필요
    slant_start_z = max(0, tip_extension - claw_depth);
    intersection() {
        // 측면 프로파일 (YZ 단면): 수직 구간 후 45° 이하 경사로 깎임
        // (플레이트 영역에서만 z=-1 까지 내려 플레이트와 확실히 융합)
        translate([-attachment_width/2 - 0.01, 0, 0])
            rotate([90, 0, 90])
                linear_extrude(height = attachment_width + 0.02)
                    polygon([
                        [y_back,            -1],
                        [-finger_thickness, -1],
                        [-finger_thickness,  0],
                        [y_front,            0],
                        [y_front,            tip_extension],
                        [y_front - tip_end_thickness, tip_extension],
                        [y_back,             slant_start_z]
                    ]);
        // 평면 프로파일 (XZ 단면): 양옆이 끝으로 갈수록 좁아짐
        translate([0, y_front + 0.01, 0])
            rotate([90, 0, 0])
                linear_extrude(height = y_front - y_back + 0.02)
                    polygon([
                        [-attachment_width/2, -1.01],
                        [ attachment_width/2, -1.01],
                        [ attachment_width/2,  0],
                        [ tip_end_width/2,     tip_extension],
                        [-tip_end_width/2,     tip_extension],
                        [-attachment_width/2,  0]
                    ]);
    }
}

// M3 카운터보어 관통 홀 2개 (바깥쪽에서 삽입 → 핑거 탭 홀 체결)
module screw_holes() {
    for (i = [0, 1])
        translate([0, 0, -(hole_top_offset + i * hole_spacing)])
            rotate([90, 0, 0]) {
                // 관통 (플레이트 전체)
                translate([0, 0, finger_thickness - 1])
                    cylinder(d = screw_clear_d, h = plate_thickness + 2);
                // 카운터보어 (외측면에서 볼트 머리 삽입)
                translate([0, 0, finger_thickness + plate_thickness
                                 - screw_head_depth])
                    cylinder(d = screw_head_d, h = screw_head_depth + 1);
            }
}

// 파지면 가공 (발톱의 +Y면, y=tip_protrusion 평면 = 파지면)
module grip_surface_cut() {
    if (grip_style == "vee") {
        // 수직 V홈: 원통 부품 파지용
        // (깊이는 가장 얇은 발톱 끝 두께를 관통하지 않도록 제한)
        groove_depth = min(grip_diameter / 2 * 0.6,
                           tip_end_thickness * 0.7);
        half_open    = groove_depth * tan(vee_angle / 2);
        // XY 단면 삼각형: 파지면에서 안쪽으로 파임
        translate([0, 0, -0.5])
            linear_extrude(height = tip_extension + 1)
                polygon([
                    [-half_open, tip_protrusion + 0.01],
                    [ half_open, tip_protrusion + 0.01],
                    [ 0,         tip_protrusion - groove_depth]
                ]);
    } else if (grip_style == "serrated") {
        // 수평 톱니 (팁 영역에만)
        n = floor(tip_extension / serration_pitch);
        for (i = [0 : n - 1])
            translate([-attachment_width/2 - 1,
                       tip_protrusion,
                       i * serration_pitch + serration_pitch/2])
                rotate([45, 0, 0])
                    cube([attachment_width + 2,
                          serration_depth * 1.414,
                          serration_depth * 1.414]);
    }
    // "flat" 은 가공 없음
}

