-- IT자산관리시스템 v1.9.85
-- "자동 수집 정보" 확장 — devices 테이블에 6개 항목 저장용 컬럼 추가
-- ① 하드웨어 식별: manufacturer(제조사), model(모델명), serial_no(시리얼 번호)
-- ② 상태·용량: last_boot(마지막 부팅 시각), disk_free_gb/disk_total_gb(디스크 여유/전체 용량)
-- ③ 보안: av_name(백신 이름), av_realtime(백신 실시간 보호 여부), license_status(Windows 라이선스 상태)
-- Supabase SQL Editor에서 한 번 실행하세요.

alter table devices add column if not exists manufacturer text;
alter table devices add column if not exists model text;
alter table devices add column if not exists serial_no text;
alter table devices add column if not exists last_boot timestamptz;
alter table devices add column if not exists disk_free_gb numeric;
alter table devices add column if not exists disk_total_gb numeric;
alter table devices add column if not exists av_name text;
alter table devices add column if not exists av_realtime boolean;
alter table devices add column if not exists license_status text;
