CREATE DATABASE "a.kirylau" ENCODING 'UTF8' TEMPLATE template0;

\c a.kirylau

CREATE EXTENSION IF NOT EXISTS btree_gist;

CREATE TABLE sport (
    sport_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL
);

CREATE TABLE bet_status (
    status_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name text NOT NULL
);

CREATE TABLE client (
    client_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    full_name text NOT NULL,
    email text NOT NULL,
    city text NOT NULL,
    is_vip boolean NOT NULL DEFAULT false,
    registered_at date NOT NULL DEFAULT current_date
);

CREATE TABLE event (
    event_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    sport_id bigint NOT NULL,
    title text NOT NULL,
    start_time timestamptz NOT NULL,
    coefficient numeric(5, 2) NOT NULL,
    max_bet numeric(12, 2) NOT NULL
);

CREATE TABLE bet (
    bet_id bigint GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    client_id bigint NOT NULL,
    event_id bigint NOT NULL,
    status_id bigint NOT NULL,
    amount numeric(12, 2) NOT NULL,
    placed_at timestamptz NOT NULL DEFAULT now(),
    payout numeric(12, 2)
);

CREATE OR REPLACE FUNCTION get_event_range(ts timestamptz) 
RETURNS tstzrange 
LANGUAGE sql IMMUTABLE 
AS $$
    SELECT tstzrange(ts, ts + interval '2 hours');
$$;

INSERT INTO sport (name) VALUES 
('Футбол'), ('Баскетбол'), ('Хоккей'), ('Теннис'), ('Волейбол'), 
('Киберспорт'), ('Бокс'), ('Формула-1'), ('Гольф');

INSERT INTO bet_status (name) VALUES ('В ожидании'), ('Выигрыш'), ('Проигрыш');

INSERT INTO client (full_name, email, city, is_vip) VALUES 
('Иванов Иван', 'ivanov@mail.ru', 'Москва', false),
('Петров Петр', 'petrov@yandex.ru', 'СПБ', true),
('Сидоров Сидор', 'sidorov@gmail.com', 'Казань', false),
('Алексеев Алексей', 'alexeev@mail.ru', 'Москва', true),
('Дмитриев Дмитрий', 'dmitriev@bk.ru', 'Новосибирск', false),
('Сергеев Сергей', 'sergeev@mail.ru', 'Екатеринбург', false),
('Андреев Андрей', 'andreev@yandex.ru', 'Москва', false),
('Михайлов Михаил', 'mihailov@gmail.com', 'Сочи', true),
('Николаев Николай', 'nikolaev@mail.ru', 'Краснодар', false),
('Федоров Федор', 'fedorov@bk.ru', 'Москва', false),
('Олегов Олег', 'olegov@yandex.ru', 'СПБ', false),
('Павлов Павел', 'pavlov@gmail.com', 'Казань', true),
('Романов Роман', 'romanov@mail.ru', 'Самара', false),
('Васильев Василий', 'vasiliev@bk.ru', 'Москва', false),
('Денисов Денис', 'denisov@yandex.ru', 'Омск', false);

INSERT INTO event (sport_id, title, start_time, coefficient, max_bet) VALUES 
(1, 'Спартак - Зенит', '2026-12-15 20:00:00+03', 2.10, 50000.00),
(1, 'ЦСКА - Локомотив', '2026-12-16 18:30:00+03', 1.85, 30000.00),
(2, 'Лейкерс - Голден Стейт', '2026-12-15 22:00:00+03', 1.95, 100000.00),
(2, 'Бостон - Майами', '2026-12-17 01:00:00+03', 1.60, 80000.00),
(3, 'Динамо - СКА', '2026-12-16 19:00:00+03', 2.50, 40000.00),
(4, 'Джокович - Алькарас', '2026-12-18 14:00:00+03', 1.70, 200000.00),
(5, 'Зенит-Казань - Белогорье', '2026-12-19 17:00:00+03', 1.40, 15000.00),
(6, 'NaVi - Astralis', '2026-12-15 15:00:00+03', 1.30, 500000.00),
(6, 'G2 - Vitality', '2026-12-16 16:00:00+03', 2.20, 300000.00),
(7, 'Усик - Фьюри', '2026-12-20 23:00:00+03', 1.90, 1000000.00),
(8, 'Гран-при Абу-Даби', '2026-12-12 14:00:00+03', 1.50, 400000.00),
(9, 'Мастерс Турнир', '2026-12-21 10:00:00+03', 3.00, 10000.00),
(1, 'Реал - Барселона', '2026-12-22 21:00:00+03', 1.95, 60000.00),
(2, 'Финикс - Даллас', '2026-12-23 04:00:00+03', 2.05, 70000.00),
(3, 'Ак Барс - Салават Юлаев', '2026-12-24 18:00:00+03', 2.15, 35000.00);

