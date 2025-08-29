-- smazání všech záznamů z tabulek

CREATE or replace FUNCTION clean_tables() RETURNS void AS $$
declare
  l_stmt text;
begin
  select 'truncate ' || string_agg(format('%I.%I', schemaname, tablename) , ',')
    into l_stmt
  from pg_tables
  where schemaname in ('public');

  execute l_stmt || ' cascade';
end;
$$ LANGUAGE plpgsql;
select clean_tables();

-- reset sekvenci

CREATE or replace FUNCTION restart_sequences() RETURNS void AS $$
DECLARE
i TEXT;
BEGIN
 FOR i IN (SELECT column_default FROM information_schema.columns WHERE column_default SIMILAR TO 'nextval%')
  LOOP
         EXECUTE 'ALTER SEQUENCE'||' ' || substring(substring(i from '''[a-z_]*')from '[a-z_]+') || ' '||' RESTART 1;';
  END LOOP;
END $$ LANGUAGE plpgsql;
select restart_sequences();

-- plnění vekove kategorie
insert into vekova_kategorie (vekova_skupina) values ('junior');
insert into vekova_kategorie (vekova_skupina) values ('medior');
insert into vekova_kategorie (vekova_skupina) values ('senior');

-- plnění popularity
insert into popularita (mira_popularity) values ('neznámý');
insert into popularita (mira_popularity) values ('mírně populární');
insert into popularita (mira_popularity) values ('stredně populární');
insert into popularita (mira_popularity) values ('vysoce populární');

-- plnění platforem
insert into platforma (id_platforma, nazev) values (DEFAULT, 'Twitch');
insert into platforma (id_platforma, nazev) values (DEFAULT, 'Twitter');
insert into platforma (id_platforma, nazev) values (DEFAULT, 'Instagram');
insert into platforma (id_platforma, nazev) values (DEFAULT, 'Weibo');

-- plnění odvetvi
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'sport');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'technologie');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'charita');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'vzdělávání');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'cestování');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'móda');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'ekologie');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'fitness');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'zdraví');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'kultura');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'potraviny');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'turismus');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'energie');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'finance');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'hazard');
insert into odvetvi (id_odvetvi, nazev) values (DEFAULT, 'hudba');

-- plnění sponzora
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 1, 'Nike');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 2, 'Apple');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 3, 'The Bill and Melinda Gates Foundation');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 4, 'Pearson');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 5, 'Airbnb');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 6, 'Louis Vuitton');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 7, 'Patagonia');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 8, 'Reebok');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 9, 'Johnson & Johnson');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 10, 'LOréal Paris');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 11, 'Coca-Cola');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 12, 'Expedia');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 13, 'Shell');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 14, 'American Express');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 15, 'MGM Resorts');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 1, 'Adidas');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 2, 'Google');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 3, 'The Ford Foundation');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 4, 'IBM');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 5, 'Booking.com');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 6, 'Gucci');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 7, 'The Body Shop');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 8, 'Under Armour');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 9, 'Pfizer');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 10, 'Chanel');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 11, 'McDonald');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 12, 'TripAdvisor');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 13, 'BP');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 14, 'Visa');
insert into sponzor (id_sponzor, id_odvetvi, nazev) values (DEFAULT, 15, 'Caesars Entertainment');

-- plnění státu
insert into stat (id_stat, nazev) values (DEFAULT, 'Norsko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Rusko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Indie');
insert into stat (id_stat, nazev) values (DEFAULT, 'USA');
insert into stat (id_stat, nazev) values (DEFAULT, 'Čína');
insert into stat (id_stat, nazev) values (DEFAULT, 'Írán');
insert into stat (id_stat, nazev) values (DEFAULT, 'Izrael');
insert into stat (id_stat, nazev) values (DEFAULT, 'Francie');
insert into stat (id_stat, nazev) values (DEFAULT, 'Ázerbájdžán');
insert into stat (id_stat, nazev) values (DEFAULT, 'Ukrajina');
insert into stat (id_stat, nazev) values (DEFAULT, 'Německo');
insert into stat (id_stat, nazev) values (DEFAULT, 'Polsko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Arménie');
insert into stat (id_stat, nazev) values (DEFAULT, 'Gruzie');
insert into stat (id_stat, nazev) values (DEFAULT, 'Španělsko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Bulharsko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Uzbekistán');
insert into stat (id_stat, nazev) values (DEFAULT, 'Turecko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Argentina');
insert into stat (id_stat, nazev) values (DEFAULT, 'Lotyšsko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Nizozemsko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Česko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Švédsko');
insert into stat (id_stat, nazev) values (DEFAULT, 'Velká Británie');
insert into stat (id_stat, nazev) values (DEFAULT, 'Spojené arabské emiráty');
insert into stat (id_stat, nazev) values (DEFAULT, 'Kazachstán');

-- plnění hrace
insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Magnus', 'Carlsen', 'The GOAT', 32, 'medior', 1, 'vysoce populární', 2, 595000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Hikaru', 'Nakamura', 'GMHikaru', 35, 'medior', 4, 'vysoce populární', 1, 1200000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Ding', 'Liren', null, 30, 'medior', 1, 'stredně populární', 4, 400000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Tomáš', 'Hönl', 'monmodrtor', 31, 'medior', 22, 'neznámý', 1, 5);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Jack', 'White', null, 60, 'senior', 5, 'mírně populární', 3, 15000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Nathan', 'Scott', null, 30, 'medior', 6, 'stredně populární', 1, 80000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Daniel', 'Manson', null, 19, 'junior', 7, 'mírně populární', 2, 10000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Samuel', 'Kim', null, 36, 'medior', 8, 'stredně populární', 3, 65000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Lucas', 'Johnson', null, 70, 'senior', 9, 'mírně populární', 1, 8000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Benjamin', 'Johnson', null, 32, 'medior', 10, 'stredně populární', 2, 60000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Ethan', 'Patel', null, 65, 'senior', 11, 'mírně populární', 3, 7000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'William', 'Taylor', null, 38, 'medior', 12, 'stredně populární', 1, 55000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Michael', 'Taylor', null, 35, 'medior', 13, 'mírně populární', 2, 6000);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Aron', 'Ans', 'arren', 20, 'junior', 23, 'neznámý', 2, 100);

insert into hrac (id_hrac, jmeno, prijmeni, prezdivka, vek, vekova_skupina, id_stat, mira_popularity, id_platforma, pocet_sledujicich)
values (DEFAULT, 'Felix', 'Lengyel', 'xQc', 28, 'medior', 4, 'vysoce populární', 1, 9700000);

-- plnění sponzor_hrac
insert into sponzor_hrac (id_sponzor, id_hrac) values (1, 1);
insert into sponzor_hrac (id_sponzor, id_hrac) values (2, 1);
insert into sponzor_hrac (id_sponzor, id_hrac) values (4, 1);
insert into sponzor_hrac (id_sponzor, id_hrac) values (5, 1);
insert into sponzor_hrac (id_sponzor, id_hrac) values (6, 2);
insert into sponzor_hrac (id_sponzor, id_hrac) values (11, 2);
insert into sponzor_hrac (id_sponzor, id_hrac) values (12, 2);
insert into sponzor_hrac (id_sponzor, id_hrac) values (14, 2);
insert into sponzor_hrac (id_sponzor, id_hrac) values (13, 2);
insert into sponzor_hrac (id_sponzor, id_hrac) values (3, 3);
insert into sponzor_hrac (id_sponzor, id_hrac) values (7, 3);
insert into sponzor_hrac (id_sponzor, id_hrac) values (6, 3);
insert into sponzor_hrac (id_sponzor, id_hrac) values (5, 3);
insert into sponzor_hrac (id_sponzor, id_hrac) values (15, 15);
insert into sponzor_hrac (id_sponzor, id_hrac) values (1, 15);
insert into sponzor_hrac (id_sponzor, id_hrac) values (2, 15);
insert into sponzor_hrac (id_sponzor, id_hrac) values (3, 15);
insert into sponzor_hrac (id_sponzor, id_hrac) values (4, 15);
insert into sponzor_hrac (id_sponzor, id_hrac) values (7, 4);
insert into sponzor_hrac (id_sponzor, id_hrac) values (1, 5);
insert into sponzor_hrac (id_sponzor, id_hrac) values (10, 6);
insert into sponzor_hrac (id_sponzor, id_hrac) values (11, 7);
insert into sponzor_hrac (id_sponzor, id_hrac) values (6, 8);
insert into sponzor_hrac (id_sponzor, id_hrac) values (12, 9);
insert into sponzor_hrac (id_sponzor, id_hrac) values (8, 11);

-- plnění twitch
insert into twitch (id_hrac, pocet_hodin) values (15, 10000);
insert into twitch (id_hrac, pocet_hodin) values (2, 8000);
insert into twitch (id_hrac, pocet_hodin) values (4, 5);
insert into twitch (id_hrac, pocet_hodin) values (6, 1000);
insert into twitch (id_hrac, pocet_hodin) values (9, 500);
insert into twitch (id_hrac, pocet_hodin) values (12, 1200);

-- plnění twitter
insert into twitter (id_hrac, pocet_tweetu) values (1, 2300);
insert into twitter (id_hrac, pocet_tweetu) values (7, 100);
insert into twitter (id_hrac, pocet_tweetu) values (10, 500);
insert into twitter (id_hrac, pocet_tweetu) values (13, 700);
insert into twitter (id_hrac, pocet_tweetu) values (14, 50);

-- plnění instagram
insert into instagram (id_hrac, pocet_prispevku) values (5, 150);
insert into instagram (id_hrac, pocet_prispevku) values (8, 300);
insert into instagram (id_hrac, pocet_prispevku) values (11, 50);

-- plnění město
insert into mesto (id_mesto, id_stat, nazev) values (default, 3, 'Chennai');
insert into mesto (id_mesto, id_stat, nazev) values (default, 2, 'Soči');
insert into mesto (id_mesto, id_stat, nazev) values (default, 4, 'New York');
insert into mesto (id_mesto, id_stat, nazev) values (default, 24, 'Londýn');
insert into mesto (id_mesto, id_stat, nazev) values (default, 2, 'Chanty-Mansijsk');
insert into mesto (id_mesto, id_stat, nazev) values (default, 2, 'Krasnaya Polyana');
insert into mesto (id_mesto, id_stat, nazev) values (default, 25, 'Dubaj');
insert into mesto (id_mesto, id_stat, nazev) values (default, 26, 'Astana');

-- plnění turnaj
insert into turnaj (id_turnaj, id_mesto, nazev, rocnik) values (default, 1, 'The Grand Championship of Chess', 2015);
insert into turnaj (id_turnaj, id_mesto, nazev, rocnik) values (default, 2, 'The Ultimate Clash of Kings', 2016);
insert into turnaj (id_turnaj, id_mesto, nazev, rocnik) values (default, 3, 'The Battle for the Crown', 2017);
insert into turnaj (id_turnaj, id_mesto, nazev, rocnik) values (default, 4, 'The Clash of Titans', 2018);
insert into turnaj (id_turnaj, id_mesto, nazev, rocnik) values (default, 5, 'The Lightning Wars', 2019);
insert into turnaj (id_turnaj, id_mesto, nazev, rocnik) values (default, 6, 'The Rising Stars', 2020);
insert into turnaj (id_turnaj, id_mesto, nazev, rocnik) values (default, 7, 'The Online Olympiad of Chess', 2021);
insert into turnaj (id_turnaj, id_mesto, nazev, rocnik) values (default, 8, 'The World Chess Duel', 2022);

-- plnění listina
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 1, 1, 1);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 10, 1, 2);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 12, 1, 3);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 5, 1, 4);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 7, 1, 5);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 9, 1, 6);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 4, 1, 7);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 11, 1, 8);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 1, 2, 1);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 4, 2, 2);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 3, 2, 3);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 2, 2, 4);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 5, 2, 5);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 12, 2, 6);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 13, 2, 7);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 14, 2, 8);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 1, 3, 1);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 13, 3, 2);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 2, 3, 3);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 3, 3, 4);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 5, 3, 5);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 6, 3, 6);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 8, 3, 7);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 11, 3, 8);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 1, 4, 1);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 3, 4, 2);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 2, 4, 3);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 6, 4, 4);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 8, 4, 5);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 4, 4, 6);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 7, 4, 7);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 9, 4, 8);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 1, 5, 1);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 5, 5, 2);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 2, 5, 3);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 3, 5, 4);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 4, 5, 5);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 10, 5, 6);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 11, 5, 7);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 8, 5, 8);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 1, 6, 1);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 2, 6, 2);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 3, 6, 3);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 4, 6, 4);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 5, 6, 5);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 6, 6, 6);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 7, 6, 7);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 8, 6, 8);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 1, 7, 1);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 7, 7, 2);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 6, 7, 3);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 5, 7, 4);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 4, 7, 5);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 3, 7, 6);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 2, 7, 7);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 10, 7, 8);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 1, 8, 1);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 10, 8, 2);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 3, 8, 3);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 9, 8, 4);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 2, 8, 5);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 13, 8, 6);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 12, 8, 7);
insert into listina (id_listina, id_hrac, id_turnaj, umisteni) values (default, 7, 8, 8);