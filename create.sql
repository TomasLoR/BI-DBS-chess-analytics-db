-- odeberu pokud existuje funkce na oodebrání tabulek a sekvencí
DROP FUNCTION IF EXISTS remove_all();

-- vytvořím funkci která odebere tabulky a sekvence
-- chcete také umět psát PLSQL? Zapište si předmět BI-SQL ;-)
CREATE or replace FUNCTION remove_all() RETURNS void AS $$
DECLARE
    rec RECORD;
    cmd text;
BEGIN
    cmd := '';

    FOR rec IN SELECT
            'DROP SEQUENCE ' || quote_ident(n.nspname) || '.'
                || quote_ident(c.relname) || ' CASCADE;' AS name
        FROM
            pg_catalog.pg_class AS c
        LEFT JOIN
            pg_catalog.pg_namespace AS n
        ON
            n.oid = c.relnamespace
        WHERE
            relkind = 'S' AND
            n.nspname NOT IN ('pg_catalog', 'pg_toast') AND
            pg_catalog.pg_table_is_visible(c.oid)
    LOOP
        cmd := cmd || rec.name;
    END LOOP;

    FOR rec IN SELECT
            'DROP TABLE ' || quote_ident(n.nspname) || '.'
                || quote_ident(c.relname) || ' CASCADE;' AS name
        FROM
            pg_catalog.pg_class AS c
        LEFT JOIN
            pg_catalog.pg_namespace AS n
        ON
            n.oid = c.relnamespace WHERE relkind = 'r' AND
            n.nspname NOT IN ('pg_catalog', 'pg_toast') AND
            pg_catalog.pg_table_is_visible(c.oid)
    LOOP
        cmd := cmd || rec.name;
    END LOOP;

    EXECUTE cmd;
    RETURN;
END;
$$ LANGUAGE plpgsql;
-- zavolám funkci co odebere tabulky a sekvence - Mohl bych dropnout celé schéma a znovu jej vytvořit, použíjeme však PLSQL
select remove_all();

CREATE TABLE hrac (
    id_hrac SERIAL NOT NULL,
    jmeno VARCHAR(40) NOT NULL,
    prijmeni VARCHAR(40) NOT NULL,
    prezdivka VARCHAR(40),
    vek INTEGER NOT NULL,
    vekova_skupina VARCHAR(30) NOT NULL,
    id_stat INTEGER NOT NULL,
    mira_popularity VARCHAR(30) NOT NULL,
    id_platforma INTEGER NOT NULL,
    pocet_sledujicich INTEGER NOT NULL
);
ALTER TABLE hrac ADD CONSTRAINT pk_hrac PRIMARY KEY (id_hrac);

CREATE TABLE instagram (
    id_hrac INTEGER NOT NULL,
    pocet_prispevku INTEGER NOT NULL
);
ALTER TABLE instagram ADD CONSTRAINT pk_instagram PRIMARY KEY (id_hrac);

CREATE TABLE listina (
    id_listina SERIAL NOT NULL,
    id_hrac INTEGER NOT NULL,
    id_turnaj INTEGER NOT NULL,
    umisteni INTEGER NOT NULL
);
ALTER TABLE listina ADD CONSTRAINT pk_listina PRIMARY KEY (id_listina);

CREATE TABLE mesto (
    id_mesto SERIAL NOT NULL,
    id_stat INTEGER NOT NULL,
    nazev VARCHAR(40) NOT NULL
);
ALTER TABLE mesto ADD CONSTRAINT pk_mesto PRIMARY KEY (id_mesto);

CREATE TABLE odvetvi (
    id_odvetvi SERIAL NOT NULL,
    nazev VARCHAR(40) NOT NULL
);
ALTER TABLE odvetvi ADD CONSTRAINT pk_odvetvi PRIMARY KEY (id_odvetvi);

CREATE TABLE platforma (
    id_platforma SERIAL NOT NULL,
    nazev VARCHAR(40) NOT NULL
);
ALTER TABLE platforma ADD CONSTRAINT pk_platforma PRIMARY KEY (id_platforma);
ALTER TABLE platforma ADD CONSTRAINT uc_platforma_nazev UNIQUE (nazev);

CREATE TABLE popularita (
    mira_popularity VARCHAR(30) NOT NULL
);
ALTER TABLE popularita ADD CONSTRAINT pk_popularita PRIMARY KEY (mira_popularity);

CREATE TABLE sponzor (
    id_sponzor SERIAL NOT NULL,
    id_odvetvi INTEGER NOT NULL,
    nazev VARCHAR(40) NOT NULL
);
ALTER TABLE sponzor ADD CONSTRAINT pk_sponzor PRIMARY KEY (id_sponzor);