INSERT INTO bet (client_id, event_id, status_id, amount, placed_at, payout) VALUES 
(1, 1, 3, 5000.00, '2026-12-10 10:00:00+03', 0.00),
(2, 2, 2, 10000.00, '2026-12-10 11:00:00+03', 18500.00),
(3, 3, 1, 1500.00, '2026-12-11 12:00:00+03', null),
(4, 4, 3, 50000.00, '2026-12-11 13:00:00+03', 0.00),
(5, 5, 2, 2000.00, '2026-12-11 14:00:00+03', 5000.00),
(6, 6, 1, 500.00, '2026-12-11 15:00:00+03', null),
(7, 7, 3, 700.00, '2026-12-11 16:00:00+03', 0.00),
(8, 8, 2, 30000.00, '2026-12-11 17:00:00+03', 39000.00),
(9, 9, 1, 2500.00, '2026-12-11 18:00:00+03', null),
(10, 10, 3, 100000.00, '2026-12-11 19:00:00+03', 0.00),
(11, 11, 2, 4000.00, '2026-12-11 20:00:00+03', 6000.00),
(12, 12, 1, 300.00, '2026-12-11 21:00:00+03', null),
(13, 13, 3, 1000.00, '2026-12-11 22:00:00+03', 0.00),
(14, 14, 2, 15000.00, '2026-12-11 23:00:00+03', 30750.00),
(15, 15, 1, 800.00, '2026-12-11 23:30:00+03', null),
(1, 3, 3, 500.00, '2026-12-11 23:45:00+03', 0.00),
(2, 1, 2, 1000.00, '2026-12-11 23:50:00+03', 2100.00),
(8, 6, 3, 20000.00, '2026-12-11 23:55:00+03', 0.00),
(9, 10, 1, 5000.00, '2026-12-12 00:01:00+03', null),
(10, 8, 2, 7500.00, '2026-12-12 00:05:00+03', 11250.00);

ALTER TABLE sport ADD CONSTRAINT uq_sport_name UNIQUE (name);
ALTER TABLE bet_status ADD CONSTRAINT uq_bet_status_name UNIQUE (name);
ALTER TABLE client ADD CONSTRAINT uq_client_email UNIQUE (email);
ALTER TABLE client ADD CONSTRAINT ck_client_email CHECK (email ~ '^[^@]+@[^@]+$');
ALTER TABLE event ADD CONSTRAINT ck_event_coefficient CHECK (coefficient > 1.0);
ALTER TABLE event ADD CONSTRAINT ck_event_max_bet CHECK (max_bet > 0);
ALTER TABLE bet ADD CONSTRAINT ck_bet_amount CHECK (amount > 0);

ALTER TABLE event ADD CONSTRAINT fk_event_sport FOREIGN KEY (sport_id) REFERENCES sport (sport_id) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE bet ADD CONSTRAINT fk_bet_client FOREIGN KEY (client_id) REFERENCES client (client_id) ON DELETE CASCADE ON UPDATE CASCADE;
ALTER TABLE bet ADD CONSTRAINT fk_bet_event FOREIGN KEY (event_id) REFERENCES event (event_id) ON DELETE RESTRICT ON UPDATE CASCADE;
ALTER TABLE bet ADD CONSTRAINT fk_bet_status FOREIGN KEY (status_id) REFERENCES bet_status (status_id) ON DELETE RESTRICT ON UPDATE CASCADE;

ALTER TABLE event ADD CONSTRAINT ex_event_no_overlap EXCLUDE USING gist (
    sport_id WITH =, 
    get_event_range(start_time) WITH &&
);

CREATE INDEX ix_event_sport_id ON event (sport_id);
CREATE INDEX ix_bet_client_id ON bet (client_id);
CREATE INDEX ix_bet_event_id ON bet (event_id);
CREATE INDEX ix_bet_status_id ON bet (status_id);
CREATE INDEX ix_bet_pending ON bet (placed_at) WHERE status_id = 1;