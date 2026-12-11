-- Existing records cannot reliably identify the recipient who opened a historical
-- link. Set friend_id to user_id for recipient records as a safe data correction.

UPDATE coupon_records AS records
SET records.friend_id = records.user_id
WHERE records.friend_id = 0
  AND EXISTS (
    SELECT 1
    FROM coupon_shares AS shares
    WHERE shares.coupon_id = records.coupon_id
      AND shares.product_id = records.product_Id
      AND shares.sharer_user_id <> records.user_id
  );
