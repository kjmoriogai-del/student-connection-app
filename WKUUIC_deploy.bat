@echo off
REM WKUUIC 배포 스크립트 (Windows)
REM Student Connection App 배포용

echo 🚀 WKUUIC 배포 프로세스 시작...

REM 1. 의존성 설치
echo 📦 의존성 설치 중...
call npm install

REM 2. 빌드 실행
echo 🏗️  프로덕션 빌드 실행 중...
call npm run build

REM 3. 빌드 결과 확인
if exist "dist" (
    echo ✅ 빌드 성공! dist 폴더가 생성되었습니다.
    echo 📊 빌드 결과:
    dir dist
) else (
    echo ❌ 빌드 실패! dist 폴더가 생성되지 않았습니다.
    exit /b 1
)

echo ✨ 배포 준비 완료!
pause

