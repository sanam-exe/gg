-- Create team registrations table to store form.html submissions
ALTER TABLE `gaming_ghar`.`tournament_participants` ADD COLUMN `team_name` VARCHAR(100);
ALTER TABLE `gaming_ghar`.`tournament_participants` ADD COLUMN `players_data` JSON;
ALTER TABLE `gaming_ghar`.`tournament_participants` ADD COLUMN `payment_data` JSON;
ALTER TABLE `gaming_ghar`.`tournament_participants` ADD COLUMN `agreed_terms` BOOLEAN DEFAULT FALSE;
ALTER TABLE `gaming_ghar`.`tournament_participants` ADD COLUMN `created_at` TIMESTAMP DEFAULT CURRENT_TIMESTAMP;
