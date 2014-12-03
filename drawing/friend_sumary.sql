select
sum(hour_6) as hour_6, 
sum(hour_7) as hour_7, 
sum(hour_8) as hour_8, 
sum(hour_9) as hour_9, 
sum(hour_10) as hour_10,
sum(hour_11) as hour_11,
sum(hour_12) as hour_12,
sum(hour_13) as hour_13,
sum(hour_14) as hour_14,
sum(hour_15) as hour_15,
sum(hour_16) as hour_16,
sum(hour_17) as hour_17,
sum(hour_18) as hour_18,
sum(hour_19) as hour_19,
sum(hour_20) as hour_20,
sum(hour_21) as hour_21,
sum(hour_22) as hour_22,
sum(hour_23) as hour_23
FROM
(
  SELECT 
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=6, difference, 0) AS hour_6,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=7, difference, 0) AS hour_7,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=8, difference, 0) as hour_8,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=9, difference, 0) as hour_9,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=10, difference, 0) as hour_10,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=11, difference, 0) as hour_11,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=12, difference, 0) as hour_12,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=13, difference, 0) as hour_13,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=14, difference, 0) as hour_14,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=15, difference, 0) as hour_15,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=16, difference, 0) as hour_16,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=17, difference, 0) as hour_17,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=18, difference, 0) as hour_18,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=19, difference, 0) as hour_19,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=20, difference, 0) as hour_20,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=21, difference, 0) as hour_21,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=22, difference, 0) as hour_22,
  IF(HOUR(convert_tz(created_at, '+00:00','+7:00'))=23, difference, 0) as hour_23
  from friend_micro_changes
) AS sumaries
