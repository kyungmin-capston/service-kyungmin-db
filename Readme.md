# DB

### 해당 리포지토리는 캡스톤 디자인 DB 테이블의 SQL 파일을 담고 있습니다.

- 정수형
    - PK => Serial4
    - PK가 아닐때 int4 사용

- 시간
    - timestamptz 사용

- 문자
    - 기본적으로 varchar(x)로 문자열 지정해서 사용
    - 문자열을 지정하기 힘든 경우 text 사용

