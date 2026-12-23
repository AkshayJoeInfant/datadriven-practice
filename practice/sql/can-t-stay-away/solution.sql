with power as ( select user_id , count(session_id) as tol from user_sessions group by user_id )
select user_id, tol from power where tol > (select avg(tol) from power) order by tol desc,user_id asc
