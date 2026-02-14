-- Add QR Photo column to tournaments table
ALTER TABLE tournaments ADD COLUMN qr_photo VARCHAR(255) DEFAULT NULL;
