#!/bin/bash

# Jira Cleanup CLI Configuration
# 이 파일을 수정하여 팀에 맞게 설정하세요.

# GitHub 조직명
export GITHUB_ORG="myplaycompany"

# Jira 스토리 포인트 커스텀 필드 ID
# Jira 관리자에게 문의하거나, 이슈 상세 API 응답에서 확인할 수 있습니다.
export STORY_POINT_FIELD="customfield_10016"

# 스토리 포인트 자동 추정 기준 (라인 수)
export SP_THRESHOLD_SMALL=50    # 이하: 1점
export SP_THRESHOLD_MEDIUM=200  # 이하: 2점, 초과: 3점

# 스토리 포인트 자동 추정 기준 (파일 수)
export SP_FILES_SMALL=3         # 이하: 1점
export SP_FILES_MEDIUM=10       # 이하: 2점, 초과: 3점
