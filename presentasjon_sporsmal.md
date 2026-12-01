# Spørsmål vi kan få etter presentasjonen

BIN315 · fredag 4. desember 2026 · Kachina & Charlene

⭐ = mest sannsynlig

**Slik øver dere:**
- Den ene leser **spørsmålet** høyt.
- Den andre svarer **uten å se på svaret**.
- Sjekk svaret etterpå, og bytt roller.

---

## 1. Data

### Hvorfor fusiform gyrus?
- Datasettet er fra dette området.
- Det er viktig for å **gjenkjenne ansikter og objekter**.
- Ribeiro-dos-Santos knytter det til **mild kognitiv svikt**.

### ⭐ Hvorfor skiller ikke PCA AD og kontroller tydelig?
- Genuttrykket varierer av **mange grunner**, for eksempel person, alder og celletyper.
- Sykdomseffekten er **liten** i forhold.
- Derfor testet vi **modulene direkte** mot diagnose og Braak.

---

## 2. WGCNA

### ⭐ Hvorfor WGCNA og ikke bare DESeq2?
- Vi tester **20 moduler** i stedet for **21 000 gener**.
- Det gir **færre tester**.
- En modul viser gener som **jobber sammen**.

### ⭐ Hva er en eigengene?
- Den **første prinsipalkomponenten** av genene i modulen.
- **Ett tall per prøve** som oppsummerer hele modulen.

### Power 20, er ikke det høyt?
- Vi valgte den **laveste power** som ga R² ≥ 0,80 (skalafri tilpasning).
- For **signerte** nettverk regnes power under 30 som akseptabelt.
- *(Dette bygger på WGCNA-forfatternes anbefaling. Spør læreren hvis dere vil være helt sikre.)*

### Hvorfor signert nettverk?
- Gener som går **motsatt vei** havner ikke i samme modul.
- En modul = gener som går **opp eller ned sammen**.

### Hva er grey?
- **3 216 gener** som ikke passet i noen modul.
- De ble **ikke testet**.

### Hvorfor ulike moduler på to datamaskiner?
- Vi testet og så at det henger sammen med **prosessortypen** (Intel eller Apple).
- Vi **lagret én inndeling** og brukte den i **alle** analysene.

---

## 3. Statistikk

### ⭐ Hvorfor en felles modell?
- Diagnose og Braak **henger tett sammen**: alle **125 prøver i Braak V–VI** er AD.
- Den felles modellen tester hver av dem **når vi tar hensyn til den andre**.
- Vi justerte også for **alder og kjønn**.

### ⭐ Betyr «bare Braak» at magenta er spesifikk for tau?
- **Nei.**
- At noe er signifikant for én variabel og ikke den andre, **beviser ikke** at sammenhengene er ulike.
- Vi har også **få prøver** der diagnose og Braak skiller seg.

### Hvorfor FDR?
- Vi gjør **mange tester**.
- Benjamini–Hochberg kontrollerer andelen **falske funn**.

---

## 4. Biologi

### ⭐ Kan endringene skyldes færre nerveceller?
- **Ja, det kan vi ikke utelukke.**
- Bulk RNA-seq **blander alle celletyper**.
- **Brown** (synapse) kan vise **tap av nevroner**.
- **Magenta** (myelin) kan vise **endret andel oligodendrocytter**.

### Hvorfor bare fire moduler?
De viser **fire ulike mønstre**:
- **Pink**: sterkest positiv
- **Brown**: sterkest negativ
- **Magenta**: bare Braak
- **Green**: bare diagnose

### Hvorfor andre hub-gener enn Ribeiro-dos-Santos?
- De brukte **annen forbehandling**.
- De brukte en **eldre versjon av referansegenomet**.

---

## 5. Videre arbeid

### ⭐ Hva ville dere gjort videre?
1. Teste funnene i et **annet datasett**.
2. Beregne **celletypeandeler** i prøvene.
3. Teste **formelt** om sammenhengene med diagnose og Braak er ulike sterke.

---

## 💡 Tips
- Svarer dere «**det vet vi ikke**», legg til **hvordan man kunne funnet ut av det**.
- Øv på **⭐-spørsmålene** først.
- Hold svarene **korte**: 1–3 setninger holder.
