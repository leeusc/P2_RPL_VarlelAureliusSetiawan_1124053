SET SERVEROUTPUT ON
SET VERIFY OFF

ACCEPT p_staffno CHAR PROMPT 'Masukan Nomor Staff [AA99]: '

DECLARE
  v_fname     staff.fname%TYPE;
  v_lname     staff.lname%TYPE;
  v_position  staff.sposition%TYPE;
  v_sex       staff.sex%TYPE;
  v_dob       staff.dob%TYPE;
  v_salary    staff.salary%TYPE;
  v_branchno  branch.branchno%TYPE;
  v_street    branch.street%TYPE;
  v_city      branch.city%TYPE;
BEGIN
  SELECT s.fname,
         s.lname,
         s.sposition,
         s.sex,
         s.dob,
         s.salary,
         b.branchno,
         b.street,
         b.city
  INTO   v_fname,
         v_lname,
         v_position,
         v_sex,
         v_dob,
         v_salary,
         v_branchno,
         v_street,
         v_city
  FROM staff s
  JOIN branch b ON s.branchno = b.branchno
  WHERE s.staffno = '&p_staffno';

  DBMS_OUTPUT.PUT_LINE('No Staff    : ' || '&p_staffno');
  DBMS_OUTPUT.PUT_LINE('Nama Staff  : ' || v_fname || ' ' || v_lname);
  DBMS_OUTPUT.PUT_LINE('Cabang     : ' || v_street || ' ' || v_city || ' (' || v_branchno || ')');
  DBMS_OUTPUT.PUT_LINE('Jabatan    : ' || v_position);
  
  IF v_sex = 'M' THEN
    DBMS_OUTPUT.PUT_LINE('Jenis Kelamin : Pria');
  ELSE
    DBMS_OUTPUT.PUT_LINE('Jenis Kelamin : Wanita');
  END IF;

  DBMS_OUTPUT.PUT_LINE('Tanggal Lahir : ' || TO_CHAR(v_dob, 'DD-MON-YYYY'));
  DBMS_OUTPUT.PUT_LINE('Gaji (Annual) : Rp. ' || TO_CHAR(v_salary, '999,999,999') || ',-');

EXCEPTION
  WHEN NO_DATA_FOUND THEN
    DBMS_OUTPUT.PUT_LINE('Data staff tidak ditemukan');
END;
/
