-- Two isolated DemoWallet schemas for local development (wallet1 and wallet2)

-- ── wallet1 ───────────────────────────────────────────────────────────────────
CREATE DATABASE IF NOT EXISTS `wallet1` DEFAULT CHARACTER SET utf8mb4;
USE `wallet1`;

CREATE TABLE IF NOT EXISTS `tbl_currency` (
  `currencyId` varchar(3) NOT NULL,
  `name` varchar(128) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `createdDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `scale` int unsigned NOT NULL DEFAULT '4',
  PRIMARY KEY (`currencyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT IGNORE INTO `tbl_currency` (`currencyId`, `name`, `isActive`, `createdDate`, `scale`) VALUES
  ('USD', 'US dollar', 1, NOW(), 2),
  ('MMK', 'Myanmar kyat', 1, NOW(), 0),
  ('EUR', 'EU euro', 1, NOW(), 2),
  ('SGD', 'Singapore dollar', 1, NOW(), 2),
  ('THB', 'Thai baht', 1, NOW(), 2);

CREATE TABLE IF NOT EXISTS `tbl_user` (
  `user_id` bigint NOT NULL,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `nric` varchar(45) DEFAULT NULL,
  `address` varchar(45) DEFAULT NULL,
  `payerDfspId` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_wallet` (
  `wallet_id` bigint NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `balance` decimal(18,4) DEFAULT NULL,
  `currency` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`wallet_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_ledger` (
  `ledger_id` bigint NOT NULL,
  `transaction_id` bigint DEFAULT NULL,
  `wallet_id` bigint DEFAULT NULL,
  `amount` decimal(18,4) DEFAULT NULL,
  `transaction_type` varchar(45) DEFAULT NULL,
  `action_type` varchar(45) DEFAULT NULL,
  `balance_before` decimal(18,4) DEFAULT NULL,
  `balance_after` decimal(18,4) DEFAULT NULL,
  `transaction_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ledger_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_transaction` (
  `transaction_id` bigint NOT NULL,
  `wallet_id` bigint DEFAULT NULL,
  `transfer_id` bigint DEFAULT NULL,
  `mobile` VARCHAR(45) DEFAULT NULL,
  `amount` decimal(18,4) DEFAULT NULL,
  `currency` VARCHAR(45) DEFAULT NULL,
  `transaction_type` varchar(45) DEFAULT NULL,
  `external_txn_ref_id` varchar(45) DEFAULT NULL,
  `transaction_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_reversed` bit(1) DEFAULT NULL,
  `note` VARCHAR(225) DEFAULT NULL,
  PRIMARY KEY (`transaction_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_transfer` (
  `id` bigint DEFAULT NULL,
  `payer_mobile` varchar(45) DEFAULT NULL,
  `payee_mobile` VARCHAR(45) DEFAULT NULL,
  `payer_dfsp` VARCHAR(225) DEFAULT NULL,
  `payee_dfsp` VARCHAR(225) DEFAULT NULL,
  `payee_name` VARCHAR(225) DEFAULT NULL,
  `source_wallet_id` bigint DEFAULT NULL,
  `amount` decimal(18,4) DEFAULT NULL,
  `currency` VARCHAR(45) DEFAULT NULL,
  `mojaloop_transfer_id` varchar(50) DEFAULT NULL,
  `note` varchar(50) DEFAULT NULL,
  `transfer_stage` varchar(50) DEFAULT NULL,
  `direction` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_dfsp` (
  `dfsp_id` BIGINT NOT NULL,
  `dfsp_code` VARCHAR(225) NOT NULL,
  `status` VARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (`dfsp_id`),
  UNIQUE KEY `UNIQUE` (`dfsp_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT IGNORE INTO `tbl_dfsp` (`dfsp_id`, `dfsp_code`, `status`) VALUES
  (1000000000000000001, 'wallet1', 'ACTIVE'),
  (1000000000000000002, 'wallet2', 'ACTIVE');

-- Seed wallet1 users
INSERT IGNORE INTO `tbl_user` (`user_id`, `first_name`, `last_name`, `mobile`, `payerDfspId`) VALUES
  (1000000000000001001, 'Alice', 'Smith', '2769100001', 'wallet1'),
  (1000000000000001002, 'Bob', 'Jones',  '2769100002', 'wallet1');

INSERT IGNORE INTO `tbl_wallet` (`wallet_id`, `user_id`, `balance`, `currency`) VALUES
  (2000000000000001001, 1000000000000001001, 10000.00, 'USD'),
  (2000000000000001002, 1000000000000001002, 5000.00, 'USD');


-- ── wallet2 ───────────────────────────────────────────────────────────────────
CREATE DATABASE IF NOT EXISTS `wallet2` DEFAULT CHARACTER SET utf8mb4;
USE `wallet2`;

CREATE TABLE IF NOT EXISTS `tbl_currency` (
  `currencyId` varchar(3) NOT NULL,
  `name` varchar(128) DEFAULT NULL,
  `isActive` tinyint(1) NOT NULL DEFAULT '1',
  `createdDate` datetime NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `scale` int unsigned NOT NULL DEFAULT '4',
  PRIMARY KEY (`currencyId`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT IGNORE INTO `tbl_currency` (`currencyId`, `name`, `isActive`, `createdDate`, `scale`) VALUES
  ('USD', 'US dollar', 1, NOW(), 2),
  ('MMK', 'Myanmar kyat', 1, NOW(), 0),
  ('EUR', 'EU euro', 1, NOW(), 2),
  ('SGD', 'Singapore dollar', 1, NOW(), 2),
  ('THB', 'Thai baht', 1, NOW(), 2);

CREATE TABLE IF NOT EXISTS `tbl_user` (
  `user_id` bigint NOT NULL,
  `first_name` varchar(45) DEFAULT NULL,
  `last_name` varchar(45) DEFAULT NULL,
  `mobile` varchar(45) DEFAULT NULL,
  `nric` varchar(45) DEFAULT NULL,
  `address` varchar(45) DEFAULT NULL,
  `payerDfspId` varchar(50) DEFAULT NULL,
  PRIMARY KEY (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_wallet` (
  `wallet_id` bigint NOT NULL,
  `user_id` bigint DEFAULT NULL,
  `balance` decimal(18,4) DEFAULT NULL,
  `currency` varchar(45) DEFAULT NULL,
  PRIMARY KEY (`wallet_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_ledger` (
  `ledger_id` bigint NOT NULL,
  `transaction_id` bigint DEFAULT NULL,
  `wallet_id` bigint DEFAULT NULL,
  `amount` decimal(18,4) DEFAULT NULL,
  `transaction_type` varchar(45) DEFAULT NULL,
  `action_type` varchar(45) DEFAULT NULL,
  `balance_before` decimal(18,4) DEFAULT NULL,
  `balance_after` decimal(18,4) DEFAULT NULL,
  `transaction_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (`ledger_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_transaction` (
  `transaction_id` bigint NOT NULL,
  `wallet_id` bigint DEFAULT NULL,
  `transfer_id` bigint DEFAULT NULL,
  `mobile` VARCHAR(45) DEFAULT NULL,
  `amount` decimal(18,4) DEFAULT NULL,
  `currency` VARCHAR(45) DEFAULT NULL,
  `transaction_type` varchar(45) DEFAULT NULL,
  `external_txn_ref_id` varchar(45) DEFAULT NULL,
  `transaction_date` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP,
  `is_reversed` bit(1) DEFAULT NULL,
  `note` VARCHAR(225) DEFAULT NULL,
  PRIMARY KEY (`transaction_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_transfer` (
  `id` bigint DEFAULT NULL,
  `payer_mobile` varchar(45) DEFAULT NULL,
  `payee_mobile` VARCHAR(45) DEFAULT NULL,
  `payer_dfsp` VARCHAR(225) DEFAULT NULL,
  `payee_dfsp` VARCHAR(225) DEFAULT NULL,
  `payee_name` VARCHAR(225) DEFAULT NULL,
  `source_wallet_id` bigint DEFAULT NULL,
  `amount` decimal(18,4) DEFAULT NULL,
  `currency` VARCHAR(45) DEFAULT NULL,
  `mojaloop_transfer_id` varchar(50) DEFAULT NULL,
  `note` varchar(50) DEFAULT NULL,
  `transfer_stage` varchar(50) DEFAULT NULL,
  `direction` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS `tbl_dfsp` (
  `dfsp_id` BIGINT NOT NULL,
  `dfsp_code` VARCHAR(225) NOT NULL,
  `status` VARCHAR(50) DEFAULT NULL,
  PRIMARY KEY (`dfsp_id`),
  UNIQUE KEY `UNIQUE` (`dfsp_code`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb3;

INSERT IGNORE INTO `tbl_dfsp` (`dfsp_id`, `dfsp_code`, `status`) VALUES
  (1000000000000000001, 'wallet1', 'ACTIVE'),
  (1000000000000000002, 'wallet2', 'ACTIVE');

-- Seed wallet2 users
INSERT IGNORE INTO `tbl_user` (`user_id`, `first_name`, `last_name`, `mobile`, `payerDfspId`) VALUES
  (1000000000000002001, 'Carol', 'Lee',    '2769200001', 'wallet2'),
  (1000000000000002002, 'David', 'Tan',    '2769200002', 'wallet2');

INSERT IGNORE INTO `tbl_wallet` (`wallet_id`, `user_id`, `balance`, `currency`) VALUES
  (2000000000000002001, 1000000000000002001, 8000.00, 'USD'),
  (2000000000000002002, 1000000000000002002, 3000.00, 'USD');
