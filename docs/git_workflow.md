# Git iş axını və 15 commit planı

## Repository-nin yaradılması
```bash
git init
git branch -M main
git add README.md
git commit -m "1. Layihə README faylı əlavə edildi"
```

## 15 commit üçün ardıcıllıq
Aşağıdakı mesajlar layihə hazırlanarkən mərhələli şəkildə istifadə oluna bilər:
1. Layihə README faylı əlavə edildi
2. İlkin dataset əlavə edildi
3. Python asılılıqları əlavə edildi
4. Dataset yükləmə funksiyası yaradıldı
5. Məlumatların təmizlənməsi əlavə edildi
6. NumPy statistik hesablamaları əlavə edildi
7. Təmiz dataset ixracı əlavə edildi
8. PostgreSQL cədvəl sxemi yaradıldı
9. Analitik SQL sorğuları əlavə edildi
10. Aylıq satış qrafiki yaradıldı
11. Kateqoriya qrafiki yaradıldı
12. Şəhərlər üzrə qrafik yaradıldı
13. Git branch təlimatı əlavə edildi
14. README genişləndirildi
15. Yekun hesabat əlavə edildi

Hər mərhələdə uyğun faylı dəyişdikdən sonra:
```bash
git add .
git commit -m "Mərhələnin təsviri"
```

## Branch və merge nümunəsi
```bash
git switch -c feature/visualization
# src/visualize.py faylında dəyişiklik edin
git add src/visualize.py
git commit -m "Vizual təhlil əlavə edildi"
git switch main
git merge feature/visualization
```

## Merge conflict-in nümayişi
1. `main` branch-də README.md faylının eyni sətrini dəyişin və commit edin.
2. `feature/docs-update` branch yaradın və həmin sətri başqa mətnlə dəyişin.
3. Hər iki branch-də dəyişiklikləri commit edin.
4. `main`-ə qayıdıb `git merge feature/docs-update` icra edin.
5. Git konflikt olduğunu bildirəcək. README.md daxilindəki `<<<<<<<`, `=======`, `>>>>>>>` işarələrini nəzərdən keçirib saxlanılacaq mətni seçin.
6. İşarələri silin, faylı yadda saxlayın, sonra:
```bash
git add README.md
git commit -m "README merge conflict həll edildi"
```
Qeyd: konflikt yalnız eyni faylın eyni hissəsi fərqli dəyişdirildikdə yaranır. Bu, təlim məqsədli nümayişdir.

## Təqdimat qeydi
Müdafiə zamanı commit tarixçəsi və branch qrafiki nümayiş etdirilə bilər.
