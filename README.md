# Data Engineering layihəsi: Git vasitəsilə layihənin idarə edilməsi

## Layihənin məqsədi
Satış məlumatlarının Python, Pandas və NumPy ilə emalı, PostgreSQL-də saxlanması və analitik SQL sorğuları ilə təhlili. Git layihənin versiyalarını idarə etmək üçün istifadə olunur.

## Dataset
`data/sales_dataset_raw.csv` faylında 6 002 sətir var (6 000 ilkin sifariş və təkrarlanan 2 sətir). Təlim məqsədilə bəzi boş və etibarsız dəyərlər əlavə edilib. Təmizləmə nəticəsində dublikatlar və etibarsız miqdar/qiymət sətirləri çıxarılır. Dataset sintetikdir; real müştəri məlumatı ehtiva etmir.

## Quraşdırma
```bash
python -m venv .venv
# Windows: .venv\\Scripts\\activate
# macOS/Linux: source .venv/bin/activate
pip install -r requirements.txt
```

## İcra
```bash
python src/pipeline.py
python src/visualize.py
```
Əvvəlcə `pipeline.py` işlədilməlidir; o, təmizlənmiş CSV yaradır. Sonra vizuallaşdırma skripti 3 qrafiki `reports/` qovluğuna yazır.

## PostgreSQL
1. PostgreSQL-də `sales_db` adlı baza yaradın.
2. `sql/analytics.sql` faylındakı cədvəl skriptini icra edin.
3. `data/sales_dataset_clean.csv` faylını `\copy` əmri ilə `sales` cədvəlinə yükləyin.
4. Analitik sorğuları icra edin.

## Git əməliyyatları
Layihə tarixçəsində 15 commit üçün nümunə plan `docs/git_workflow.md` faylındadır. Branch, merge və merge conflict addımları da həmin faylda izah edilir.

## Qovluq strukturu
- `data/` — xam və təmizlənmiş dataset
- `src/` — Python emal və vizuallaşdırma kodları
- `sql/` — PostgreSQL cədvəli və analitik sorğular
- `reports/` — qrafiklər və nəticələr
- `docs/` — Git iş axını
- `requirements.txt` — asılılıqlar

## Layihə statusu
Feature branch-də vizuallaşdırma və hesabat modulları tamamlandı.
