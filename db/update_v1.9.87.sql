-- IT자산관리시스템 v1.9.87 (exe "IT 자산 확인" v1.9.87과 버전 통일, 2026-12-11)
-- 자산 상세에서 자산상태를 "사용중"→"유휴"로 바꿀 때 자동으로 전환할 사전 정의 "전산지원창고" 직원 레코드 추가.
-- 이 레코드가 employees 테이블에 실제로 있어야 기존 인사DB 자동매칭 콤보(bindAssetEmpDeptCombo)가
-- 새 매칭 로직 없이 그대로 동작한다(사번 99999999 입력 → 자동 조회 → 소속명/직책/위치 연쇄 입력).
--
-- org_type은 기본값 '임직원'으로 두었음 — 파인랩 소속으로 지정된 자산(회사="파인랩")은
-- empInCompanyScope() 규칙상 파인랩 소속 직원만 검색 대상이 되어 이 레코드가 뜨지 않을 수 있음(알려진 제약, 미해결).
-- auto_out_exempt = true로 두어 이후 인사 대장(엑셀) 재업로드 시 명단에 없다는 이유로 퇴사 처리되지 않도록 보호.

insert into employees (emp_no, name, dept, title, active, org_type, auto_out_exempt, updated_at)
values ('99999999', '전산지원창고', '전산지원파트', '', true, '임직원', true, now())
on conflict (emp_no) do update set
  name = excluded.name,
  dept = excluded.dept,
  active = true,
  auto_out_exempt = true,
  updated_at = now();
