# 10N20 V1.3 (CDK 프로젝트)

`10N20_radar_adc_printf` 소스에 **10N20 V1.2 바이너리 패치(`D:\Firmware\Sensor\10N20\patch`)의 기능을 C 소스로 이식**한 CDK 프로젝트입니다.

## CDK 에서 열고 빌드
1. CDK → 파일 → 열기 → `10N20_V1.3\cdk\RF_2G4_ADV_peripheral.cdkws`
2. 빌드 (툴체인 XTGccElfNewlib V3.4.0 = `D:\C-Sky\CDKRepo\Toolchain\XTGccElfNewlib\V3.4.0`)
3. 링크 옵션에 `-Os` 가 들어 있습니다 (`.cdkproj` Linker 의 Other Flags). 이 옵션이 없으면 GCC 14 LTO 링크가 `lto1 internal compiler error` 로 죽습니다.

## 파일
| 파일 | 내용 |
|---|---|
| `user_config.h` | ★ `patch/user_config.ini` 의 C 헤더 버전. 값만 고치고 다시 빌드 |
| `feature.c/.h` | 페이드, 부팅/확인 표시, AT10·VERIFY 감지, 순차 점등, 상태 LED (cave.c 대응) |
| `logic.c` | 리모컨 키 처리 (그룹 확장, ±5 %, 0x1F 길게, 0x02/0x06 길게, 순차 점등 명령) |
| `cdk/dev_radar.c` | 60 Hz 노치 계수, 감지 판정 호출(`feat_filt_window`), AT10 레지스터 추가 설정 |
| `cdk/dev_light.c` | 모든 밝기 변경이 `feat_pwm`(페이드) 을 거침 |
| `param.c/.h` | 설정 구조체에 `fx_fade / fx_chase / fx_pos` 추가, 기본값을 V1.2 첫 부팅 값으로 |
| `app_2g4.c` | 감지 패킷에 순차 점등 순번 실음 |

## cave.c → 소스 대응
| V1.2 패치 (cave.c) | V1.3 |
|---|---|
| `cave_pwm` / `fade_task` | `feat_pwm` / `fade_task` (feature.c) |
| `cave_loop` | `feat_task` (main.c 루프) |
| `cave_detect` | `feat_filt_window`, `feat_filt_partial` (dev_radar.c 가 호출) |
| `cave_init_tail` | `feat_init` + `feat_at10_init_tail` |
| `cave_motion_tx` / `cave_motion_on` | `feat_wave_fill` / `feat_chase_delay` |
| `cave_ir_pre/post` | `ir_event_handle` + `key_display` (logic.c) |
| 값 표 (`k_sens` …) | `user_config.h` + `param.h` 매크로 |

## 리모컨 수신과 누름 판정
- 허용 리모컨: NEC 앞 2바이트 = `IR_ADDR_CODE`(0xBA45, `user_config.h`)이고 키가 0x00~0x1F. 그 외는 `ir_receiver.c` 에서 버리고 UART 에 `IR ignore:xxxxxxxx` 를 찍습니다.
- 시각은 IR 타이머(0x42000104) 하나만 씁니다. 수신 엣지가 120 ms 없으면 손 뗌. 누르는 중 0.8 s 넘으면 길게, 그 전에 떼면 짧게. 길게 성공 표시는 누른 지 1.75 s(누르는 중), 그 전에 떼면 뗀 뒤.
- 수정 전에는 반복 프레임 해석 시각으로 누름을 판단해서, 설정 저장(플래시 지우기, 인터럽트 차단) 때 반복 프레임을 놓치면 손을 뗀 것으로 보고 길게 표시를 바로 냈습니다(PC 시뮬레이션으로 재현).

## 그룹 전송 (2.4G)
- 메인 루프의 `rf_2g4_process()` 가 수신을 다시 켜고 3 s 지난 ID 를 지웁니다. 기준 소스(디버그판)에는 주석 처리돼 있었고, V1.2 릴리스 바이너리는 매 루프 호출합니다.
- 리모컨 프레임은 전용 버퍼로 21번 재송신합니다. 중복 판정은 (프레임 종류, ID).
- 설정 동기화: 자기 리모컨 설정 뒤 10 s 마다 60 s 동안 유지시간·점등 밝기(50/100)·대기 밝기·감도·조도를 보냅니다. 다른 램프의 새 명령을 받거나 그룹을 바꾸면 중단합니다.
- 두 램프가 같은 리모컨 신호를 직접 받으면, 돌아오는 같은 명령은 무시합니다.
- 강제 ON/OFF(0x1C/0x1D), 그룹 지정/해제, 원본 ±10 % 는 V1.2 처럼 그 기기에만 적용됩니다.
- 그룹의 모든 기기에 같은 펌웨어를 넣어야 합니다.

## 0x1F 기본 설정
감도 35000 (AT10 28000, 0x0C 와 같음), 대기 밝기 20 %, 유지 15 s. 길게는 감도만 최대(15000). 첫 부팅값도 같습니다.

## 원본 V1.2 와 다른 점 (소스 이식이라서)
- 이 소스(`radar_adc_printf`)는 V1.2 릴리스 소스가 **아닙니다** (디버그 `printf` 포함, 내부 메모는 V1.9). 감도 키 값 등 일부 기본값이 V1.2 와 달라서 `user_config.h` 를 V1.2 패치 값으로 맞췄습니다 (예: 0x0C = 35000, 0x1F 기본 = 45000(이후 35000 으로 변경), 첫 부팅 유지 15 s).
- 설정을 토큰이 아니라 값으로 저장합니다. 이미 설치된 제품은 `user_config.h` 를 바꿔도 키를 다시 눌러야 새 값이 적용됩니다.
- 순차 점등 명령(`0x5C`)·밝기 ±5 % 는 그룹의 모든 기기가 V1.3 펌웨어여야 합니다.
- 부팅 표시는 10 % → 점등 밝기 페이드부터 시작합니다 (`feat_boot_fade_in`, V1.2 패치는 이 구간 없이 바로 점등).
- 강제 ON 중의 0x02 / 0x06 은 지금 밝기(`on_duty`)도 바꿉니다 (기존 소스는 감지 점등 밝기만).
- 실기 시험은 하지 않았습니다. 컴파일/링크만 확인했습니다 (text 약 26.5 KB).
