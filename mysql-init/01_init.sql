-- ShopVault database initialisation
-- This script runs automatically when the MySQL container starts for the first time.

CREATE DATABASE IF NOT EXISTS shopvault
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;

USE shopvault;

-- ─── USERS ────────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS users (
  id            INT          NOT NULL AUTO_INCREMENT,
  username      VARCHAR(80)  NOT NULL UNIQUE,
  email         VARCHAR(255) NOT NULL UNIQUE,
  password_hash VARCHAR(255) NOT NULL,
  created_at    DATETIME     NOT NULL DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ─── PRODUCTS ─────────────────────────────────────────────────────────────────
CREATE TABLE IF NOT EXISTS products (
  id          INT          NOT NULL AUTO_INCREMENT,
  name        VARCHAR(255) NOT NULL,
  description TEXT,
  PRIMARY KEY (id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ─── SEED DATA ────────────────────────────────────────────────────────────────
INSERT INTO products (name, description) VALUES
  ('MacBook Pro 16"',         'Apple M3 Pro chip, 18GB RAM, 512GB SSD. The most powerful MacBook Pro ever made for professionals.'),
  ('Sony WH-1000XM5',         'Industry-leading noise cancelling headphones with up to 30-hour battery life and multipoint connection.'),
  ('Samsung 4K OLED TV 65"',  'Breathtaking picture quality with infinite contrast, a billion true colors, and ultra-slim design.'),
  ('Dyson V15 Detect',        'Laser reveals invisible dust. Piezo sensor counts and sizes particles in real time. Up to 60 min runtime.'),
  ('iPad Pro 12.9" M4',       'Phenomenally thin design with the most advanced display. Powered by M4 for pro-level performance.'),
  ('Bose QuietComfort Ultra', 'CustomTune technology personalises the audio to you. World-class noise cancellation. Comfort-first design.'),
  ('Dell XPS 15 (2024)',      'InfinityEdge OLED display, Intel Core Ultra 9, NVIDIA RTX 4070. Thin, powerful Windows laptop.'),
  ('Kindle Scribe',           'The first Kindle for reading and writing. 10.2" 300 ppi display. Includes a Premium Pen.'),
  ('Google Pixel 9 Pro',      'Advanced AI capabilities, a 50MP triple camera system, and 7 years of software updates.'),
  ('LG C4 OLED 55"',         'Perfect blacks, peak brightness, and an a9 AI Processor 4K Gen7 for stunning upscaling.'),
  ('Anker Charging Station',  '10-in-1 charging hub with 100W USB-C PD, MagSafe compatible pad, and two USB-A ports.'),
  ('Herman Miller Aeron',     'Ergonomic office chair engineered for the human body. PostureFit SL supports the full length of the spine.'),
  ('GoPro Hero 13 Black',     'Waterproof to 33ft. HyperSmooth 7.0 video stabilisation. Shoot in 5.3K60 and 4K120.'),
  ('Nespresso Vertuo Pop',    'Centrifusion™ technology. Brews 5 cup sizes from espresso to alto. Compact one-touch brewing.'),
  ('Roborock S8 MaxV Ultra',  'FlexiArm Side Brush, dual rubber brushes, and VibraRise 3.0 mopping. Fully automatic emptying and washing.'),
  ('ASUS ROG Swift OLED 27"', '2560×1440 OLED, 240Hz, 0.03ms GtG. DisplayHDR True Black 400 certified. Designed for competitive gaming.'),
  ('Elgato Stream Deck MK.2', '15 customisable LCD keys to streamline your content creation and launch anything in one tap.'),
  ('Logitech MX Master 3S',   '8K DPI sensor, near-silent clicking, electromagnetic MagSpeed scroll wheel. Works on any surface.'),
  ('Philips Hue Starter Kit', 'Four A21 smart colour bulbs and a Hue Bridge. 16 million colours. Works with Alexa, Google, HomeKit.'),
  ('Weber Genesis E-325s',    'Three burners, 669 sq. in. of cooking space, built-in thermometer, and iGrill compatible.'),
  ('Sony A7 IV Camera',       '33MP BSI-CMOS full-frame sensor, 10fps burst, 4K60 video, real-time eye AF for humans and animals.'),
  ('Vitamix E310 Explorian',  '48oz container, self-cleaning, 5 variable speeds. Aircraft-grade stainless-steel blades.'),
  ('Secretlab Titan Evo 2024','Adjustable lumbar support, 4-way L-ADAPT armrests, magnetic memory-foam head pillow.'),
  ('Ring Video Doorbell Pro 2','Head-to-Toe HD+ video, 3D motion detection, radar sensor. Hardwired for continuous power.'),
  ('DJI Mini 4 Pro',          'Under 249g. Omnidirectional obstacle sensing. 4K60 HDR video. 34-minute flight time.');