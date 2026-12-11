-- Check for duplicate emails before applying this index and resolve any results.
-- SELECT email, COUNT(*) AS duplicate_count
-- FROM user_masters
-- GROUP BY email
-- HAVING COUNT(*) > 1;

ALTER TABLE `user_masters`
  ADD UNIQUE KEY `user_masters_email_unique` (`email`);