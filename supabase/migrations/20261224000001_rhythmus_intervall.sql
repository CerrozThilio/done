-- v1.0, Teil 1: neuer Rhythmus „alle X Tage/Wochen/Monate“
-- Eigene Datei, weil Postgres einen neuen Enum-Wert erst nach dem Commit benutzen lässt.
alter type public.recurrence add value if not exists 'interval';