CREATE TABLE stat (
    id_stat SERIAL NOT NULL,
    nazev VARCHAR(40) NOT NULL
);
ALTER TABLE stat ADD CONSTRAINT pk_stat PRIMARY KEY (id_stat);

CREATE TABLE turnaj (
    id_turnaj SERIAL NOT NULL,
    id_mesto INTEGER NOT NULL,
    nazev VARCHAR(80) NOT NULL,
    rocnik INTEGER NOT NULL
);
ALTER TABLE turnaj ADD CONSTRAINT pk_turnaj PRIMARY KEY (id_turnaj);

CREATE TABLE twitch (
    id_hrac INTEGER NOT NULL,
    pocet_hodin INTEGER NOT NULL
);
ALTER TABLE twitch ADD CONSTRAINT pk_twitch PRIMARY KEY (id_hrac);

CREATE TABLE twitter (
    id_hrac INTEGER NOT NULL,
    pocet_tweetu INTEGER NOT NULL
);
ALTER TABLE twitter ADD CONSTRAINT pk_twitter PRIMARY KEY (id_hrac);

CREATE TABLE vekova_kategorie (
    vekova_skupina VARCHAR(30) NOT NULL
);
ALTER TABLE vekova_kategorie ADD CONSTRAINT pk_vekova_kategorie PRIMARY KEY (vekova_skupina);

CREATE TABLE sponzor_hrac (
    id_sponzor INTEGER NOT NULL,
    id_hrac INTEGER NOT NULL
);
ALTER TABLE sponzor_hrac ADD CONSTRAINT pk_sponzor_hrac PRIMARY KEY (id_sponzor, id_hrac);

ALTER TABLE hrac ADD CONSTRAINT fk_hrac_platforma FOREIGN KEY (id_platforma) REFERENCES platforma (id_platforma) ON DELETE CASCADE;
ALTER TABLE hrac ADD CONSTRAINT fk_hrac_popularita FOREIGN KEY (mira_popularity) REFERENCES popularita (mira_popularity) ON DELETE CASCADE;
ALTER TABLE hrac ADD CONSTRAINT fk_hrac_stat FOREIGN KEY (id_stat) REFERENCES stat (id_stat) ON DELETE CASCADE;
ALTER TABLE hrac ADD CONSTRAINT fk_hrac_vekova_kategorie FOREIGN KEY (vekova_skupina) REFERENCES vekova_kategorie (vekova_skupina) ON DELETE CASCADE;

ALTER TABLE instagram ADD CONSTRAINT fk_instagram_hrac FOREIGN KEY (id_hrac) REFERENCES hrac (id_hrac) ON DELETE CASCADE;

ALTER TABLE listina ADD CONSTRAINT fk_listina_hrac FOREIGN KEY (id_hrac) REFERENCES hrac (id_hrac) ON DELETE CASCADE;
ALTER TABLE listina ADD CONSTRAINT fk_listina_turnaj FOREIGN KEY (id_turnaj) REFERENCES turnaj (id_turnaj) ON DELETE CASCADE;

ALTER TABLE mesto ADD CONSTRAINT fk_mesto_stat FOREIGN KEY (id_stat) REFERENCES stat (id_stat) ON DELETE CASCADE;

ALTER TABLE sponzor ADD CONSTRAINT fk_sponzor_odvetvi FOREIGN KEY (id_odvetvi) REFERENCES odvetvi (id_odvetvi) ON DELETE CASCADE;

ALTER TABLE turnaj ADD CONSTRAINT fk_turnaj_mesto FOREIGN KEY (id_mesto) REFERENCES mesto (id_mesto) ON DELETE CASCADE;

ALTER TABLE twitch ADD CONSTRAINT fk_twitch_hrac FOREIGN KEY (id_hrac) REFERENCES hrac (id_hrac) ON DELETE CASCADE;

ALTER TABLE twitter ADD CONSTRAINT fk_twitter_hrac FOREIGN KEY (id_hrac) REFERENCES hrac (id_hrac) ON DELETE CASCADE;

ALTER TABLE sponzor_hrac ADD CONSTRAINT fk_sponzor_hrac_sponzor FOREIGN KEY (id_sponzor) REFERENCES sponzor (id_sponzor) ON DELETE CASCADE;
ALTER TABLE sponzor_hrac ADD CONSTRAINT fk_sponzor_hrac_hrac FOREIGN KEY (id_hrac) REFERENCES hrac (id_hrac) ON DELETE CASCADE;