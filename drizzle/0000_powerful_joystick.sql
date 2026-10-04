CREATE TABLE `app_download_events` (
	`id` text PRIMARY KEY NOT NULL,
	`app` text NOT NULL,
	`created_at` integer NOT NULL
);
--> statement-breakpoint
CREATE INDEX `downloads_app_idx` ON `app_download_events` (`app`);--> statement-breakpoint
CREATE TABLE `app_ratings` (
	`app` text NOT NULL,
	`visitor` text NOT NULL,
	`stars` integer NOT NULL,
	`updated_at` integer NOT NULL,
	PRIMARY KEY(`app`, `visitor`)
);
