#!/usr/bin/env python3
"""Erzeugt aus content/bibliothek.txt eine SQL-Migration für die Routinen-Bibliothek.

Aufruf: python3 scripts/gen-bibliothek.py content/bibliothek.txt supabase/migrations/<datei>.sql
Die Migration ist idempotent: Vorlagen werden per slug aktualisiert, ihre Schritte neu geschrieben,
Vorlagen, die nicht mehr in der Datei stehen, werden entfernt (übernommene Routinen bleiben erhalten).
Die Qualitätsregeln (content/REDAKTION.md) prüft src/lib/bibliothek.test.ts.

Fällige Vorlagen anzeigen: python3 scripts/gen-bibliothek.py --faellig content/bibliothek.txt
"""
import hashlib
import json
import sys
from datetime import date

VALID_REC = {'daily', 'weekly', 'none'}
VALID_DIFF = {'easy', 'medium', 'hard'}
EXTRA = {'passt', 'warum', 'kurz', 'quelle', 'erfahrung', 'stand', 'gefragt'}
# Nach so vielen Monaten wird eine Vorlage erneut geprüft. Fristen und Beträge ändern sich schneller.
REVIEW_MONTHS = {'Finanzen': 6}


def q(s):
    return "'" + s.replace("'", "''") + "'"


def arr(days):
    return "'{" + ",".join(str(d) for d in days) + "}'"


def parse_rec(s):
    s = s.strip()
    if s.startswith('weekly:'):
        days = [int(x) for x in s.split(':', 1)[1].split(',')]
        assert all(1 <= d <= 7 for d in days), s
        return 'weekly', days
    assert s in VALID_REC, s
    return s, []


def parse(path):
    items, cur = [], None
    for n, raw in enumerate(open(path, encoding='utf-8'), 1):
        line = raw.rstrip('\n')
        if not line.strip() or line.startswith('#') or line.startswith('A '):
            continue
        if line[:2] in ('R ', 'P '):
            parts = [p.strip() for p in line[2:].split('|')]
            assert len(parts) == 8, f'Zeile {n}: 8 Felder erwartet'
            slug, title, area, goal, rec, diff, icon, desc = parts
            cur = {'kind': 'routine' if line[0] == 'R' else 'pack', 'slug': slug, 'title': title, 'area': area,
                   'goal': goal, 'icon': icon, 'desc': desc, 'steps': [], 'sources': []}
            if cur['kind'] == 'routine':
                cur['rec'], cur['days'] = parse_rec(rec)
                assert diff in VALID_DIFF, f'Zeile {n}'
                cur['diff'] = diff
            items.append(cur)
        elif line.startswith('! '):
            key, _, value = line[2:].partition(':')
            key, value = key.strip(), value.strip()
            assert cur and not cur['steps'] and key in EXTRA and value, f'Zeile {n}: unbekannte Zusatzzeile'
            if key == 'quelle':
                label, _, url = value.partition('|')
                cur['sources'].append({'label': label.strip(), 'url': url.strip()})
            else:
                assert key not in cur, f'Zeile {n}: {key} doppelt'
                cur[key] = value
        elif line.startswith('- '):
            assert cur, f'Zeile {n}: Schritt ohne Vorlage'
            parts = [p.strip() for p in line[2:].split('|')]
            if cur['kind'] == 'routine':
                assert len(parts) == 3, f'Zeile {n}'
                sec = parts[2] or '0'
                est = int(sec[1:]) if sec.startswith('~') else 0
                cur['steps'].append({'title': parts[0], 'text': parts[1], 'sec': 0 if est else int(sec), 'est': est})
            else:
                assert len(parts) == 5, f'Zeile {n}'
                title, diff, rec, days, text = parts
                assert diff in VALID_DIFF and rec in VALID_REC, f'Zeile {n}'
                d = [int(x) for x in days.split(',')] if days else []
                assert (rec == 'weekly') == bool(d), f'Zeile {n}: weekly braucht Wochentage'
                cur['steps'].append({'title': title, 'text': text, 'diff': diff, 'rec': rec, 'days': d})
        else:
            raise SystemExit(f'Zeile {n}: unbekanntes Format')
    slugs = [i['slug'] for i in items]
    assert len(slugs) == len(set(slugs)), 'doppelter slug'
    for i in items:
        assert i['steps'], f"{i['slug']} hat keine Schritte"
    return items


def minutes(r):
    # Schritte ohne Timer zählen mit ihrer Schätzung, sonst mit 40 Sekunden
    total = sum(s['sec'] or s['est'] or 40 for s in r['steps'])
    return max(1, round(total / 60))


