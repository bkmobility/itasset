-- IT자산관리시스템 v1.9.81
-- ① 자산 대장에 사양 컬럼(CPU·RAM·저장장치·그래픽카드·OS) 추가
-- ② 인사 대장 3분류(임직원/TFA(설계사)/파인랩) — employees.org_type 추가
-- Supabase SQL Editor에서 한 번 실행하세요.

alter table assets add column if not exists spec_cpu text;
alter table assets add column if not exists spec_ram text;
alter table assets add column if not exists spec_storage text;
alter table assets add column if not exists spec_gpu text;
alter table assets add column if not exists spec_os text;

alter table employees add column if not exists org_type text not null default '임직원';
alter table employee_imports add column if not exists org_type text not null default '임직원';

-- 기존 인사 데이터는 전부 "임직원"으로 분류(기존에는 구분이 없었으므로)
update employees set org_type = '임직원' where org_type is null;
update employee_imports set org_type = '임직원' where org_type is null;
