#!/bin/bash
# WKUUIC 배포 스크립트
# Student Connection App 배포용

echo "🚀 WKUUIC 배포 프로세스 시작..."

# 1. 의존성 설치
echo "📦 의존성 설치 중..."
npm install

# 2. TypeScript 타입 체크
echo "🔍 TypeScript 타입 체크 중..."
npm run build -- --mode production 2>&1 | head -20

# 3. 빌드 실행
echo "🏗️  프로덕션 빌드 실행 중..."
npm run build

# 4. 빌드 결과 확인
if [ -d "dist" ]; then
    echo "✅ 빌드 성공! dist 폴더가 생성되었습니다."
    echo "📊 빌드 결과:"
    ls -lh dist/ | head -10
else
    echo "❌ 빌드 실패! dist 폴더가 생성되지 않았습니다."
    exit 1
fi

echo "✨ 배포 준비 완료!"

