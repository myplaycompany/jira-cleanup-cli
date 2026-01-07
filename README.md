# Jira Cleanup CLI

머지된 PR이 있지만 완료되지 않은 Jira 티켓을 자동으로 정리하는 CLI 도구입니다.

## 기능

- 나에게 할당된 미완료 티켓 중 PR이 머지된 티켓 자동 검색
- 티켓 상태를 "완료"로 자동 변경
- 머지 날짜와 PR 링크가 포함된 코멘트 자동 추가
- PR 변경량 기반 스토리 포인트 자동 추정 (1-3점)

## 필수 요구사항

- [jira-cli](https://github.com/ankitpokhrel/jira-cli) - `brew install jira-cli`
- [GitHub CLI](https://cli.github.com/) - `brew install gh`
- Python 3

## 설치

### 한 줄 설치

```bash
curl -fsSL https://raw.githubusercontent.com/myplaycompany/jira-cleanup-cli/main/install.sh | bash
```

### 수동 설치

```bash
git clone https://github.com/myplaycompany/jira-cleanup-cli.git
cd jira-cleanup-cli
./install.sh
```

## 사용법

### 터미널에서 실행

```bash
# 미리보기 (변경 없이 확인만)
jira-cleanup-auto --dry-run

# 자동 실행 (스토리포인트 자동 추정)
jira-cleanup-auto

# 대화형 실행 (스토리포인트 직접 입력)
jira-cleanup
```

### Claude Code에서 실행

```
/jira-cleanup
```

## 설정

### 필수 설정

1. **jira-cli 설정**
   ```bash
   jira init
   ```

2. **GitHub CLI 로그인**
   ```bash
   gh auth login
   ```

### 커스터마이징

`config.sh` 파일을 수정하여 설정을 변경할 수 있습니다:

```bash
# GitHub 조직명
GITHUB_ORG="myplaycompany"

# Jira 스토리 포인트 필드 ID
STORY_POINT_FIELD="customfield_10016"
```

## 스토리 포인트 자동 추정 기준

| 포인트 | 기준 |
|--------|------|
| 1점 | 50줄 미만, 3파일 미만 |
| 2점 | 50-200줄, 3-10파일 |
| 3점 | 200줄 이상 또는 10파일 이상 |

## 제거

```bash
curl -fsSL https://raw.githubusercontent.com/myplaycompany/jira-cleanup-cli/main/uninstall.sh | bash
```

또는

```bash
rm -f ~/bin/jira-cleanup ~/bin/jira-cleanup-auto
rm -f ~/.claude/commands/jira-cleanup.md
```

## 라이선스

MIT
