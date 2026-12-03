# 10N20 V1.7.0 : 첫 정식판 (2026-11-30)

**상태 : 실기 통과 (2026-11-30, 램프 2 대 + 태블릿, 사용자 확인) — 부팅 줄·키 유지, 앱 1.0.0 에서 V1.7.0·인증·그룹·설정 유지, 설정·그룹 지정·설치 도우미·감지·리모컨 V1.6 과 같음.** 짝이 되는 앱 : 1.0.0 (`ble_app/apk/10N20_app_v1.0.0_release.apk`, 패키지 `kr.co.wrr.n20`).

## 파일
| 파일 | 내용 |
|---|---|
| `10N20_V17_0x10000000.bin` | V1.7.0 (35,020 B) |

## V1.6 에서 바뀐 것
- 버전 : 부팅 줄 `10N20 V1.7.0 ...`, 상태 광고의 펌웨어 버전 `0x0170` (앱에 **V1.7.0** 으로 보임)
- Company ID 를 `user_config.h` 의 `BLE_COMPANY_ID` 한 곳에서 정함 (수신·송신 두 곳이 같이 씀). 값은 **`0xFFFF` 그대로** (SIG 가입 안 함, `ble_app/RELEASE_CHECKLIST.md`)
- 그 밖의 동작은 V1.6 과 같음 : 감도 표도 **원래 V1.6 값** (4000 3500 3000 2500 2000 1600). 감도 조정 기록은 `../10N20_V1.6/SENS_TUNING_GUIDE.md`
- 저장 형식(설정 0x1003C000, 앱 키 0x1003D000) 그대로 → **V1.6 램프에 올려도 등록한 키·설정·그룹이 유지**됨
- V1.6 램프와 같은 그룹에 섞여도 됨 (무선 형식 같음)

## 빌드
- CDK 에서 `cdk/RF_2G4_ADV_peripheral.cdkws` 를 열고 빌드 (출력 이름 `10N20_V17`)
- 또는 명령줄 (`cdk` 폴더에서) :
  ```
  PATH = D:\C-Sky\CDKRepo\Toolchain\XTGccElfNewlib\V3.4.0\R\bin ; D:\C-Sky\CDK\CSKY\MinGW\bin ; D:\C-Sky\CDK\CSKY\MinGW\msys\1.0\bin
  make -r -f RF_2G4_ADV_peripheral.mk
  riscv64-unknown-elf-objcopy -O binary Obj/10N20_V17.elf ../10N20_V17_0x10000000.bin
  ```
  마지막의 `RF_2G4_ADV_peripheral.modify.bat` 오류는 시각 출력용이라 무시해도 됨
- V1.6 과 비교 : 부팅 문구가 2 글자 길어 뒤쪽 주소가 밀려 바이트가 많이 다름 (크기 +4 B). 코드 변경은 위 두 가지뿐

## 실기 확인할 것
1. 올린 뒤 UART 부팅 줄 `10N20 V1.7.0`, `BLE key:1 site:...` (키 유지)
2. 앱 1.0.0 램프 목록에 `V1.7.0`, 인증됨, 그룹·설정 그대로
3. 감지·리모컨·그룹 점등이 V1.6 과 같음 (원래 감도 표)
4. V1.6 램프와 같은 그룹에서 서로 점등 전달
