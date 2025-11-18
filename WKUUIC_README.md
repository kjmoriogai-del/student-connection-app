# WKUUIC 배포 가이드
## Student Connection App 배포 설정

### 📋 배포 파일 목록

1. **WKUUIC_netlify.toml** - Netlify 배포 설정
2. **WKUUIC_vercel.json** - Vercel 배포 설정
3. **WKUUIC_deploy.sh** - Linux/Mac 배포 스크립트
4. **WKUUIC_deploy.bat** - Windows 배포 스크립트

### 🚀 배포 방법

#### Netlify 배포
1. Netlify 대시보드에서 새 사이트 추가
2. GitHub 리포지토리 연결
3. 빌드 설정:
   - Build command: `npm run build`
   - Publish directory: `dist`
4. 또는 `WKUUIC_netlify.toml` 파일을 사용하여 자동 설정

#### Vercel 배포
1. Vercel 대시보드에서 새 프로젝트 추가
2. GitHub 리포지토리 연결
3. `WKUUIC_vercel.json` 파일이 자동으로 인식됨

#### 수동 배포
```bash
# Linux/Mac
chmod +x WKUUIC_deploy.sh
./WKUUIC_deploy.sh

# Windows
WKUUIC_deploy.bat
```

### 📦 빌드 명령어
```bash
npm run build
```

### 🌐 프로덕션 서버 실행
```bash
npm start
```

### 📝 환경 변수
필요시 `.env.production` 파일에 환경 변수 설정:
```
VITE_API_URL=https://api.example.com
```

### ⚠️ 주의사항
- 빌드 전에 TypeScript 오류를 수정해야 합니다
- `dist` 폴더는 빌드 후 자동 생성됩니다
- `.gitignore`에 `dist` 폴더가 포함되어 있어 커밋되지 않습니다