def due(src):
    today = date.today()
    for i in parse(src):
        d = date.fromisoformat(i['stand'])
        if (today.year - d.year) * 12 + today.month - d.month >= REVIEW_MONTHS.get(i['area'], 12):
            print(f"{i['stand']}  {i['area']:<18}{i['title']}")


def main(src, dst):
    items = parse(src)
    opt = lambda i, k: q(i[k]) if i.get(k) else 'null'
    digest = hashlib.sha256(open(src, 'rb').read()).hexdigest()[:16]
    out = ['-- Erzeugt von scripts/gen-bibliothek.py aus content/bibliothek.txt. Nicht von Hand ändern.',
           f'-- {sum(i["kind"] == "routine" for i in items)} Routinen, {sum(i["kind"] == "pack" for i in items)} Pakete',
           f'-- Quelle: {digest}', '']
    out.append('delete from public.routine_templates where slug not in (' + ', '.join(q(i['slug']) for i in items) + ');')
    out.append('')
    for n, i in enumerate(items, 1):
        if i['kind'] == 'routine':
            rec, days, diff, dur = q(i['rec']), arr(i['days']), q(i['diff']), str(minutes(i))
        else:
            rec, days, diff, dur = "'none'", "'{}'", "'medium'", 'null'
        out.append(
            'insert into public.routine_templates (slug, kind, title, description, icon, suggested_category, goal, recurrence, weekdays, difficulty, duration_min, sort_order, fit, why, short_version, sources, basis, checked_on, trend) values ('
            + ', '.join([q(i['slug']), q(i['kind']), q(i['title']), q(i['desc']), q(i['icon']), q(i['area']), q(i['goal']),
                         rec + '::public.recurrence', days + '::smallint[]', diff + '::public.difficulty', dur, str(n), opt(i, 'passt'), opt(i, 'warum'), opt(i, 'kurz'), q(json.dumps(i['sources'], ensure_ascii=False)) + '::jsonb', opt(i, 'erfahrung'), opt(i, 'stand') + '::date', opt(i, 'gefragt')])
            + ')\n  on conflict (slug) do update set kind = excluded.kind, title = excluded.title, description = excluded.description, '
            'icon = excluded.icon, suggested_category = excluded.suggested_category, goal = excluded.goal, recurrence = excluded.recurrence, '
            'weekdays = excluded.weekdays, difficulty = excluded.difficulty, duration_min = excluded.duration_min, sort_order = excluded.sort_order, '
            'fit = excluded.fit, why = excluded.why, short_version = excluded.short_version, sources = excluded.sources, basis = excluded.basis, checked_on = excluded.checked_on, trend = excluded.trend;')
        out.append(f"delete from public.routine_template_items where template_id = (select id from public.routine_templates where slug = {q(i['slug'])});")
        rows = []
        for k, s in enumerate(i['steps'], 1):
            if i['kind'] == 'routine':
                rows.append(f"({q(s['title'])}, {q(s['text'])}, {s['sec'] or 'null'}, {s['est'] or 'null'}, 'easy', 'none', '{{}}', {k})")
            else:
                rows.append(f"({q(s['title'])}, {q(s['text'])}, null, null, {q(s['diff'])}, {q(s['rec'])}, {arr(s['days'])}, {k})")
        out.append('insert into public.routine_template_items (template_id, title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)\n'
                   f"select t.id, v.title, v.instruction::text, v.duration_sec::integer, v.estimate_sec::integer, v.difficulty::public.difficulty, v.recurrence::public.recurrence, v.weekdays::smallint[], v.sort_order\n"
                   f"from public.routine_templates t, (values\n  " + ',\n  '.join(rows) + '\n'
                   ') as v(title, instruction, duration_sec, estimate_sec, difficulty, recurrence, weekdays, sort_order)\n'
                   f"where t.slug = {q(i['slug'])};")
        out.append('')
    out += ['-- Bereits übernommene Routinen: geschätzte Dauer nachtragen',
            'update public.routine_steps s set estimate_sec = i.estimate_sec',
            'from public.routines r join public.routine_template_items i on i.template_id = r.template_id',
            'where s.routine_id = r.id and i.title = s.title and s.duration_sec is null and i.estimate_sec is not null;', '']
    open(dst, 'w', encoding='utf-8').write('\n'.join(out))
    print(f'{len(items)} Vorlagen -> {dst}')


if __name__ == '__main__':
    if sys.argv[1] == '--faellig':
        due(sys.argv[2])
    else:
        main(*sys.argv[1:3])
