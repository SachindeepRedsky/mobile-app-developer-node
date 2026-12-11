-- Run once against an existing Bagvertising database.
-- Set SHARE_BASE_URL, ANDROID_STORE_URL, and IOS_STORE_URL in the server environment.

ALTER TABLE coupon_records
  ADD COLUMN IF NOT EXISTS friend_id INT NULL,
  ADD INDEX IF NOT EXISTS friend_id (friend_id);

CREATE UNIQUE INDEX IF NOT EXISTS unique_user_coupon_product
  ON coupon_records (user_id, coupon_id, product_Id);

CREATE TABLE IF NOT EXISTS coupon_shares (
  id INT NOT NULL AUTO_INCREMENT,
  coupon_id INT NOT NULL,
  product_id VARCHAR(255) NOT NULL,
  sharer_user_id INT NOT NULL,
  share_token VARCHAR(128) NOT NULL,
  share_url VARCHAR(512) NOT NULL,
  created_at DATETIME NOT NULL,
  updated_at DATETIME NOT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY share_token (share_token),
  KEY coupon_id (coupon_id),
  KEY sharer_user_id (sharer_user_id),
  KEY product_id (product_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

INSERT IGNORE INTO coupon_records (user_id, product_Id, coupon_id, status, created_at, updated_at)
SELECT sharer_user_id, product_id, coupon_id, 'assigned', NOW(), NOW()
FROM coupon_shares;
