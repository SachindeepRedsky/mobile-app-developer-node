-- coupon_records.friend_id is optional for regular coupons.
-- Shared-coupon records populate it when a recipient is known.
ALTER TABLE coupon_records
  MODIFY COLUMN friend_id INT NULL;
