---
lang: he
dir: rtl
---

# Sprint 01 – PastVoy: מסמך הגשה

| פריט | פרטים |
|---|---|
| שם הפרויקט | **PastVoy – Explore the Past. Experience History.** |
| קורס | פיתוח אפליקציות מובייל חכמות עם AI |
| מרצה / מתרגל | ד״ר עדנאן אגבאריה / חאלד זועבי |
| חברי הצוות | **האדי עמאשה (Hady Amasha)**, **רים עבאס (Reem Abbas)** |
| מאגר GitHub (ציבורי) | https://github.com/hady1012/pastvoy |
| ענף ראשי | `main` |
| טכנולוגיה | Flutter / Dart, ‏Material 3, ‏SharedPreferences, ‏GitHub Actions |

## חלוקת הפיצ'רים ותחומי האחריות

| # | פיצ'ר | אחראי/ת אפיון ופיתוח | מסמך PRD | תיקיית קוד |
|---|---|---|---|---|
| H1 | יעדים שמורים וגישה אופליין | האדי עמאשה | `H1-saved-destinations` | `features/discover` |
| H2 | מסך הגדרות ונגישות (שפה, גודל טקסט, הפחתת תנועה) | האדי עמאשה | `H2-settings` | `features/settings` |
| H3 | חידון היסטורי ליעד ושמירת שיא | האדי עמאשה | `H3-historical-quiz` | `features/quiz` |
| R1 | מסכי היכרות בהפעלה ראשונה | רים עבאס | `R1-onboarding` | `features/onboarding` |
| R2 | יומן הערות ביקור אישי | רים עבאס | `R2-visit-notes` | `features/visit_notes` |
| R3 | יעדים שנצפו לאחרונה | רים עבאס | `R3-recently-viewed` | `features/recently_viewed` |

## תחומי אחריות נוספים

| חבר/ת צוות | אחריות |
|---|---|
| האדי עמאשה | ארכיטקטורת Flutter, שכבת האחסון המשותפת (`KeyValueStore`), אינטגרציה, CI ובדיקות |
| רים עבאס | חוויית המשתמש של אזור "המסע שלכם" במסך הבית, תוכן מסכי ההיכרות ובדיקות הזרימות שלה |

## אימות

- כל פיצ'ר כולל בדיקות יחידה ובדיקות Widget בתיקייה `apps/flutter_mobile/test`.
- GitHub Actions מריץ על כל push ל-`main` את הבדיקות הבאות: עיצוב קוד, `flutter analyze`, כל הבדיקות, ובניית APK לאנדרואיד.
- הוראות הרצה נמצאות בקובץ `README.md` בשורש המאגר.
- התרומה האישית של כל חבר צוות ניתנת לזיהוי בהיסטוריית ה-Commits.
