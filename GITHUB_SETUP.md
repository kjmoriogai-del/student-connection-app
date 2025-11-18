# GitHub 리포지토리 생성 가이드

## 방법 1: Cursor에서 직접 생성 (권장)

### 1단계: Git 설치 확인
- Git이 설치되어 있지 않다면 [Git 다운로드](https://git-scm.com/download/win) 후 설치
- 설치 후 Cursor를 재시작

### 2단계: Cursor에서 GitHub 로그인
1. Cursor 왼쪽 사이드바에서 **Source Control** 아이콘 클릭 (또는 `Ctrl+Shift+G`)
2. **Sign in with GitHub** 버튼 클릭
3. 브라우저에서 GitHub 인증 완료

### 3단계: 리포지토리 생성 및 푸시
1. Source Control 패널에서 **"Publish to GitHub"** 버튼 클릭
2. 리포지토리 이름 입력 (예: `student-connection-app`)
3. Public 또는 Private 선택
4. **Publish** 클릭

이제 Cursor에서 바로 GitHub 리포지토리가 생성되고 코드가 푸시됩니다!

## 방법 2: GitHub 웹사이트에서 생성 후 연결

### 1단계: GitHub에서 리포지토리 생성
1. [GitHub](https://github.com)에 로그인
2. 우측 상단 **+** → **New repository** 클릭
3. 리포지토리 이름 입력 후 **Create repository** 클릭

### 2단계: Cursor에서 연결
1. Cursor 터미널 열기 (`Ctrl+`` `)
2. 다음 명령어 실행:

```bash
git init
git add .
git commit -m "Initial commit"
git branch -M main
git remote add origin https://github.com/YOUR_USERNAME/YOUR_REPO_NAME.git
git push -u origin main
```

## 방법 3: GitHub CLI 사용 (고급)

GitHub CLI가 설치되어 있다면:

```bash
gh repo create student-connection-app --public --source=. --remote=origin --push
```

## 참고사항

- `.gitignore` 파일이 이미 생성되어 있어 `node_modules` 등 불필요한 파일은 제외됩니다
- GitHub Pages로 배포하려면 Settings → Pages에서 설정하세요
- Netlify와 연동하려면 GitHub 리포지토리를 Netlify에 연결하세요

