CREATE FUNCTION getNthHighestSalary(N INT) RETURNS INT
BEGIN
IF N < 1 THEN
    RETURN NULL;
  END IF;
SEt N = N-1;
  RETURN (
      
select distinct salary from Employee order by salary desc limit 1 offset N
  );
END