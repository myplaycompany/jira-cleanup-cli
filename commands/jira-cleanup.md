# Jira Ticket Cleanup Agent

나에게 할당된 Jira 티켓 중에서 PR이 이미 머지되었지만 아직 완료 상태가 아닌 티켓들을 찾아서 정리합니다.

## 수행 작업

1. **머지된 미완료 티켓 검색**
   - jira-cli로 내게 할당된 미완료 티켓 조회
   - GitHub에서 각 티켓 번호로 머지된 PR 검색
   - 머지된 PR이 있는 티켓 목록 생성

2. **티켓 정리** (사용자 확인 후)
   - 해당 티켓들을 "완료" 상태로 변경
   - 머지 날짜와 PR 링크가 포함된 코멘트 추가
   - 스토리 포인트 부여 (1-3점, 작업 복잡도에 따라)

## 실행 방법

```bash
# 1단계: 머지된 미완료 티켓 검색
jira issue list --assignee $(jira me) -q "status != 완료 AND status != Done AND status != Closed" --plain --columns key,status,summary

# 2단계: 각 티켓에 대해 GitHub에서 머지된 PR 검색
gh search prs "TICKET-KEY" --owner=myplaycompany --merged --json repository,title,url,state,closedAt

# 3단계: 티켓 상태 변경
jira issue move TICKET-KEY "완료"

# 4단계: 코멘트 추가
jira issue comment add TICKET-KEY "PR이 YYYY-MM-DD에 머지되어 배포 완료되었습니다. PR_URL"

# 5단계: 스토리 포인트 설정 (API 직접 호출)
curl -X PUT -H "Content-Type: application/json" -H "Authorization: Basic TOKEN" \
  "https://myplaycompany.atlassian.net/rest/api/3/issue/TICKET-KEY" \
  -d '{"fields":{"customfield_10016":POINTS}}'
```

## 주의사항

- GitHub 조직명: myplaycompany
- 스토리 포인트 필드: customfield_10016
- Jira API 인증은 jira-cli의 debug 모드에서 토큰 추출 필요

먼저 머지된 미완료 티켓을 검색하고 목록을 보여준 후, 사용자에게 처리 여부를 확인받고 진행하세요.
