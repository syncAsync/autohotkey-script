; ---------------------------------
; AutoHotkey v2 용 스크립트
; ---------------------------------

; 스크립트가 v2 인터프리터로 실행되도록 명시 (권장)
; #Requires AutoHotkey v2.0

; 스크립트 중복 실행 방지
#SingleInstance Force

; v1의 SendMode Input 과 동일. v2에서는 문자열로 표기.
;SendMode "Input"

; 경고 활성화 (디버깅에 유용)
#Warn


; ---------------------------------
; 키 재매핑 (Remapping)
; ---------------------------------

; '$' 기호는 이 핫키가 사용자의 '물리적' 키 입력에만 반응하도록 합니다.
; (스크립트가 보낸 가상 키 입력에 다시 반응하여 무한 루프가 도는 것을 방지)
; 키 재매핑 구문(A::B)과 $ 접두사는 v1과 v2에서 동일하게 작동합니다.

; --- 6-Key Block 재매핑 ---
$Insert::NumLock
$Home::NumpadDiv
$PgUp::NumpadMult
$Delete::Numpad7
$End::Numpad8
$PgDn::Numpad9

; --- Numpad 상단 재매핑 ---
$NumLock::Numpad4
$NumpadDiv::Numpad5
$NumpadMult::Numpad6

; --- Numpad 숫자 (789) 재매핑 ---
$Numpad7::Numpad1
$Numpad8::Numpad2
$Numpad9::Numpad3

; --- Numpad 숫자 (456) 재매핑 ---
$Numpad4::Insert
$Numpad5::Numpad0
$Numpad6::NumpadDot

; --- Numpad 숫자 (123) 재매핑 ---
$Numpad1::Delete

$Numpad2::Home
$NumpadDown::Send '{Blind}{Home}'

$Numpad3::PgUp
$NumpadPgDn::Send '{Blind}{PgUp}'

; --- Numpad 하단 (0, .) 재매핑 ---
$Numpad0::End
$NumpadIns::Send '{Blind}{End}'

$NumpadDot::PgDn
$NumpadDel::Send '{Blind}{PgDn}'

;$NumpadIns::+End
;$*Numpad0::Send '{Blind}{End}'
;$+Numpad0::Send '{Blind}+{End}'
