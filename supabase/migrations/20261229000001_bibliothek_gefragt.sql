-- v1.5: Beleg für große Nachfrage je Vorlage („Viel gesucht“ in Entdecken)
--
-- Voraussetzung: 20261226000002 ist eingespielt. Ältere App-Versionen ignorieren die Spalte.

alter table public.routine_templates add column if not exists trend text;
