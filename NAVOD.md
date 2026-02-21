# 📅 Rozvrh — Návod na nasazení

Celé zdarma, zabere ~15 minut.

---

## Krok 1 — Supabase (databáze + přihlášení)

1. Jdi na **https://supabase.com** → klikni **Start your project** → přihlas se přes GitHub

2. Klikni **New project** → vyplň:
   - Name: `rozvrh`
   - Database Password: zvol si silné heslo (zapiš si ho)
   - Region: `Central EU (Frankfurt)` — nejblíž CZ

3. Počkej ~2 minuty než se projekt vytvoří

4. Jdi do **SQL Editor** (levý panel, ikonka databáze) → klikni **New query**

5. Zkopíruj celý obsah souboru `schema.sql` a klikni **Run** — uvidíš "Success"

6. Jdi do **Project Settings** → **API** a zkopíruj si:
   - **Project URL** (vypadá jako `https://xxxxx.supabase.co`)
   - **anon public** klíč (dlouhý řetězec)

---

## Krok 2 — Vlož klíče do aplikace

1. Otevři soubor `public/index.html` v textovém editoru (Poznámkový blok, VS Code…)

2. Najdi tyto dva řádky (jsou hned na začátku `<script>`):
   ```
   const SUPABASE_URL = window.ENV_SUPABASE_URL || 'DOPLŇ_SUPABASE_URL';
   const SUPABASE_ANON_KEY = window.ENV_SUPABASE_ANON_KEY || 'DOPLŇ_SUPABASE_ANON_KEY';
   ```

3. Nahraď `DOPLŇ_SUPABASE_URL` svou URL a `DOPLŇ_SUPABASE_ANON_KEY` svým klíčem:
   ```
   const SUPABASE_URL = 'https://xxxxx.supabase.co';
   const SUPABASE_ANON_KEY = 'eyJhbGc...';
   ```

4. Ulož soubor

---

## Krok 3 — GitHub (nutné pro Vercel)

1. Jdi na **https://github.com** → přihlas se (nebo si založ účet, je zdarma)

2. Klikni **+** → **New repository** → pojmenuj ho `rozvrh` → klikni **Create repository**

3. Na svém počítači:
   - Stáhni si **GitHub Desktop**: https://desktop.github.com (nebo použij git v terminálu)
   - Přidej složku `rozvrh-app` jako nový repozitář
   - Commit + Push do GitHubu

---

## Krok 4 — Vercel (hosting)

1. Jdi na **https://vercel.com** → přihlas se přes GitHub

2. Klikni **Add New Project** → vyber svůj repozitář `rozvrh`

3. Ve **Framework Preset** zvol **Other**

4. **Root Directory** nastav na `public`

5. Klikni **Deploy** — za ~1 minutu máš URL jako `rozvrh.vercel.app`

---

## Hotovo! 🎉

Tvoje aplikace běží na:
- `https://rozvrh.vercel.app` (nebo podobná URL)

### Co funguje:
- ✅ Registrace a přihlášení emailem
- ✅ Data uložená v cloudu (Supabase)
- ✅ Přístup z PC i telefonu
- ✅ Každý uživatel vidí jen své události
- ✅ HTTPS automaticky

---

## Volitelné — vlastní doména

Pokud máš vlastní doménu (např. `rozvrh.cz`):
1. V Vercelu jdi do projektu → **Settings** → **Domains**
2. Přidej svou doménu a nastav DNS záznamy dle instrukcí

---

## Problémy?

**"Invalid API key"** → zkontroluj že jsi správně vložil klíče v kroku 2

**"relation events does not exist"** → spusť SQL z `schema.sql` znovu v Supabase

**Prázdná stránka** → zkontroluj v Vercelu logy pod **Deployments**
