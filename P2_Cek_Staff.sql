-- =========================================
-- File  : P2_Cek_Staff.sql
-- Desc  : Cek data staff (versi awal)
-- =========================================

SET SERVEROUTPUT ON
SET VERIFY OFF

ACCEPT p_staffno CHAR PROMPT 'Masukan Nomor Staff: '

DECLARE
  v_fname     staff.fname%TYPE;
  v_lname     staff.lname%TYPE;
  v_position  staff.sposition%TYPE;
  v_salary    staff.salary%TYPE;
  v_branchno  branch.branchno%TYPE;
BEGIN
  SELECT s.fname,
         s.lname,
         s.sposition,
         s.salary,
         b.branchno
  INTO   v_fname,
         v_lname,
         v_position,
         v_salary,
         v_branchno
  FROM staff s
  JOIN branch b ON s.branchno = b.branchno
  WHERE s.staffno = '&p_staffno';

  DBMS_OUTPUT.PUT_LINE('Staff No : ' || '&p_staffno');
  DBMS_OUTPUT.PUT_LINE('Nama     : ' || v_fname || ' ' || v_lname);
  DBMS_OUTPUT.PUT_LINE('Jabatan  : ' || v_position);
  DBMS_OUTPUT.PUT_LINE('Gaji     : ' || v_salary);
  DBMS_OUTPUT.PUT_LINE('Cabang   : ' || v_branchno);

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Data staff tidak ditemukan');
END;
/
