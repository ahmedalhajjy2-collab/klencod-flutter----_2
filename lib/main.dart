<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>الذوق الرفيع | موسوعة المطبخ الموصلي الأصيل</title>

  <!-- خطوط عربية تراثية وعصرية مع بدائل نظامية تعمل دون إنترنت -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Amiri:wght@400;700&family=Cairo:wght@400;600;700;800&display=swap" rel="stylesheet" />

  <style>
    /* =====================================================================
       1. المتغيرات اللونية والهوية البصرية الموصلية (Design Tokens)
    ====================================================================== */
    :root {
      --bg-sandstone: #FAF6F0;
      --bg-sandstone-alt: #F2EAE0;
      --bg-card: #FFFFFF;
      --border-heritage: #E2D4C0;
      --olive-deep: #263228;
      --olive-dark: #1A231C;
      --olive-light: #354638;
      --terracotta: #A8432A;
      --terracotta-dark: #8A341F;
      --terracotta-soft: rgba(168, 67, 42, 0.12);
      --gold-antique: #C8963E;
      --gold-light: #DDA94E;
      --gold-soft: #F7EEDB;
      --text-main: #222B24;
      --text-muted: #5A665D;
      --shadow-sm: 0 4px 14px rgba(38, 50, 40, 0.06);
      --shadow-md: 0 12px 28px -8px rgba(38, 50, 40, 0.12);
      --shadow-hover: 0 18px 36px -10px rgba(168, 67, 42, 0.18);
      --radius-sm: 10px;
      --radius-md: 14px;
      --radius-lg: 22px;
      --radius-full: 9999px;
      --font-heading: 'Amiri', 'Traditional Arabic', 'Times New Roman', serif;
      --font-body: 'Cairo', 'Segoe UI', 'Tahoma', 'Geeza Pro', 'Noto Sans Arabic', sans-serif;
    }

    /* =====================================================================
       2. التهيئة العامة والخطوط (Reset & Base Typography)
    ====================================================================== */
    *, *::before, *::after {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    html {
      scroll-behavior: smooth;
      overflow-x: hidden;
    }

    body {
      background-color: var(--bg-sandstone);
      color: var(--text-main);
      font-family: var(--font-body);
      line-height: 1.65;
      overflow-x: hidden;
      -webkit-font-smoothing: antialiased;
    }

    h1, h2, h3, h4, .font-heritage {
      font-family: var(--font-heading);
      line-height: 1.3;
    }

    button, input, select {
      font-family: inherit;
    }

    button {
      cursor: pointer;
      border: none;
      background: none;
    }

    /* شريط التمرير المخصص */
    ::-webkit-scrollbar {
      width: 8px;
      height: 8px;
    }
    ::-webkit-scrollbar-track {
      background: var(--bg-sandstone-alt);
    }
    ::-webkit-scrollbar-thumb {
      background: var(--gold-antique);
      border-radius: var(--radius-full);
    }
    ::-webkit-scrollbar-thumb:hover {
      background: var(--terracotta);
    }

    .container {
      width: 100%;
      max-width: 1240px;
      margin: 0 auto;
      padding: 0 16px;
    }

    @media (min-width: 640px) {
      .container {
        padding: 0 24px;
      }
    }

    /* =====================================================================
       3. الشريط العلوي الثابت (Header & Brand Identity)
    ====================================================================== */
    .site-header {
      position: sticky;
      top: 0;
      z-index: 40;
      background-color: rgba(38, 50, 40, 0.97);
      color: var(--bg-sandstone);
      border-bottom: 3px solid var(--gold-antique);
      box-shadow: 0 4px 20px rgba(0, 0, 0, 0.16);
      backdrop-filter: blur(8px);
    }

    .header-inner {
      display: flex;
      align-items: center;
      justify-content: space-between;
      min-height: 76px;
      gap: 12px;
      padding: 8px 0;
    }

    .brand-link {
      display: flex;
      align-items: center;
      gap: 12px;
      text-decoration: none;
      color: inherit;
    }

    .brand-emblem {
      width: 48px;
      height: 48px;
      border-radius: var(--radius-md);
      background-color: var(--olive-dark);
      border: 2px solid var(--gold-antique);
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
      transition: transform 0.25s ease;
    }

    .brand-link:hover .brand-emblem {
      transform: scale(1.05);
    }

    .brand-title-row {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .brand-title {
      font-size: 1.75rem;
      font-weight: 700;
      color: var(--gold-light);
      letter-spacing: 0.3px;
    }

    .brand-tag {
      font-size: 0.72rem;
      font-weight: 700;
      padding: 2px 10px;
      border-radius: var(--radius-full);
      background-color: rgba(200, 150, 62, 0.18);
      color: var(--gold-light);
      border: 1px solid rgba(200, 150, 62, 0.45);
    }

    .brand-subtitle {
      font-size: 0.76rem;
      color: rgba(250, 246, 240, 0.78);
    }

    @media (max-width: 520px) {
      .brand-tag, .brand-subtitle {
        display: none;
      }
      .brand-title {
        font-size: 1.5rem;
      }
    }

    .header-actions {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .header-btn {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      padding: 9px 14px;
      border-radius: var(--radius-md);
      font-size: 0.84rem;
      font-weight: 700;
      transition: all 0.2s ease;
      min-height: 42px;
    }

    .header-btn:active {
      transform: scale(0.97);
    }

    .btn-fav-header {
      background-color: var(--olive-light);
      color: var(--bg-sandstone);
      border: 1px solid rgba(250, 246, 240, 0.18);
    }

    .btn-fav-header:hover {
      background-color: #425746;
    }

    .btn-fav-header.active {
      background-color: var(--terracotta);
      border-color: var(--terracotta);
      color: #FFFFFF;
    }

    .btn-sofra-header {
      background-color: var(--gold-antique);
      color: var(--olive-dark);
      border: 1px solid var(--gold-light);
      box-shadow: 0 4px 12px rgba(200, 150, 62, 0.28);
    }

    .btn-sofra-header:hover {
      background-color: var(--gold-light);
    }

    .badge-pill {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      min-width: 22px;
      height: 22px;
      padding: 0 6px;
      border-radius: var(--radius-full);
      font-size: 0.75rem;
      font-weight: 800;
    }

    .btn-fav-header .badge-pill {
      background-color: rgba(255, 255, 255, 0.16);
      color: #FFFFFF;
    }

    .btn-sofra-header .badge-pill {
      background-color: var(--olive-deep);
      color: var(--gold-light);
    }

    @media (max-width: 440px) {
      .header-btn-text {
        display: none;
      }
      .header-btn {
        padding: 8px 10px;
      }
    }

    /* =====================================================================
       4. القسم الترحيبي ولوحة البحث الذكية (Hero & Search Panel)
    ====================================================================== */
    .hero-section {
      position: relative;
      background: linear-gradient(180deg, #EFE5D6 0%, var(--bg-sandstone) 100%);
      border-bottom: 1px solid var(--border-heritage);
      padding: 32px 0 36px;
    }

    .hero-pattern {
      position: absolute;
      inset: 0;
      opacity: 0.05;
      pointer-events: none;
      background-image:
        radial-gradient(var(--olive-deep) 1px, transparent 1px),
        radial-gradient(var(--terracotta) 1px, transparent 1px);
      background-size: 28px 28px;
      background-position: 0 0, 14px 14px;
    }

    .hero-grid {
      position: relative;
      display: grid;
      grid-template-columns: 1fr;
      gap: 24px;
      align-items: center;
    }

    @media (min-width: 960px) {
      .hero-grid {
        grid-template-columns: 1.25fr 0.95fr;
        gap: 36px;
      }
    }

    .hero-badge {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      background-color: var(--bg-card);
      border: 1px solid var(--gold-antique);
      padding: 5px 14px;
      border-radius: var(--radius-full);
      font-size: 0.78rem;
      font-weight: 700;
      color: var(--olive-deep);
      margin-bottom: 12px;
      box-shadow: var(--shadow-sm);
    }

    .hero-dot {
      width: 8px;
      height: 8px;
      border-radius: 50%;
      background-color: var(--terracotta);
    }

    .hero-title {
      font-size: 2rem;
      font-weight: 700;
      color: var(--olive-deep);
      margin-bottom: 10px;
    }

    @media (min-width: 640px) {
      .hero-title {
        font-size: 2.65rem;
      }
    }

    .hero-title span {
      display: block;
      color: var(--terracotta);
      font-size: 1.55rem;
      margin-top: 4px;
    }

    @media (min-width: 640px) {
      .hero-title span {
        font-size: 2rem;
      }
    }

    .hero-desc {
      color: var(--text-muted);
      font-size: 0.94rem;
      max-width: 600px;
      margin-bottom: 18px;
    }

    .hero-stats {
      display: flex;
      flex-wrap: wrap;
      gap: 10px;
    }

    .stat-chip {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      background-color: var(--bg-card);
      border: 1px solid var(--border-heritage);
      padding: 7px 14px;
      border-radius: var(--radius-md);
      font-size: 0.8rem;
      font-weight: 700;
      color: var(--olive-deep);
      box-shadow: var(--shadow-sm);
    }

    .stat-dot {
      width: 9px;
      height: 9px;
      border-radius: 50%;
    }

    /* صندوق البحث والتصفية */
    .search-box-card {
      background-color: var(--bg-card);
      border: 1px solid var(--border-heritage);
      border-top: 4px solid var(--terracotta);
      border-radius: var(--radius-lg);
      padding: 20px;
      box-shadow: var(--shadow-md);
    }

    .search-box-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 12px;
    }

    .search-box-title {
      display: flex;
      align-items: center;
      gap: 8px;
      font-size: 1.25rem;
      font-weight: 700;
      color: var(--olive-deep);
    }

    .btn-reset-link {
      font-size: 0.78rem;
      font-weight: 700;
      color: var(--terracotta);
      text-decoration: underline;
    }

    .search-input-wrap {
      position: relative;
      margin-bottom: 12px;
    }

    .search-input {
      width: 100%;
      padding: 12px 14px 12px 38px;
      border-radius: var(--radius-md);
      border: 1.5px solid var(--border-heritage);
      background-color: var(--bg-sandstone);
      color: var(--text-main);
      font-size: 0.88rem;
      transition: border-color 0.2s, box-shadow 0.2s;
    }

    .search-input:focus {
      outline: none;
      border-color: var(--gold-antique);
      box-shadow: 0 0 0 3px rgba(200, 150, 62, 0.2);
      background-color: #FFFFFF;
    }

    .btn-clear-search {
      position: absolute;
      left: 10px;
      top: 50%;
      transform: translateY(-50%);
      width: 26px;
      height: 26px;
      border-radius: 50%;
      display: flex;
      align-items: center;
      justify-content: center;
      color: var(--text-muted);
      background-color: rgba(0, 0, 0, 0.05);
    }

    .btn-clear-search:hover {
      color: var(--terracotta);
      background-color: var(--terracotta-soft);
    }

    .hidden {
      display: none !important;
    }

    .filter-row {
      display: grid;
      grid-template-columns: 1fr;
      gap: 10px;
    }

    @media (min-width: 480px) {
      .filter-row {
        grid-template-columns: 1fr 1fr;
      }
    }

    .filter-group label {
      display: block;
      font-size: 0.75rem;
      font-weight: 700;
      color: var(--text-muted);
      margin-bottom: 4px;
    }

    .filter-select {
      width: 100%;
      padding: 9px 10px;
      border-radius: var(--radius-sm);
      border: 1px solid var(--border-heritage);
      background-color: var(--bg-sandstone);
      color: var(--olive-deep);
      font-size: 0.8rem;
      font-weight: 700;
    }

    .filter-select:focus {
      outline: none;
      border-color: var(--gold-antique);
    }

    /* =====================================================================
       5. شريط الأقسام التفاعلي (Category Tabs Bar)
    ====================================================================== */
    .category-nav {
      position: sticky;
      top: 76px;
      z-index: 30;
      background-color: rgba(250, 246, 240, 0.96);
      backdrop-filter: blur(8px);
      border-bottom: 1px solid var(--border-heritage);
      padding: 12px 0;
    }

    .category-tabs-scroll {
      display: flex;
      align-items: center;
      gap: 8px;
      overflow-x: auto;
      padding-bottom: 2px;
      scrollbar-width: none;
      -ms-overflow-style: none;
    }

    .category-tabs-scroll::-webkit-scrollbar {
      display: none;
    }

    .cat-tab {
      display: inline-flex;
      align-items: center;
      gap: 7px;
      padding: 9px 15px;
      border-radius: var(--radius-md);
      background-color: var(--bg-card);
      color: var(--olive-deep);
      border: 1px solid var(--border-heritage);
      font-size: 0.82rem;
      font-weight: 700;
      white-space: nowrap;
      transition: all 0.2s ease;
      min-height: 40px;
    }

    .cat-tab:hover {
      background-color: var(--bg-sandstone-alt);
      border-color: var(--gold-antique);
    }

    .cat-tab.active {
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      border-color: var(--olive-deep);
      box-shadow: var(--shadow-sm);
    }

    .cat-tab-count {
      font-size: 0.72rem;
      padding: 1px 7px;
      border-radius: var(--radius-full);
      background-color: var(--bg-sandstone);
      color: var(--text-muted);
    }

    .cat-tab.active .cat-tab-count {
      background-color: rgba(200, 150, 62, 0.25);
      color: var(--gold-light);
    }

    /* =====================================================================
       6. شبكة عرض الوصفات والبطاقات (Recipe Grid & Heritage Cards)
    ====================================================================== */
    .main-content {
      padding: 28px 0 48px;
    }

    .results-toolbar {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 12px;
      margin-bottom: 22px;
    }

    .section-heading {
      font-size: 1.75rem;
      font-weight: 700;
      color: var(--olive-deep);
    }

    .results-sub {
      font-size: 0.82rem;
      color: var(--text-muted);
    }

    .sort-wrap {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .sort-label {
      font-size: 0.78rem;
      font-weight: 700;
      color: var(--text-muted);
    }

    .recipes-grid {
      display: grid;
      grid-template-columns: 1fr;
      gap: 22px;
    }

    @media (min-width: 680px) {
      .recipes-grid {
        grid-template-columns: repeat(2, 1fr);
      }
    }

    @media (min-width: 1040px) {
      .recipes-grid {
        grid-template-columns: repeat(3, 1fr);
      }
    }

    @keyframes cardEnter {
      from {
        opacity: 0;
        transform: translateY(12px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .recipe-card {
      background-color: var(--bg-card);
      border: 1px solid var(--border-heritage);
      border-radius: var(--radius-lg);
      box-shadow: var(--shadow-sm);
      display: flex;
      flex-direction: column;
      overflow: hidden;
      transition: transform 0.25s ease, box-shadow 0.25s ease, border-color 0.25s ease;
      animation: cardEnter 0.35s ease backwards;
    }

    .recipe-card:hover {
      transform: translateY(-4px);
      box-shadow: var(--shadow-hover);
      border-color: var(--gold-antique);
    }

    .card-visual {
      position: relative;
      background: linear-gradient(180deg, #F3ECE1 0%, #FFFFFF 100%);
      padding: 22px 16px 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
    }

    .card-cat-badge {
      position: absolute;
      top: 12px;
      right: 12px;
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      font-size: 0.72rem;
      font-weight: 700;
      padding: 4px 11px;
      border-radius: var(--radius-full);
    }

    .card-fav-btn {
      position: absolute;
      top: 10px;
      left: 12px;
      width: 38px;
      height: 38px;
      border-radius: 50%;
      background-color: #FFFFFF;
      border: 1px solid var(--border-heritage);
      display: flex;
      align-items: center;
      justify-content: center;
      color: #8E9890;
      box-shadow: var(--shadow-sm);
      transition: transform 0.2s ease, color 0.2s ease, border-color 0.2s ease;
    }

    .card-fav-btn:hover {
      transform: scale(1.08);
      border-color: var(--terracotta);
    }

    .card-fav-btn.is-fav {
      color: var(--terracotta);
      border-color: var(--terracotta);
      background-color: #FFF5F2;
    }

    .card-svg-box {
      width: 142px;
      height: 142px;
      transition: transform 0.3s ease;
    }

    .recipe-card:hover .card-svg-box {
      transform: scale(1.05);
    }

    .card-body {
      padding: 8px 18px 18px;
      display: flex;
      flex-direction: column;
      flex: 1;
    }

    .card-meta-top {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 6px;
      font-size: 0.74rem;
    }

    .diff-badge {
      font-weight: 700;
      padding: 2px 10px;
      border-radius: var(--radius-full);
    }

    .diff-easy {
      background-color: rgba(38, 50, 40, 0.1);
      color: var(--olive-deep);
    }

    .diff-medium {
      background-color: var(--gold-soft);
      color: #7D5919;
    }

    .diff-expert {
      background-color: var(--terracotta-soft);
      color: var(--terracotta);
    }

    .servings-text {
      color: var(--text-muted);
      font-weight: 600;
    }

    .card-title {
      font-size: 1.42rem;
      font-weight: 700;
      color: var(--olive-deep);
      margin-bottom: 6px;
      cursor: pointer;
      transition: color 0.2s ease;
    }

    .card-title:hover {
      color: var(--terracotta);
    }

    .card-desc {
      font-size: 0.83rem;
      color: var(--text-muted);
      display: -webkit-box;
      -webkit-line-clamp: 2;
      -webkit-box-orient: vertical;
      overflow: hidden;
      margin-bottom: 14px;
      flex: 1;
    }

    .card-metrics {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 8px;
      padding-top: 12px;
      border-top: 1px solid var(--border-heritage);
      margin-bottom: 14px;
    }

    .metric-pill {
      display: flex;
      align-items: center;
      gap: 7px;
      background-color: var(--bg-sandstone);
      padding: 7px 10px;
      border-radius: var(--radius-sm);
    }

    .metric-label {
      display: block;
      font-size: 0.68rem;
      color: var(--text-muted);
    }

    .metric-val {
      display: block;
      font-size: 0.78rem;
      font-weight: 800;
      color: var(--olive-deep);
    }

    .card-actions {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .btn-open-recipe {
      flex: 1;
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      padding: 10px 14px;
      border-radius: var(--radius-md);
      font-size: 0.82rem;
      font-weight: 700;
      min-height: 42px;
      transition: background-color 0.2s ease;
    }

    .btn-open-recipe:hover {
      background-color: var(--olive-light);
    }

    .btn-add-sofra-sm {
      width: 42px;
      height: 42px;
      border-radius: var(--radius-md);
      background-color: var(--bg-sandstone);
      border: 1px solid var(--border-heritage);
      color: var(--olive-deep);
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
      transition: all 0.2s ease;
    }

    .btn-add-sofra-sm:hover {
      background-color: var(--terracotta);
      border-color: var(--terracotta);
      color: #FFFFFF;
    }

    .btn-add-sofra-sm.in-sofra {
      background-color: var(--gold-soft);
      border-color: var(--gold-antique);
      color: var(--olive-deep);
    }

    /* حالة عدم وجود نتائج */
    .empty-state {
      background-color: var(--bg-card);
      border: 1px solid var(--border-heritage);
      border-radius: var(--radius-lg);
      padding: 48px 20px;
      text-align: center;
      box-shadow: var(--shadow-sm);
    }

    .empty-icon {
      width: 60px;
      height: 60px;
      margin: 0 auto 14px;
      border-radius: var(--radius-md);
      background-color: var(--bg-sandstone-alt);
      color: var(--terracotta);
      display: flex;
      align-items: center;
      justify-content: center;
    }

    /* =====================================================================
       7. نافذة تفاصيل الوصفة التعليمية (Recipe Detail Modal)
    ====================================================================== */
    .modal-backdrop {
      position: fixed;
      inset: 0;
      z-index: 50;
      background-color: rgba(26, 35, 28, 0.78);
      backdrop-filter: blur(4px);
      overflow-y: auto;
      padding: 12px;
      display: flex;
      justify-content: center;
      align-items: flex-start;
    }

    @media (min-width: 640px) {
      .modal-backdrop {
        padding: 24px;
      }
    }

    .modal-dialog {
      width: 100%;
      max-width: 920px;
      background-color: var(--bg-sandstone);
      border: 2px solid var(--gold-antique);
      border-radius: var(--radius-lg);
      overflow: hidden;
      box-shadow: 0 24px 60px rgba(0, 0, 0, 0.35);
      margin: auto;
    }

    .modal-top-bar {
      position: sticky;
      top: 0;
      z-index: 15;
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      padding: 12px 20px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      border-bottom: 1px solid rgba(200, 150, 62, 0.35);
    }

    .modal-badges {
      display: flex;
      align-items: center;
      gap: 8px;
      flex-wrap: wrap;
    }

    .modal-cat-pill {
      background-color: var(--gold-antique);
      color: var(--olive-dark);
      font-size: 0.75rem;
      font-weight: 800;
      padding: 3px 12px;
      border-radius: var(--radius-full);
    }

    .modal-diff-pill {
      background-color: var(--olive-light);
      color: var(--bg-sandstone);
      font-size: 0.75rem;
      font-weight: 600;
      padding: 3px 10px;
      border-radius: var(--radius-full);
    }

    .modal-top-actions {
      display: flex;
      align-items: center;
      gap: 8px;
    }

    .icon-btn-dark {
      width: 38px;
      height: 38px;
      border-radius: var(--radius-sm);
      background-color: var(--olive-light);
      color: var(--bg-sandstone);
      display: flex;
      align-items: center;
      justify-content: center;
      transition: background-color 0.2s ease;
    }

    .icon-btn-dark:hover, .icon-btn-dark.is-fav {
      background-color: var(--terracotta);
      color: #FFFFFF;
    }

    .modal-content-body {
      padding: 20px;
      display: flex;
      flex-direction: column;
      gap: 20px;
    }

    @media (min-width: 640px) {
      .modal-content-body {
        padding: 26px;
      }
    }

    .recipe-hero-card {
      background-color: var(--bg-card);
      border: 1px solid var(--border-heritage);
      border-radius: var(--radius-md);
      padding: 20px;
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 20px;
      text-align: center;
    }

    @media (min-width: 768px) {
      .recipe-hero-card {
        flex-direction: row;
        text-align: right;
      }
    }

    .modal-svg-frame {
      width: 156px;
      height: 156px;
      border-radius: var(--radius-md);
      background-color: var(--bg-sandstone);
      border: 1px solid var(--gold-antique);
      padding: 8px;
      flex-shrink: 0;
    }

    .modal-recipe-title {
      font-size: 1.95rem;
      font-weight: 700;
      color: var(--olive-deep);
    }

    .modal-recipe-desc {
      font-size: 0.9rem;
      color: var(--text-muted);
      margin: 8px 0 14px;
    }

    .modal-stats-grid {
      display: grid;
      grid-template-columns: repeat(2, 1fr);
      gap: 8px;
      margin-bottom: 14px;
    }

    @media (min-width: 560px) {
      .modal-stats-grid {
        grid-template-columns: repeat(4, 1fr);
      }
    }

    .modal-stat-box {
      background-color: var(--bg-sandstone);
      border: 1px solid var(--border-heritage);
      border-radius: var(--radius-sm);
      padding: 8px 10px;
      text-align: center;
    }

    .modal-stat-label {
      display: block;
      font-size: 0.7rem;
      color: var(--text-muted);
    }

    .modal-stat-value {
      font-size: 0.88rem;
      font-weight: 800;
      color: var(--olive-deep);
    }

    .modal-stat-value.highlight {
      color: var(--terracotta);
    }

    .btn-primary-terracotta {
      display: inline-flex;
      align-items: center;
      gap: 8px;
      background-color: var(--terracotta);
      color: #FFFFFF;
      padding: 10px 18px;
      border-radius: var(--radius-md);
      font-size: 0.84rem;
      font-weight: 700;
      min-height: 42px;
      transition: background-color 0.2s ease;
    }

    .btn-primary-terracotta:hover {
      background-color: var(--terracotta-dark);
    }

    /* مؤقت المطبخ الذكي */
    .kitchen-timer-box {
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      border: 1px solid var(--gold-antique);
      border-radius: var(--radius-md);
      padding: 16px 20px;
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      justify-content: space-between;
      gap: 14px;
    }

    .timer-info {
      display: flex;
      align-items: center;
      gap: 12px;
    }

    .timer-icon-wrap {
      width: 42px;
      height: 42px;
      border-radius: var(--radius-sm);
      background-color: rgba(200, 150, 62, 0.2);
      border: 1px solid var(--gold-antique);
      color: var(--gold-light);
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }

    .timer-title {
      font-size: 1.15rem;
      font-weight: 700;
      color: var(--gold-light);
    }

    .timer-hint {
      font-size: 0.76rem;
      color: rgba(250, 246, 240, 0.76);
    }

    .timer-controls {
      display: flex;
      flex-wrap: wrap;
      align-items: center;
      gap: 8px;
    }

    .timer-clock {
      font-family: monospace;
      font-size: 1.55rem;
      font-weight: 700;
      background-color: var(--olive-dark);
      color: var(--gold-light);
      border: 1px solid rgba(200, 150, 62, 0.45);
      padding: 5px 14px;
      border-radius: var(--radius-sm);
      letter-spacing: 1px;
    }

    .btn-timer {
      padding: 8px 14px;
      border-radius: var(--radius-sm);
      font-size: 0.8rem;
      font-weight: 700;
      min-height: 38px;
    }

    .btn-timer-start {
      background-color: var(--gold-antique);
      color: var(--olive-dark);
    }

    .btn-timer-start:hover {
      background-color: var(--gold-light);
    }

    .btn-timer-sec {
      background-color: var(--olive-light);
      color: var(--bg-sandstone);
    }

    .btn-timer-sec:hover {
      background-color: var(--terracotta);
    }

    /* شبكة المقادير والخطوات داخل النافذة */
    .recipe-columns {
      display: grid;
      grid-template-columns: 1fr;
      gap: 20px;
    }

    @media (min-width: 820px) {
      .recipe-columns {
        grid-template-columns: 5fr 7fr;
      }
    }

    .panel-card {
      background-color: var(--bg-card);
      border: 1px solid var(--border-heritage);
      border-radius: var(--radius-md);
      padding: 18px;
    }

    .panel-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      gap: 8px;
      padding-bottom: 12px;
      border-bottom: 1px solid var(--border-heritage);
      margin-bottom: 14px;
    }

    .panel-title {
      font-size: 1.4rem;
      font-weight: 700;
      color: var(--olive-deep);
    }

    .servings-sub {
      font-size: 0.76rem;
      font-weight: 700;
      color: var(--text-muted);
    }

    /* أزرار مضاعفة الكمية 1x 2x 3x */
    .multiplier-group {
      display: inline-flex;
      background-color: var(--bg-sandstone);
      border: 1px solid var(--border-heritage);
      border-radius: var(--radius-sm);
      padding: 3px;
      gap: 3px;
    }

    .mult-btn {
      padding: 5px 10px;
      border-radius: 7px;
      font-size: 0.78rem;
      font-weight: 800;
      color: var(--olive-deep);
      transition: all 0.2s ease;
    }

    .mult-btn.active {
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
    }

    /* شريط تقدم المكونات */
    .progress-wrap {
      margin-bottom: 12px;
    }

    .progress-labels {
      display: flex;
      justify-content: space-between;
      font-size: 0.72rem;
      font-weight: 700;
      color: var(--text-muted);
      margin-bottom: 4px;
    }

    .progress-track {
      width: 100%;
      height: 7px;
      background-color: var(--bg-sandstone-alt);
      border-radius: var(--radius-full);
      overflow: hidden;
    }

    .progress-fill {
      height: 100%;
      background-color: var(--olive-deep);
      width: 0%;
      transition: width 0.25s ease;
    }

    .ingredients-list {
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 8px;
    }

    .ingredient-item {
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 9px 12px;
      border-radius: var(--radius-sm);
      border: 1px solid var(--border-heritage);
      background-color: rgba(250, 246, 240, 0.55);
      cursor: pointer;
      font-size: 0.84rem;
      transition: all 0.2s ease;
      user-select: none;
    }

    .ingredient-item:hover {
      background-color: var(--bg-sandstone);
    }

    .ingredient-item.checked {
      opacity: 0.55;
      text-decoration: line-through;
      background-color: var(--bg-sandstone-alt);
    }

    .check-box {
      width: 20px;
      height: 20px;
      border-radius: 6px;
      border: 1.5px solid var(--olive-deep);
      background-color: #FFFFFF;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
      color: var(--gold-light);
    }

    .ingredient-item.checked .check-box {
      background-color: var(--olive-deep);
    }

    .ing-qty {
      font-weight: 800;
      color: var(--terracotta);
    }

    .btn-copy-ing {
      margin-top: 14px;
      width: 100%;
      padding: 10px 14px;
      border-radius: var(--radius-md);
      background-color: var(--bg-sandstone);
      border: 1px solid var(--border-heritage);
      color: var(--olive-deep);
      font-size: 0.82rem;
      font-weight: 700;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      min-height: 42px;
      transition: background-color 0.2s ease;
    }

    .btn-copy-ing:hover {
      background-color: var(--bg-sandstone-alt);
      border-color: var(--gold-antique);
    }

    /* خطوات التحضير */
    .steps-list {
      list-style: none;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }

    .step-item {
      display: flex;
      align-items: flex-start;
      gap: 12px;
      padding: 12px 14px;
      border-radius: var(--radius-md);
      border: 1px solid var(--border-heritage);
      background-color: rgba(250, 246, 240, 0.5);
      cursor: pointer;
      transition: all 0.2s ease;
    }

    .step-item:hover {
      background-color: var(--bg-sandstone);
    }

    .step-item.done {
      opacity: 0.6;
      background-color: rgba(38, 50, 40, 0.05);
    }

    .step-item.done .step-text {
      text-decoration: line-through;
    }

    .step-num {
      width: 28px;
      height: 28px;
      border-radius: 9px;
      background-color: var(--terracotta);
      color: #FFFFFF;
      font-size: 0.8rem;
      font-weight: 800;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
      margin-top: 2px;
    }

    .step-item.done .step-num {
      background-color: var(--olive-deep);
      color: var(--gold-light);
    }

    .step-text {
      font-size: 0.87rem;
      color: var(--text-main);
    }

    /* صندوق سر النكهة الموصلية */
    .secret-tip-box {
      margin-top: 16px;
      background: linear-gradient(135deg, var(--gold-soft) 0%, #FFFFFF 100%);
      border: 2px solid var(--gold-antique);
      border-radius: var(--radius-md);
      padding: 16px 18px;
      display: flex;
      align-items: flex-start;
      gap: 12px;
    }

    .secret-icon {
      width: 40px;
      height: 40px;
      border-radius: var(--radius-sm);
      background-color: var(--terracotta);
      color: #FFFFFF;
      display: flex;
      align-items: center;
      justify-content: center;
      flex-shrink: 0;
    }

    .secret-title {
      font-size: 1.2rem;
      font-weight: 700;
      color: var(--terracotta);
      margin-bottom: 4px;
    }

    .secret-body {
      font-size: 0.86rem;
      font-weight: 600;
      color: var(--olive-deep);
    }

    /* =====================================================================
       8. اللوحة الجانبية لحاسبة السفرة الموصلية (Sofra Drawer)
    ====================================================================== */
    .drawer-backdrop {
      position: fixed;
      inset: 0;
      z-index: 50;
      background-color: rgba(26, 35, 28, 0.72);
      backdrop-filter: blur(4px);
    }

    .drawer-panel {
      position: fixed;
      top: 0;
      bottom: 0;
      left: 0;
      width: 100%;
      max-width: 430px;
      background-color: var(--bg-sandstone);
      border-right: 3px solid var(--gold-antique);
      box-shadow: 12px 0 40px rgba(0, 0, 0, 0.25);
      display: flex;
      flex-direction: column;
    }

    .drawer-header {
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      padding: 16px 20px;
      display: flex;
      align-items: center;
      justify-content: space-between;
      border-bottom: 1px solid rgba(200, 150, 62, 0.35);
    }

    .drawer-summary {
      background-color: var(--bg-card);
      padding: 16px 18px;
      border-bottom: 1px solid var(--border-heritage);
      display: flex;
      flex-direction: column;
      gap: 10px;
    }

    .sofra-kpi-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 10px;
    }

    .sofra-kpi {
      background-color: var(--bg-sandstone);
      border: 1px solid var(--border-heritage);
      border-radius: var(--radius-md);
      padding: 10px;
      text-align: center;
    }

    .sofra-kpi-label {
      display: block;
      font-size: 0.72rem;
      color: var(--text-muted);
      font-weight: 700;
    }

    .sofra-kpi-val {
      display: block;
      font-size: 1.15rem;
      font-weight: 800;
      color: var(--olive-deep);
      margin-top: 2px;
    }

    .sofra-kpi-val.cal {
      color: var(--terracotta);
    }

    .guests-control-bar {
      display: flex;
      align-items: center;
      justify-content: space-between;
      background-color: var(--gold-soft);
      border: 1px solid rgba(200, 150, 62, 0.45);
      padding: 8px 12px;
      border-radius: var(--radius-sm);
      font-size: 0.8rem;
      font-weight: 700;
    }

    .stepper-btns {
      display: inline-flex;
      align-items: center;
      gap: 8px;
    }

    .stepper-btn {
      width: 28px;
      height: 28px;
      border-radius: 7px;
      background-color: #FFFFFF;
      border: 1px solid var(--border-heritage);
      font-weight: 800;
      color: var(--olive-deep);
    }

    .stepper-btn:hover {
      background-color: var(--olive-deep);
      color: #FFFFFF;
    }

    .sofra-balance-note {
      font-size: 0.78rem;
      color: var(--olive-deep);
      background-color: var(--bg-sandstone-alt);
      border: 1px solid var(--border-heritage);
      padding: 8px 12px;
      border-radius: var(--radius-sm);
    }

    .sofra-items-scroll {
      flex: 1;
      overflow-y: auto;
      padding: 16px;
      display: flex;
      flex-direction: column;
      gap: 10px;
    }

    .sofra-item-card {
      background-color: var(--bg-card);
      border: 1px solid var(--border-heritage);
      border-radius: var(--radius-md);
      padding: 10px 12px;
      display: flex;
      align-items: center;
      gap: 10px;
      box-shadow: var(--shadow-sm);
    }

    .sofra-item-svg {
      width: 48px;
      height: 48px;
      flex-shrink: 0;
    }

    .sofra-item-info {
      flex: 1;
      min-width: 0;
    }

    .sofra-item-name {
      font-size: 0.84rem;
      font-weight: 700;
      color: var(--olive-deep);
      white-space: nowrap;
      overflow: hidden;
      text-overflow: ellipsis;
    }

    .sofra-item-cal {
      font-size: 0.75rem;
      font-weight: 700;
      color: var(--terracotta);
    }

    .drawer-footer {
      background-color: var(--bg-card);
      border-top: 1px solid var(--border-heritage);
      padding: 14px 18px;
      display: flex;
      gap: 10px;
    }

    .btn-drawer-main {
      flex: 1;
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      padding: 11px 14px;
      border-radius: var(--radius-md);
      font-size: 0.84rem;
      font-weight: 700;
      min-height: 44px;
    }

    .btn-drawer-main:hover {
      background-color: var(--olive-light);
    }

    .btn-drawer-clear {
      padding: 11px 16px;
      border-radius: var(--radius-md);
      background-color: var(--bg-sandstone);
      border: 1px solid var(--border-heritage);
      color: var(--olive-deep);
      font-size: 0.84rem;
      font-weight: 700;
    }

    .btn-drawer-clear:hover {
      background-color: var(--terracotta);
      border-color: var(--terracotta);
      color: #FFFFFF;
    }

    /* =====================================================================
       9. التذييل والإشعارات المنبثقة (Footer & Toast)
    ====================================================================== */
    .site-footer {
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      border-top: 4px solid var(--gold-antique);
      padding: 34px 0 24px;
      margin-top: 32px;
    }

    .footer-inner {
      display: flex;
      flex-direction: column;
      gap: 18px;
    }

    @media (min-width: 768px) {
      .footer-inner {
        flex-direction: row;
        align-items: center;
        justify-content: space-between;
      }
    }

    .footer-brand {
      font-size: 1.5rem;
      font-weight: 700;
      color: var(--gold-light);
    }

    .footer-desc {
      font-size: 0.82rem;
      color: rgba(250, 246, 240, 0.78);
      max-width: 520px;
      margin-top: 4px;
    }

    .footer-links {
      display: flex;
      flex-wrap: wrap;
      gap: 8px;
    }

    .footer-cat-btn {
      background-color: var(--olive-light);
      color: var(--bg-sandstone);
      padding: 7px 12px;
      border-radius: var(--radius-sm);
      font-size: 0.78rem;
      font-weight: 700;
      transition: all 0.2s ease;
    }

    .footer-cat-btn:hover {
      background-color: var(--gold-antique);
      color: var(--olive-dark);
    }

    .footer-copy {
      border-top: 1px solid rgba(250, 246, 240, 0.14);
      margin-top: 20px;
      padding-top: 16px;
      text-align: center;
      font-size: 0.76rem;
      color: rgba(250, 246, 240, 0.6);
    }

    .toast-container {
      position: fixed;
      bottom: 20px;
      right: 20px;
      z-index: 60;
      display: flex;
      flex-direction: column;
      gap: 8px;
      pointer-events: none;
    }

    .toast-msg {
      pointer-events: auto;
      display: flex;
      align-items: center;
      gap: 10px;
      padding: 12px 18px;
      border-radius: var(--radius-md);
      background-color: var(--olive-deep);
      color: var(--bg-sandstone);
      border: 1.5px solid var(--gold-antique);
      font-size: 0.84rem;
      font-weight: 700;
      box-shadow: 0 12px 28px rgba(0, 0, 0, 0.25);
      opacity: 0;
      transform: translateY(10px);
      transition: opacity 0.25s ease, transform 0.25s ease;
    }

    .toast-msg.show {
      opacity: 1;
      transform: translateY(0);
    }

    .toast-msg.info {
      background-color: var(--terracotta);
      border-color: rgba(255, 255, 255, 0.4);
    }
  </style>
</head>
<body>

  <!-- =====================================================================
       الشريط العلوي الثابت (Header)
  ====================================================================== -->
  <header class="site-header">
    <div class="container">
      <div class="header-inner">
        <a href="#top" class="brand-link" data-action="reset-filters">
          <div class="brand-emblem">
            <svg width="28" height="28" viewBox="0 0 36 36" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M6 28V16C6 9.37258 11.3726 4 18 4C24.6274 4 30 9.37258 30 16V28" stroke="#C8963E" stroke-width="2.2" stroke-linecap="round"/>
              <path d="M10 28V17C10 12.5817 13.5817 9 18 9C22.4183 9 26 12.5817 26 17V28" stroke="#FAF6F0" stroke-width="1.4" stroke-dasharray="2 2"/>
              <path d="M8 25H28C28 28.5 23.5 31 18 31C12.5 31 8 28.5 8 25Z" fill="#A8432A" stroke="#C8963E" stroke-width="1.5"/>
              <circle cx="18" cy="18" r="2.5" fill="#C8963E"/>
            </svg>
          </div>
          <div>
            <div class="brand-title-row">
              <h1 class="brand-title">الذوق الرفيع</h1>
              <span class="brand-tag">تراث الموصل</span>
            </div>
            <p class="brand-subtitle">موسوعة المطبخ الموصلي والمخللات الأصيلة</p>
          </div>
        </a>

        <div class="header-actions">
          <button type="button" id="headerFavBtn" class="header-btn btn-fav-header" data-action="toggle-fav-filter" title="عرض الوصفات المفضلة">
            <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round" d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12z" />
            </svg>
            <span class="header-btn-text">المفضلة</span>
            <span id="favCountBadge" class="badge-pill">0</span>
          </button>

          <button type="button" class="header-btn btn-sofra-header" data-action="open-sofra">
            <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round" d="M3 13h18M5 13a7 7 0 0114 0M12 4v2M9 17h6M7 20h10" />
            </svg>
            <span>حاسبة السفرة</span>
            <span id="sofraCountBadge" class="badge-pill">0</span>
          </button>
        </div>
      </div>
    </div>
  </header>

  <!-- =====================================================================
       القسم الترحيبي ولوحة البحث (Hero & Search)
  ====================================================================== -->
  <section id="top" class="hero-section">
    <div class="hero-pattern"></div>
    <div class="container">
      <div class="hero-grid">
        <div>
          <div class="hero-badge">
            <span class="hero-dot"></span>
            <span>عراقة المذاق الموصلي من أم الربيعين</span>
          </div>
          <h2 class="hero-title">
            أسرار المطبخ الموصلي الأصيل
            <span>من الكُبّة والدولمة إلى الطرشي المدبّس</span>
          </h2>
          <p class="hero-desc">
            مرجعك المتكامل لتعلم كافة الأكلات الموصلية والمخللات والطرشي بمقادير دقيقة قابلة للمضاعفة، حساب السعرات الحرارية، مدة الاستواء أو التخليل، وأسرار الجدّات في ضبط النكهة.
          </p>
          <div class="hero-stats">
            <div class="stat-chip">
              <span class="stat-dot" style="background-color: var(--olive-deep);"></span>
              <span id="totalRecipesStat">18</span>
              <span>وصفة موصلية متكاملة</span>
            </div>
            <div class="stat-chip">
              <span class="stat-dot" style="background-color: var(--terracotta);"></span>
              <span>4 أصول للطرشي والمخللات</span>
            </div>
            <div class="stat-chip">
              <span class="stat-dot" style="background-color: var(--gold-antique);"></span>
              <span>مؤقت طبخ وحاسبة سعرات</span>
            </div>
          </div>
        </div>

        <div class="search-box-card">
          <div class="search-box-header">
            <h3 class="search-box-title">
              <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="#A8432A" stroke-width="2.2">
                <circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35" stroke-linecap="round"/>
              </svg>
              <span>ابحث في كنوز المطبخ الموصلي</span>
            </h3>
            <button type="button" class="btn-reset-link" data-action="reset-filters">إعادة ضبط</button>
          </div>

          <div class="search-input-wrap">
            <input type="text" id="searchInput" class="search-input" placeholder="ابحث باسم الأكلة أو المكون (مثلاً: شوندر، برغل، تمر)..." />
            <button type="button" id="clearSearchBtn" class="btn-clear-search hidden" data-action="clear-search" title="مسح البحث">
              <svg width="14" height="14" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <div class="filter-row">
            <div class="filter-group">
              <label for="calorieFilter">تصفية حسب السعرات</label>
              <select id="calorieFilter" class="filter-select">
                <option value="all">جميع السعرات</option>
                <option value="low">خفيف (أقل من 350 سعرة)</option>
                <option value="medium">متوسط (350 - 550 سعرة)</option>
                <option value="high">وجبات دسمة (أكثر من 550)</option>
              </select>
            </div>
            <div class="filter-group">
              <label for="timeFilter">مدة التحضير والاستواء</label>
              <select id="timeFilter" class="filter-select">
                <option value="all">جميع الأوقات</option>
                <option value="fast">سريع (45 دقيقة أو أقل)</option>
                <option value="medium">متوسط (45 - 90 دقيقة)</option>
                <option value="long">تحضير طويل / تخليل أيام</option>
              </select>
            </div>
          </div>
        </div>
      </div>
    </div>
  </section>

  <!-- =====================================================================
       شريط الأقسام الاحترافي (Category Navigation Tabs)
  ====================================================================== -->
  <nav aria-label="أقسام المطبخ الموصلي" class="category-nav">
    <div class="container">
      <div id="categoryTabs" class="category-tabs-scroll">
        <!-- يتم توليد التبويبات برمجياً -->
      </div>
    </div>
  </nav>

  <!-- =====================================================================
       شبكة عرض الوصفات (Main Recipes Grid)
  ====================================================================== -->
  <main class="main-content">
    <div class="container">
      <div class="results-toolbar">
        <div>
          <h3 id="currentCategoryTitle" class="section-heading">جميع الوصفات والمخللات الموصلية</h3>
          <p id="resultsCounterText" class="results-sub">تم العثور على 18 وصفة موصلية</p>
        </div>

        <div class="sort-wrap">
          <span class="sort-label">ترتيب حسب:</span>
          <select id="sortSelect" class="filter-select" style="width: auto; min-width: 175px;">
            <option value="default">الترتيب التراثي المختار</option>
            <option value="calories-asc">الأقل سعرات حرارية</option>
            <option value="calories-desc">الأعلى سعرات حرارية</option>
            <option value="time-asc">الأسرع تحضيراً</option>
          </select>
        </div>
      </div>

      <div id="recipesGrid" class="recipes-grid">
        <!-- يتم حقن بطاقات الوصفات هنا -->
      </div>

      <div id="emptyState" class="empty-state hidden">
        <div class="empty-icon">
          <svg width="28" height="28" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
            <circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35" stroke-linecap="round"/>
          </svg>
        </div>
        <h4 class="section-heading" style="font-size: 1.5rem;">لم نعثر على وصفة مطابقة لبحثك</h4>
        <p class="results-sub" style="max-width: 420px; margin: 8px auto 18px;">
          جرّب البحث بكلمة أخرى أو قم بإزالة قيود السعرات الحرارية ومدة التحضير لعرض كافة الأكلات الموصلية.
        </p>
        <button type="button" class="btn-open-recipe" style="max-width: 210px;" data-action="reset-filters">
          عرض جميع الوصفات
        </button>
      </div>
    </div>
  </main>

  <!-- =====================================================================
       التذييل التراثي (Footer)
  ====================================================================== -->
  <footer class="site-footer">
    <div class="container">
      <div class="footer-inner">
        <div>
          <h2 class="footer-brand">الذوق الرفيع — المطبخ الموصلي</h2>
          <p class="footer-desc">
            توثيق رقمي احترافي لأشهى الأطباق الموصلية العريقة، الكُبب، المخللات والطرشي، والحلويات التراثية بمقادير دقيقة وأسرار التحضير الأصيلة.
          </p>
        </div>
        <div class="footer-links">
          <button type="button" class="footer-cat-btn" data-action="select-category" data-category="كُبب موصلية">الكُبب الموصلية</button>
          <button type="button" class="footer-cat-btn" data-action="select-category" data-category="أطباق رئيسية">الأطباق الرئيسية</button>
          <button type="button" class="footer-cat-btn" data-action="select-category" data-category="مخللات وطرشي">الطرشي والمخللات</button>
          <button type="button" class="footer-cat-btn" data-action="select-category" data-category="حلويات ومخبوزات">الحلويات والكليجة</button>
        </div>
      </div>
      <div class="footer-copy">
        جميع الحقوق محفوظة © تطبيق الذوق الرفيع لفنون الطهي الموصلي الأصيل
      </div>
    </div>
  </footer>

  <!-- =====================================================================
       نافذة تفاصيل الوصفة التعليمية الكاملة (Recipe Detail Modal)
  ====================================================================== -->
  <div id="recipeModal" class="modal-backdrop hidden" role="dialog" aria-modal="true" data-action="close-modal-backdrop">
    <div class="modal-dialog">
      <div class="modal-top-bar">
        <div class="modal-badges">
          <span id="modalCategoryBadge" class="modal-cat-pill">التصنيف</span>
          <span id="modalDifficultyBadge" class="modal-diff-pill">متوسط</span>
        </div>
        <div class="modal-top-actions">
          <button type="button" id="modalFavBtn" class="icon-btn-dark" data-action="toggle-modal-fav" title="إضافة للمفضلة">
            <svg id="modalFavIcon" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round" d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12z" />
            </svg>
          </button>
          <button type="button" class="icon-btn-dark" data-action="close-modal" title="إغلاق">
            <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
              <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>
      </div>

      <div class="modal-content-body">
        <!-- البطاقة التعريفية للطبخة -->
        <div class="recipe-hero-card">
          <div id="modalIllustration" class="modal-svg-frame"></div>
          <div style="flex: 1;">
            <h2 id="modalTitle" class="modal-recipe-title">اسم الوصفة</h2>
            <p id="modalDescription" class="modal-recipe-desc">وصف الوصفة</p>

            <div class="modal-stats-grid">
              <div class="modal-stat-box">
                <span class="modal-stat-label">لكل حصة</span>
                <span id="modalCaloriesServing" class="modal-stat-value highlight">450 سعرة</span>
              </div>
              <div class="modal-stat-box">
                <span class="modal-stat-label">لكل 100 غرام</span>
                <span id="modalCalories100g" class="modal-stat-value">210 سعرة</span>
              </div>
              <div class="modal-stat-box">
                <span class="modal-stat-label">مدة التحضير</span>
                <span id="modalPrepTime" class="modal-stat-value">30 دقيقة</span>
              </div>
              <div class="modal-stat-box">
                <span class="modal-stat-label">الاستواء / التخليل</span>
                <span id="modalCookTime" class="modal-stat-value">45 دقيقة</span>
              </div>
            </div>

            <button type="button" class="btn-primary-terracotta" data-action="add-modal-to-sofra">
              <svg width="17" height="17" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
              </svg>
              <span>أضف إلى حاسبة السفرة الموصلية</span>
            </button>
          </div>
        </div>

        <!-- مؤقت المطبخ الذكي -->
        <div class="kitchen-timer-box">
          <div class="timer-info">
            <div class="timer-icon-wrap">
              <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <circle cx="12" cy="13" r="8"/><path d="M12 9v4l2.5 2.5M9 2h6M12 2v3" stroke-linecap="round"/>
              </svg>
            </div>
            <div>
              <h4 class="timer-title">مؤقت المطبخ الذكي</h4>
              <p id="timerHintText" class="timer-hint">اضبط المؤقت لمتابعة استواء الطبخة بدقة</p>
            </div>
          </div>

          <div class="timer-controls">
            <div id="timerDisplay" class="timer-clock">30:00</div>
            <button type="button" id="timerStartBtn" class="btn-timer btn-timer-start" data-action="timer-toggle">بدء</button>
            <button type="button" class="btn-timer btn-timer-sec" data-action="timer-reset">إعادة</button>
            <button type="button" class="btn-timer btn-timer-sec" data-action="timer-add" data-mins="5">+5 د</button>
          </div>
        </div>

        <!-- المقادير وطريقة العمل -->
        <div class="recipe-columns">
          <div class="panel-card">
            <div class="panel-header">
              <div>
                <h3 class="panel-title">المقادير الدقيقة</h3>
                <p id="servingsLabel" class="servings-sub">تكفي لـ 4 حصص</p>
              </div>
              <div class="multiplier-group" role="group" aria-label="مضاعفة الكمية">
                <button type="button" class="mult-btn active" data-action="set-multiplier" data-mult="1">1x</button>
                <button type="button" class="mult-btn" data-action="set-multiplier" data-mult="2">2x</button>
                <button type="button" class="mult-btn" data-action="set-multiplier" data-mult="3">3x</button>
              </div>
            </div>

            <div class="progress-wrap">
              <div class="progress-labels">
                <span>تجهيز المكونات</span>
                <span id="ingredientsProgressText">0 / 0</span>
              </div>
              <div class="progress-track">
                <div id="ingredientsProgressBar" class="progress-fill"></div>
              </div>
            </div>

            <ul id="modalIngredientsList" class="ingredients-list"></ul>

            <button type="button" class="btn-copy-ing" data-action="copy-ingredients">
              <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#A8432A" stroke-width="2">
                <rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 01-2-2V4a2 2 0 012-2h9a2 2 0 012 2v1"/>
              </svg>
              <span>نسخ المقادير للتسوق</span>
            </button>
          </div>

          <div>
            <div class="panel-card">
              <div class="panel-header">
                <h3 class="panel-title">طريقة التحضير خطوة بخطوة</h3>
                <span class="servings-sub">انقر للتأشير</span>
              </div>
              <ol id="modalStepsList" class="steps-list"></ol>
            </div>

            <div class="secret-tip-box">
              <div class="secret-icon">
                <svg width="22" height="22" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M12 18v-5.25m0 0a6.01 6.01 0 001.5-.189m-1.5.189a6.01 6.01 0 01-1.5-.189m3.75 7.478a12.06 12.06 0 01-4.5 0m3.75 2.383a14.406 14.406 0 01-3 0M14.25 18v-.192c0-.983.658-1.823 1.508-2.316a7.5 7.5 0 10-7.517 0c.85.493 1.509 1.333 1.509 2.316V18" />
                </svg>
              </div>
              <div>
                <h4 class="secret-title">سر النكهة الموصلية</h4>
                <p id="modalSecretTip" class="secret-body">نصيحة موصلية</p>
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  </div>

  <!-- =====================================================================
       اللوحة الجانبية لحاسبة السفرة الموصلية (Mosul Sofra Calculator)
  ====================================================================== -->
  <div id="sofraDrawer" class="drawer-backdrop hidden" role="dialog" aria-modal="true" data-action="close-sofra-backdrop">
    <div class="drawer-panel">
      <div class="drawer-header">
        <div>
          <h3 class="footer-brand" style="font-size: 1.45rem;">حاسبة السفرة الموصلية</h3>
          <p style="font-size: 0.74rem; color: rgba(250, 246, 240, 0.75);">خطّط مائدتك واحسب السعرات والوقت الكلي</p>
        </div>
        <button type="button" class="icon-btn-dark" data-action="close-sofra" title="إغلاق">
          <svg width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
            <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      <div class="drawer-summary">
        <div class="sofra-kpi-grid">
          <div class="sofra-kpi">
            <span class="sofra-kpi-label">إجمالي السعرات للسفرة</span>
            <span id="sofraTotalCalories" class="sofra-kpi-val cal">0 سعرة</span>
          </div>
          <div class="sofra-kpi">
            <span class="sofra-kpi-label">الوقت الكلي للتحضير</span>
            <span id="sofraTotalTime" class="sofra-kpi-val">0 دقيقة</span>
          </div>
        </div>

        <div class="guests-control-bar">
          <span>عدد الضيوف:</span>
          <div class="stepper-btns">
            <button type="button" class="stepper-btn" data-action="change-guests" data-delta="-1">-</button>
            <span id="sofraGuestCount">4</span>
            <button type="button" class="stepper-btn" data-action="change-guests" data-delta="1">+</button>
          </div>
          <span style="color: var(--terracotta);">(<span id="sofraPerGuestCal">0</span> سعرة/فرد)</span>
        </div>

        <div id="sofraBalanceAlert" class="sofra-balance-note">
          أضف أطباقاً رئيسية وكُبب وطرشي لتكتمل سفرتك الموصلية!
        </div>
      </div>

      <div id="sofraItemsList" class="sofra-items-scroll"></div>

      <div class="drawer-footer">
        <button type="button" class="btn-drawer-main" data-action="copy-sofra">نسخ قائمة السفرة</button>
        <button type="button" class="btn-drawer-clear" data-action="clear-sofra">إفراغ</button>
      </div>
    </div>
  </div>

  <!-- حاوية الإشعارات المنبثقة (Toast Container) -->
  <div id="toastContainer" class="toast-container"></div>

  <!-- =====================================================================
       المنطق البرمجي المتكامل (Wrapped in DOMContentLoaded)
  ====================================================================== -->
  <script>
    document.addEventListener('DOMContentLoaded', () => {
      // -------------------------------------------------------------------
      // 1. دوال التخزين الآمنة (Safe Storage with try/catch for WebViews)
      // -------------------------------------------------------------------
      const memoryStorage = {};

      function safeGetJSON(key, fallback) {
        try {
          const raw = window.localStorage.getItem(key);
          return raw ? JSON.parse(raw) : fallback;
        } catch (err) {
          return Object.prototype.hasOwnProperty.call(memoryStorage, key)
            ? memoryStorage[key]
            : fallback;
        }
      }

      function safeSetJSON(key, value) {
        memoryStorage[key] = value;
        try {
          window.localStorage.setItem(key, JSON.stringify(value));
        } catch (err) {
          // تجاهل الخطأ في بيئات WebView المقيدة والاعتماد على الذاكرة
        }
      }

      // -------------------------------------------------------------------
      // 2. مكتبة الرسومات التوضيحية المدمجة (Inline SVG Food Illustrations)
      // -------------------------------------------------------------------
      function getDishSVG(type) {
        const plateBase = `
          <defs>
            <radialGradient id="plateGrad_${type}" cx="50%" cy="50%" r="50%">
              <stop offset="0%" stop-color="#FFFFFF"/>
              <stop offset="80%" stop-color="#F6EFE6"/>
              <stop offset="100%" stop-color="#E2D3BC"/>
            </radialGradient>
          </defs>
          <circle cx="100" cy="100" r="88" fill="url(#plateGrad_${type})" stroke="#C8963E" stroke-width="3"/>
          <circle cx="100" cy="100" r="78" fill="none" stroke="#263228" stroke-width="1" stroke-dasharray="4 3" opacity="0.38"/>
        `;

        const artMap = {
          kubba_saray: `
            ${plateBase}
            <circle cx="100" cy="100" r="62" fill="#D49A42" stroke="#9C6B23" stroke-width="2.5"/>
            <circle cx="100" cy="100" r="53" fill="none" stroke="#B67E2B" stroke-width="1.5" stroke-dasharray="6 4"/>
            <ellipse cx="84" cy="82" rx="6" ry="3" transform="rotate(-25 84 82)" fill="#FFF5DC"/>
            <ellipse cx="116" cy="84" rx="6" ry="3" transform="rotate(28 116 84)" fill="#FFF5DC"/>
            <ellipse cx="100" cy="106" rx="7" ry="3.5" fill="#FFF5DC"/>
            <ellipse cx="82" cy="116" rx="6" ry="3" transform="rotate(15 82 116)" fill="#FFF5DC"/>
            <ellipse cx="118" cy="115" rx="6" ry="3" transform="rotate(-20 118 115)" fill="#FFF5DC"/>
            <circle cx="100" cy="91" r="5" fill="#2E6F3E"/>
            <circle cx="94" cy="94" r="4" fill="#3B874D"/>
            <circle cx="106" cy="94" r="4" fill="#3B874D"/>
          `,
          kubba_hamudh: `
            ${plateBase}
            <circle cx="100" cy="100" r="64" fill="#A8432A"/>
            <circle cx="100" cy="100" r="57" fill="#C45337"/>
            <rect x="65" y="75" width="16" height="16" rx="4" fill="#F4B8C8" transform="rotate(12 65 75)"/>
            <rect x="118" y="110" width="15" height="15" rx="4" fill="#F4B8C8" transform="rotate(-15 118 110)"/>
            <circle cx="95" cy="84" r="15" fill="#EFE4CE" stroke="#C7B28E" stroke-width="1.5"/>
            <circle cx="116" cy="92" r="14" fill="#EFE4CE" stroke="#C7B28E" stroke-width="1.5"/>
            <circle cx="88" cy="114" r="15" fill="#EFE4CE" stroke="#C7B28E" stroke-width="1.5"/>
            <path d="M68 112 Q78 100 84 114 Q74 122 68 112Z" fill="#2A5C34"/>
            <path d="M112 68 Q124 64 122 76 Q112 78 112 68Z" fill="#2A5C34"/>
          `,
          kubba_fried: `
            ${plateBase}
            <ellipse cx="86" cy="88" rx="34" ry="17" transform="rotate(-28 86 88)" fill="#B5651D" stroke="#7D410E" stroke-width="2"/>
            <ellipse cx="114" cy="108" rx="34" ry="17" transform="rotate(-28 114 108)" fill="#C67428" stroke="#7D410E" stroke-width="2"/>
            <path d="M62 122 A18 18 0 0 0 92 134 Z" fill="#F4D03F" stroke="#D4AC0D" stroke-width="1.5"/>
            <circle cx="122" cy="74" r="7" fill="#2E7D32"/>
            <circle cx="130" cy="80" r="6" fill="#388E3C"/>
          `,
          kubba_halab: `
            ${plateBase}
            <ellipse cx="84" cy="94" rx="30" ry="16" transform="rotate(20 84 94)" fill="#E5A922" stroke="#B57E0E" stroke-width="2"/>
            <ellipse cx="116" cy="98" rx="30" ry="16" transform="rotate(-15 116 98)" fill="#F0B933" stroke="#B57E0E" stroke-width="2"/>
            <ellipse cx="100" cy="122" rx="28" ry="15" fill="#E5A922" stroke="#B57E0E" stroke-width="2"/>
            <circle cx="100" cy="74" r="6" fill="#2E6F3E"/>
          `,
          dolma: `
            ${plateBase}
            <circle cx="100" cy="100" r="63" fill="#4A5D23"/>
            <rect x="64" y="72" width="32" height="11" rx="5" transform="rotate(-20 64 72)" fill="#5E7A29" stroke="#394B17" stroke-width="1.5"/>
            <rect x="102" y="68" width="32" height="11" rx="5" transform="rotate(22 102 68)" fill="#6B8A30" stroke="#394B17" stroke-width="1.5"/>
            <rect x="58" y="96" width="34" height="12" rx="5" fill="#556E24" stroke="#394B17" stroke-width="1.5"/>
            <rect x="106" y="96" width="34" height="12" rx="5" fill="#6B8A30" stroke="#394B17" stroke-width="1.5"/>
            <circle cx="100" cy="118" r="16" fill="#F3E5D8" stroke="#C7A98E" stroke-width="2"/>
            <circle cx="100" cy="118" r="9" fill="#A8432A"/>
            <circle cx="92" cy="86" r="3" fill="#C0392B"/>
            <circle cx="108" cy="88" r="3" fill="#C0392B"/>
            <circle cx="100" cy="94" r="3" fill="#C0392B"/>
          `,
          quzi: `
            ${plateBase}
            <ellipse cx="100" cy="110" rx="56" ry="36" fill="#F4D37E" stroke="#D4AA42" stroke-width="2"/>
            <path d="M72 95 Q100 62 130 92 Q122 114 98 112 Q74 110 72 95Z" fill="#7E3517" stroke="#54200B" stroke-width="2"/>
            <ellipse cx="76" cy="122" rx="5" ry="2.5" fill="#FFF7E2"/>
            <ellipse cx="96" cy="128" rx="5" ry="2.5" fill="#FFF7E2"/>
            <ellipse cx="118" cy="122" rx="5" ry="2.5" fill="#FFF7E2"/>
            <circle cx="86" cy="126" r="2.5" fill="#4A2311"/>
            <circle cx="108" cy="127" r="2.5" fill="#4A2311"/>
          `,
          pacha: `
            ${plateBase}
            <circle cx="100" cy="100" r="62" fill="#C88A36"/>
            <circle cx="100" cy="100" r="55" fill="#DDA04B"/>
            <path d="M74 88 Q96 72 114 90 Q100 106 74 88Z" fill="#E8D3B9" stroke="#A68A68" stroke-width="2"/>
            <path d="M84 114 Q108 102 126 118 Q106 132 84 114Z" fill="#E8D3B9" stroke="#A68A68" stroke-width="2"/>
            <circle cx="76" cy="112" r="7" fill="#8C421E"/>
          `,
          aroog: `
            ${plateBase}
            <circle cx="100" cy="100" r="60" fill="#B86B2B" stroke="#7D4112" stroke-width="2.5"/>
            <line x1="60" y1="75" x2="140" y2="125" stroke="#6E350C" stroke-width="1.8"/>
            <line x1="60" y1="125" x2="140" y2="75" stroke="#6E350C" stroke-width="1.8"/>
            <line x1="100" y1="42" x2="100" y2="158" stroke="#6E350C" stroke-width="1.8"/>
            <circle cx="85" cy="95" r="8" fill="#C0392B"/>
            <circle cx="115" cy="105" r="8" fill="#C0392B"/>
            <circle cx="100" cy="80" r="4" fill="#2E6F3E"/>
          `,
          torshi_red: `
            ${plateBase}
            <rect x="68" y="58" width="64" height="86" rx="14" fill="#9E1933" stroke="#E0D6C8" stroke-width="3"/>
            <rect x="73" y="47" width="54" height="12" rx="4" fill="#C8963E" stroke="#8C6B11" stroke-width="1.5"/>
            <circle cx="88" cy="84" r="11" fill="#6E0D20"/>
            <circle cx="112" cy="94" r="10" fill="#F4A4B8"/>
            <circle cx="88" cy="116" r="10" fill="#F8CBD6"/>
            <circle cx="112" cy="122" r="9" fill="#6E0D20"/>
            <ellipse cx="100" cy="104" rx="6" ry="4" fill="#FFF5E4"/>
          `,
          torshi_cucumber: `
            ${plateBase}
            <rect x="68" y="58" width="64" height="86" rx="14" fill="#5C2C16" stroke="#E0D6C8" stroke-width="3"/>
            <rect x="73" y="47" width="54" height="12" rx="4" fill="#263228"/>
            <rect x="78" y="70" width="14" height="60" rx="7" fill="#557A2E" stroke="#355218" stroke-width="1.5"/>
            <line x1="85" y1="78" x2="85" y2="120" stroke="#A8432A" stroke-width="2.5" stroke-dasharray="3 2"/>
            <rect x="96" y="68" width="14" height="64" rx="7" fill="#668F38" stroke="#355218" stroke-width="1.5"/>
            <line x1="103" y1="76" x2="103" y2="122" stroke="#A8432A" stroke-width="2.5" stroke-dasharray="3 2"/>
            <rect x="113" y="74" width="12" height="54" rx="6" fill="#4D7028"/>
          `,
          torshi_cabbage: `
            ${plateBase}
            <rect x="68" y="58" width="64" height="86" rx="14" fill="#D99B26" stroke="#E0D6C8" stroke-width="3"/>
            <rect x="73" y="47" width="54" height="12" rx="4" fill="#A8432A"/>
            <path d="M76 80 Q100 72 124 84" stroke="#FFF4C2" stroke-width="6" stroke-linecap="round" fill="none"/>
            <path d="M76 98 Q100 90 124 102" stroke="#E65100" stroke-width="6" stroke-linecap="round" fill="none"/>
            <path d="M76 116 Q100 108 124 120" stroke="#2E7D32" stroke-width="5" stroke-linecap="round" fill="none"/>
            <circle cx="92" cy="130" r="4" fill="#C62828"/>
            <circle cx="110" cy="130" r="4" fill="#C62828"/>
          `,
          torshi_makdous: `
            ${plateBase}
            <rect x="68" y="58" width="64" height="86" rx="14" fill="#C9A236" stroke="#E0D6C8" stroke-width="3"/>
            <rect x="73" y="47" width="54" height="12" rx="4" fill="#C8963E"/>
            <ellipse cx="88" cy="86" rx="11" ry="17" fill="#3B1D36"/>
            <ellipse cx="112" cy="90" rx="11" ry="17" fill="#4A2444"/>
            <ellipse cx="90" cy="118" rx="11" ry="16" fill="#3B1D36"/>
            <ellipse cx="112" cy="120" rx="10" ry="15" fill="#4A2444"/>
            <circle cx="88" cy="86" r="3" fill="#A8432A"/>
            <circle cx="112" cy="90" r="3" fill="#A8432A"/>
          `,
          lahm_bi_ajeen: `
            ${plateBase}
            <circle cx="100" cy="100" r="64" fill="#E8C794" stroke="#C49A5B" stroke-width="2"/>
            <circle cx="100" cy="100" r="56" fill="#9E3B24"/>
            <circle cx="84" cy="84" r="4" fill="#2E7D32"/>
            <circle cx="116" cy="88" r="4" fill="#2E7D32"/>
            <circle cx="92" cy="116" r="4" fill="#2E7D32"/>
            <circle cx="112" cy="112" r="4" fill="#2E7D32"/>
            <ellipse cx="100" cy="98" rx="5" ry="2.5" fill="#FFF3D6"/>
          `,
          borek: `
            ${plateBase}
            <rect x="58" y="74" width="84" height="18" rx="8" transform="rotate(-12 100 83)" fill="#D99438" stroke="#9E6216" stroke-width="2"/>
            <rect x="58" y="96" width="84" height="18" rx="8" transform="rotate(-12 100 105)" fill="#E6A447" stroke="#9E6216" stroke-width="2"/>
            <rect x="64" y="118" width="76" height="17" rx="8" transform="rotate(-12 102 126)" fill="#D99438" stroke="#9E6216" stroke-width="2"/>
          `,
          lentil_soup: `
            ${plateBase}
            <circle cx="100" cy="100" r="62" fill="#D9822B"/>
            <circle cx="100" cy="100" r="56" fill="#E8983E"/>
            <circle cx="88" cy="90" r="8" fill="#F2DFC1"/>
            <circle cx="112" cy="94" r="8" fill="#F2DFC1"/>
            <circle cx="98" cy="114" r="8" fill="#F2DFC1"/>
            <path d="M114 70 A14 14 0 0 1 128 86 Z" fill="#F4D03F"/>
          `,
          bamya: `
            ${plateBase}
            <circle cx="100" cy="100" r="62" fill="#A82C1E"/>
            <circle cx="100" cy="100" r="55" fill="#C43B2B"/>
            <ellipse cx="84" cy="86" rx="12" ry="5" transform="rotate(30 84 86)" fill="#4B7A2C"/>
            <ellipse cx="114" cy="92" rx="12" ry="5" transform="rotate(-25 114 92)" fill="#4B7A2C"/>
            <ellipse cx="92" cy="116" rx="12" ry="5" transform="rotate(-15 92 116)" fill="#4B7A2C"/>
            <circle cx="110" cy="114" r="7" fill="#F7EFE0"/>
            <circle cx="96" cy="98" r="8" fill="#6E2C1B"/>
          `,
          kleicha: `
            ${plateBase}
            <circle cx="82" cy="86" r="24" fill="#DFA248" stroke="#9E681E" stroke-width="2"/>
            <circle cx="82" cy="86" r="14" fill="none" stroke="#6E3B16" stroke-width="3" stroke-dasharray="4 3"/>
            <circle cx="120" cy="96" r="22" fill="#E6AE58" stroke="#9E681E" stroke-width="2"/>
            <path d="M120 96 m-12 0 a12 12 0 1 0 24 0 a9 9 0 1 0 -18 0" fill="none" stroke="#5C2A12" stroke-width="3"/>
            <circle cx="98" cy="124" r="21" fill="#DFA248" stroke="#9E681E" stroke-width="2"/>
            <circle cx="98" cy="124" r="8" fill="#5C2A12"/>
          `,
          zarda: `
            ${plateBase}
            <circle cx="100" cy="100" r="62" fill="#F2B71D"/>
            <line x1="65" y1="100" x2="135" y2="100" stroke="#7E3517" stroke-width="3" stroke-linecap="round"/>
            <line x1="100" y1="65" x2="100" y2="135" stroke="#7E3517" stroke-width="3" stroke-linecap="round"/>
            <ellipse cx="82" cy="82" rx="6" ry="3" fill="#FFF8E7"/>
            <ellipse cx="118" cy="82" rx="6" ry="3" fill="#FFF8E7"/>
            <ellipse cx="82" cy="118" rx="6" ry="3" fill="#FFF8E7"/>
            <ellipse cx="118" cy="118" rx="6" ry="3" fill="#FFF8E7"/>
          `
        };

        const content = artMap[type] || artMap.kubba_saray;
        return `<svg viewBox="0 0 200 200" width="100%" height="100%" xmlns="http://www.w3.org/2000/svg">${content}</svg>`;
      }

      // -------------------------------------------------------------------
      // 3. قاعدة بيانات الوصفات الموصلية الشاملة (18 وصفة)
      // -------------------------------------------------------------------
      const RECIPES_DATA = [
        {
          id: 'kubba-saray',
          title: 'كبة السراي الموصلية المدورة',
          category: 'كُبب موصلية',
          difficulty: 'يحتاج خبرة',
          svgType: 'kubba_saray',
          description: 'سيدة المائدة الموصلية بلا منازع؛ أقراص رقيقة جداً من الجريش والبرغل الناعم محشوة باللحم المثروم باليد واللوز والصنوبر والبهارات الموصلية.',
          caloriesPerServing: 480,
          caloriesPer100g: 235,
          prepTimeText: '60 دقيقة',
          cookTimeText: '25 دقيقة',
          totalMinutes: 85,
          timerMinutes: 25,
          timeCategory: 'medium',
          servings: 6,
          ingredients: [
            { amount: 500, unit: 'غم', name: 'جريش ناعم خاص بالكبة الموصلية' },
            { amount: 250, unit: 'غم', name: 'برغل ناعم أسمر أو أبيض' },
            { amount: 750, unit: 'غم', name: 'لحم غنم مثروم ناعماً باليد (قيمة)' },
            { amount: 3, unit: 'حبة', name: 'بصل أبيض كبير مفروم ناعماً' },
            { amount: 50, unit: 'غم', name: 'لوز مقشر ومحمص وصنوبر' },
            { amount: 1.5, unit: 'ملعقة صغيرة', name: 'بهارات كبة موصلية (كبابة، دارسين، فلفل أسود)' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'ملح ناعم (حسب الرغبة)' },
            { amount: 2, unit: 'كوب', name: 'ماء بارد مثلج للعجن' }
          ],
          steps: [
            'يُغسل الجريش والبرغل سريعاً بالماء البارد ويُصفّى فوراً، ثم يُترك مدة 20 دقيقة ليتشرب الرطوبة.',
            'تُعجن العجينة باليد مع إضافة الملح ورشة كمون والماء البارد تدريجياً حتى تصبح عجينة ملساء متماسكة وقابلة للفتح الرقيق.',
            'لتحضير الحشوة: يُشوّح اللحم المثروم على نار متوسطة حتى ينشف ماؤه، ثم يُضاف البصل المفروم والبهارات والملح، وبعد النضج يُخلط مع اللوز والصنوبر ويُترك ليبرد تماماً.',
            'تُقسم العجينة إلى كرات متساوية، وتُفتح كل كرتين على كيس نايلون مبلل بالماء على شكل قرصين دائريين رقيقين جداً.',
            'تُوزع الحشوة الباردة بالتساوي على القرص الأول مع ترك الأطراف، ثم يُغطى بالقرص الثاني وتُضغط الحواف جيداً لإخراج الهواء.',
            'تُسلق الأقراص في قدر واسع من الماء المغلي المملح مدة 8-10 دقائق حتى تطفو، أو تُشوى بدهنها بقليل من السمن الحر.'
          ],
          secretTip: 'سر تماسك كبة السراي وعدم تشققها هو استخدام الماء المثلج أثناء العجن، والتأكد من أن الحشوة باردة تماماً وخالية من السوائل أو الدهون الزائدة قبل الحشو.'
        },
        {
          id: 'kubba-hamudh',
          title: 'كبة حامض بالشلقم الموصلية',
          category: 'كُبب موصلية',
          difficulty: 'متوسط',
          svgType: 'kubba_hamudh',
          description: 'أكلة شتوية موصلية دافئة تجمع بين كرات الكبة الطرية ومرق الشلغم (اللفت) الأحمر أو الأبيض الحامض بأوراق السلق وعصير الليمون.',
          caloriesPerServing: 410,
          caloriesPer100g: 165,
          prepTimeText: '45 دقيقة',
          cookTimeText: '40 دقيقة',
          totalMinutes: 85,
          timerMinutes: 40,
          timeCategory: 'medium',
          servings: 5,
          ingredients: [
            { amount: 400, unit: 'غم', name: 'جريش ناعم مع 100 غم برغل ناعم' },
            { amount: 400, unit: 'غم', name: 'لحم غنم مفروم للحشوة' },
            { amount: 4, unit: 'حبة', name: 'شلغم (لفت) مقطع مكعبات متوسطة' },
            { amount: 1, unit: 'باقة', name: 'أوراق سلق طازجة مفرومة خشناً' },
            { amount: 2, unit: 'ملعقة كبيرة', name: 'معجون طماطم موصلي مركز' },
            { amount: 0.5, unit: 'كوب', name: 'عصير ليمون حامض طازج (أو نومي بصرة)' },
            { amount: 2, unit: 'حبة', name: 'بصل مفروم ناعم' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'ملح وبهارات سبعة' }
          ],
          steps: [
            'تُعجن عجينة الجريش والبرغل مع قليل من الملح والماء حتى تتماسك وتُترك لترتاح 15 دقيقة.',
            'تُحضّر الحشوة بتقليب اللحم المفروم مع البصل والبهارات والملح حتى تنضج وتبرد.',
            'تُشكّل العجينة إلى كرات صغيرة الحجم وتُحشى باللحم وتُغلق بإحكام.',
            'في قدر عميق، يُقلّب البصل مع قليل من الزيت ثم يُضاف معجون الطماطم ومكعبات الشلغم وأوراق السلق.',
            'يُضاف الماء المغلي ويُترك المرق يغلي 20 دقيقة حتى ينضج الشلغم، ثم يُضاف عصير الليمون والملح.',
            'تُسقط كرات الكبة في المرق المغلي بهدوء وتُترك على نار متوسطة مدة 15 دقيقة حتى تنضج وتثخن المرقة.'
          ],
          secretTip: 'إضافة قطعة صغيرة من الشوندر (البنجر) مع الشلغم تمنح مرق كبة الحامض لوناً ياقوتياً ساحراً، ولا تُحرّك الكبة بالملعقة في أول 5 دقائق من إسقاطها في المرق حتى تتماسك قشرتها.'
        },
        {
          id: 'kubba-fried',
          title: 'كبة البرغل المقلية الموصلية',
          category: 'كُبب موصلية',
          difficulty: 'متوسط',
          svgType: 'kubba_fried',
          description: 'أقراص كبة مقرمشة ذهبية من الخارج وهشة من الداخل، محشوة باللحم المتبل والكشمش (الزبيب) واللوز المحمص.',
          caloriesPerServing: 520,
          caloriesPer100g: 290,
          prepTimeText: '40 دقيقة',
          cookTimeText: '20 دقيقة',
          totalMinutes: 60,
          timerMinutes: 20,
          timeCategory: 'medium',
          servings: 5,
          ingredients: [
            { amount: 400, unit: 'غم', name: 'برغل ناعم أسمر' },
            { amount: 200, unit: 'غم', name: 'جريش ناعم' },
            { amount: 1, unit: 'حبة', name: 'بطاطا مسلوقة صغيرة (لزيادة القرمشة)' },
            { amount: 450, unit: 'غم', name: 'لحم مفروم خشن قليلاً' },
            { amount: 2, unit: 'حبة', name: 'بصل مفروم' },
            { amount: 40, unit: 'غم', name: 'كشمش (زبيب) ولوز مقشر' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'كمون وبهار حلو وملح' },
            { amount: 2, unit: 'كوب', name: 'زيت نباتي غزير للقلي' }
          ],
          steps: [
            'يُنقع البرغل والجريش بالماء الدافئ مدة 15 دقيقة ثم يُعصر جيداً.',
            'تُهرس البطاطا المسلوقة وتُعجن مع البرغل والجريش والكمون والملح حتى نحصل على عجينة مطاطية ملساء.',
            'تُجهز الحشوة بتشويح اللحم والبصل والبهارات، ثم يُضاف اللوز المحمص والكشمش في الدقائق الأخيرة.',
            'تُكوّر العجينة وتُجوّف بالإصبع لتصبح رقيقة الجدار، ثم تُحشى وتُغلق بشكل بيضوي مدبب الأطراف.',
            'تُقلى في زيت غزير ساخن على نار متوسطة إلى عالية حتى تكتسب لوناً بنياً ذهبياً مقرمشاً.'
          ],
          secretTip: 'إضافة حبة بطاطا صغيرة مسلوقة إلى عجينة برغل القلي تمنع تفتت الكبة في الزيت وتمنحها قرمشة تدوم لساعات بعد القلي.'
        },
        {
          id: 'kubba-halab',
          title: 'كبة الحلب والرز الموصلية الصفراء',
          category: 'كُبب موصلية',
          difficulty: 'سهل',
          svgType: 'kubba_halab',
          description: 'كبة التمن الذهبية المتبلة بالكركم والزعفران، ذات القشرة الناعمة والحشوة الغنية باللحم والكرفس واللوز.',
          caloriesPerServing: 440,
          caloriesPer100g: 220,
          prepTimeText: '35 دقيقة',
          cookTimeText: '25 دقيقة',
          totalMinutes: 60,
          timerMinutes: 25,
          timeCategory: 'medium',
          servings: 5,
          ingredients: [
            { amount: 2, unit: 'كوب', name: 'رز عنبر أو بسمتي مغسول' },
            { amount: 1, unit: 'حبة', name: 'بطاطا متوسطة مقطعة مكعبات' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'كركم أصفر وملح' },
            { amount: 400, unit: 'غم', name: 'لحم مفروم للحشوة' },
            { amount: 2, unit: 'حبة', name: 'بصل مفروم' },
            { amount: 0.5, unit: 'كوب', name: 'كرفس مفروم ناعماً' },
            { amount: 40, unit: 'غم', name: 'لوز مقطع أنصاف' },
            { amount: 2, unit: 'كوب', name: 'زيت للقلي' }
          ],
          steps: [
            'يُسلق الرز مع مكعبات البطاطا والكركم والملح بكمية ماء تغمرهما بمقدار إصبع واحد حتى ينضجا تماماً ويتبخر الماء.',
            'يُهرس الرز والبطاطا وهو دافئ ويُعجن باليد المبللة بالزيت حتى يصبح عجينة صفراء ناعمة.',
            'تُطهى حشوة اللحم والبصل والبهارات، ثم يُضاف الكرفس واللوز المحمص بعد إطفاء النار.',
            'تُشكّل أقراص الكبة بيد مبللة بقليل من الماء أو الزيت، وتُحشى وتُغلق بإحكام.',
            'تُقلى في زيت حار وغزير حتى تتحمر وتُقدّم ساخنة مع الطرشي الموصلي.'
          ],
          secretTip: 'لا تضع الكرفس على النار مع الحشوة؛ بل أضفه بعد أن تبرد الحشوة قليلاً ليحتفظ بلونه الأخضر الزاهي ورائحته العطرية داخل الكبة.'
        },
        {
          id: 'dolma-mosuli',
          title: 'الدولمة الموصلية الحامضة بالضلوع',
          category: 'أطباق رئيسية',
          difficulty: 'متوسط',
          svgType: 'dolma',
          description: 'فخر الموائد الموصلية في الجمعات العائلية؛ تشكيلة من ورق العنب والسلق والبصل والباذنجان والفلفل المحشوة بالرز واللحم والمطبوخة فوق ضلوع الغنم.',
          caloriesPerServing: 560,
          caloriesPer100g: 195,
          prepTimeText: '60 دقيقة',
          cookTimeText: '75 دقيقة',
          totalMinutes: 135,
          timerMinutes: 75,
          timeCategory: 'long',
          servings: 6,
          ingredients: [
            { amount: 500, unit: 'غم', name: 'ضلوع لحم غنم طرية' },
            { amount: 300, unit: 'غم', name: 'ورق عنب طري وأوراق سلق' },
            { amount: 4, unit: 'حبة', name: 'بصل أبيض كبير (مفكك الطبقات للحشو)' },
            { amount: 4, unit: 'حبة', name: 'باذنجان صغير وكوسا محفورة' },
            { amount: 2.5, unit: 'كوب', name: 'رز قصير الحبة مغسول' },
            { amount: 400, unit: 'غم', name: 'لحم غنم مثروم باليد مع قليل من الليّة' },
            { amount: 3, unit: 'ملعقة كبيرة', name: 'معجون طماطم مع 2 ملعقة دبس رمان' },
            { amount: 0.5, unit: 'كوب', name: 'عصير ليمون حامض طازج وملح وبهار' }
          ],
          steps: [
            'تُخلط حشوة الدولمة: الرز المغسول، اللحم المثروم، لب الباذنجان والكوسا المفروم، بصل وثوم مفروم، طماطم مفرومة، معجون الطماطم، دبس الرمان، عصير الليمون، والملح والبهارات.',
            'تُرتب ضلوع الغنم المتبلة بالملح والفلفل في قاع قدر ثقيل مع سيقان السلق.',
            'يُحشى البصل والباذنجان والكوسا أولاً وتُرصّ فوق الضلوع، ثم يُلف ورق السلق وورق العنب وتُرصّ بإحكام في طبقات متناسقة.',
            'يُوضع صحن فخاري ثقيل فوق الدولمة لتثبيتها أثناء الغليان، ويُسكب فوقها مزيج من الماء الساخن ومعجون الطماطم وعصير الليمون والملح.',
            'تُترك على نار عالية مدة 15 دقيقة حتى تغلي، ثم تُخفف النار إلى هادئة جداً مدة 60 دقيقة حتى تنضج الضلوع وتتشرب النكهة.',
            'تُقلب الدولمة في صينية تقديم كبيرة وتُزين بحبات الرمان الطازج.'
          ],
          secretTip: 'الموصليون يضيفون القليل من السماق الموصلي المطحون وعصير الليمون الطبيعي مع دبس الرمان لخلق توازن فريد بين الحموضة واللذعة الحلوة الخفيفة.'
        },
        {
          id: 'quzi-mosuli',
          title: 'القوزي الموصلي بالتمن واللوز والزبيب',
          category: 'أطباق رئيسية',
          difficulty: 'متوسط',
          svgType: 'quzi',
          description: 'طبق الضيافة الملكي في الموصل؛ كتف أو رقبة غنم مطهوة ببطء حتى الذوبان، تُقدّم فوق تمن بالبهارات العطرية والشعرية المحمرة واللوز.',
          caloriesPerServing: 720,
          caloriesPer100g: 260,
          prepTimeText: '30 دقيقة',
          cookTimeText: '120 دقيقة',
          totalMinutes: 150,
          timerMinutes: 90,
          timeCategory: 'long',
          servings: 6,
          ingredients: [
            { amount: 1.5, unit: 'كغم', name: 'لحم غنم بعظمه (كتف أو رقبة أو موزات)' },
            { amount: 3, unit: 'كوب', name: 'رز بسمتي عنبر طويل الحبة' },
            { amount: 1, unit: 'كوب', name: 'شعرية محمرة بالسمن الحر' },
            { amount: 100, unit: 'غم', name: 'لوز مقشر مقلي وزبيب (كشمش)' },
            { amount: 4, unit: 'حبة', name: 'هيل صحيح، عود دارسين، ورق غار، نومي بصرة' },
            { amount: 2, unit: 'ملعقة كبيرة', name: 'سمن حر موصلي' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'بهارات قوزي (هيل مطحون، دارسين، كركم)' },
            { amount: 1.5, unit: 'ملعقة صغيرة', name: 'ملح' }
          ],
          steps: [
            'يُسلق لحم الغنم في قدر كبير مع البصل والهيل والدارسين وورق الغار والنومي بصرة مدة ساعة ونصف حتى ينضج تماماً ويصبح طرياً.',
            'يُرفع اللحم ويُدهن بمزيج من السمن الحر والبهارات والملح ويُحمّر في الفرن مدة 20 دقيقة حتى يكتسب لوناً محمراً شهياً.',
            'يُصفّى مرق اللحم ويُستخدم لطبخ الرز البسمتي المنقوع مع الهيل المطحون والملح والسمن الحر.',
            'تُحمّر الشعرية وتُطهى بقليل من المرق وتُخلط مع اللوز المقلي والزبيب وتُتبل برشة دارسين وهيل.',
            'يُسكب الرز في طبق التقديم الكبير، وتُوزع فوقه خلطة الشعرية والمكسرات، ثم تُوضع قطع القوزي المحمرة في الوسط.'
          ],
          secretTip: 'للحصول على رائحة القوزي الموصلي الأصيل، أضف رشة خفيفة من الهيل المطحون الطازج والدارسين (القرفة) إلى الشعرية والمكسرات قبل سكبها على الوجه.'
        },
        {
          id: 'pacha-mosuli',
          title: 'الباتشة الموصلية التقليدية',
          category: 'أطباق رئيسية',
          difficulty: 'يحتاج خبرة',
          svgType: 'pacha',
          description: 'الأكلة التراثية الصباحية الأشهر في أسواق الموصل القديمة؛ كروشات محشية بالرز واللحم والثوم مطهوة ببطء مع المقادم ولحم الرأس.',
          caloriesPerServing: 680,
          caloriesPer100g: 245,
          prepTimeText: '60 دقيقة',
          cookTimeText: '150 دقيقة',
          totalMinutes: 210,
          timerMinutes: 120,
          timeCategory: 'long',
          servings: 6,
          ingredients: [
            { amount: 1, unit: 'كغم', name: 'كرشة غنم منظفة ومقطعة مربعات للحشو' },
            { amount: 4, unit: 'قطعة', name: 'مقادم (كوارع) غنم ولحم رأس منظف' },
            { amount: 1.5, unit: 'كوب', name: 'رز قصير الحبة للحشو' },
            { amount: 300, unit: 'غم', name: 'لحم غنم مفروم مع الثوم والبهارات للحشو' },
            { amount: 1, unit: 'رأس', name: 'ثوم كامل مقشر' },
            { amount: 3, unit: 'حبة', name: 'نومي بصرة (ليمون مجفف) وورق غار' },
            { amount: 2, unit: 'رغيف', name: 'خبز تنور موصلي للتشريب' },
            { amount: 1.5, unit: 'ملعقة صغيرة', name: 'ملح وفلفل أسود وكركم' }
          ],
          steps: [
            'تُنظف الكرشة والمقادم جيداً بالملح والخل والليمون وتُغسل بالماء الدافئ.',
            'يُخلط الرز المغسول مع اللحم المفروم والثوم المهروس والملح والفلفل الأسود والكركم لتحضير حشوة الكروشات.',
            'تُخاط مربعات الكرشة على شكل جيوب وتُحشى ثلثيها فقط (لترك مجال لتمدد الرز) ثم تُغلق بإحكام.',
            'تُوضع المقادم ولحم الرأس والكروشات المحشية في قدر كبير وتُغمر بالماء مع النومي بصرة وورق الغار والثوم الصحيح.',
            'تُطهى على نار هادئة مدة ساعتين ونصف حتى تنضج تماماً ويصبح المرق غنياً.',
            'يُقطّع خبز التنور في أطباق التقديم ويُشرب بالمرق الساخن وتُصفّ فوقه الكروشات والمقادم مع الليمون والطرشي.'
          ],
          secretTip: 'لا تملأ الكروشات بالحشوة أكثر من ثلثي حجمها أبداً، واغرز فيها ثقباً صغيراً بإبرة نظيفة قبل السلق حتى لا تنفجر أثناء تمدد الرز.'
        },
        {
          id: 'aroog-mosuli',
          title: 'العروق الموصلية بالصينية',
          category: 'أطباق رئيسية',
          difficulty: 'سهل',
          svgType: 'aroog',
          description: 'فطيرة اللحم والبرغل والأعشاب الموصلية المخبوزة بالفرن؛ وجبة عائلية غنية بالبقدونس والكرفس والبهارات وتُقطع على شكل معينات.',
          caloriesPerServing: 430,
          caloriesPer100g: 240,
          prepTimeText: '30 دقيقة',
          cookTimeText: '35 دقيقة',
          totalMinutes: 65,
          timerMinutes: 35,
          timeCategory: 'medium',
          servings: 6,
          ingredients: [
            { amount: 500, unit: 'غم', name: 'لحم غنم مفروم مع قليل من الدهن' },
            { amount: 2, unit: 'كوب', name: 'جريش ناعم أو برغل ناعم منقوع 15 دقيقة' },
            { amount: 1, unit: 'كوب', name: 'طحين أسمر أو أبيض (لربط العجينة)' },
            { amount: 2, unit: 'حبة', name: 'بصل مفروم ناعماً' },
            { amount: 1, unit: 'حبة', name: 'طماطم مفرومة ناعماً' },
            { amount: 1, unit: 'باقة', name: 'كرفس وبقدونس مفروم ناعم' },
            { amount: 1.5, unit: 'ملعقة صغيرة', name: 'بهارات سبعة موصلية وكركم وملح' },
            { amount: 2, unit: 'ملعقة كبيرة', name: 'زيت أو سمن لدهن الصينية' }
          ],
          steps: [
            'يُعصر الجريش المنقوع جيداً من الماء ويُوضع في وعاء واسع.',
            'يُضاف اللحم المفروم والطحين والبصل والطماطم والكرفس والبقدونس والبهارات والملح.',
            'تُعجن المكونات باليد جيداً مدة 10 دقائق حتى تتجانس وتتشكل عجينة متماسكة.',
            'تُدهن صينية فرن دائرية بالسمن أو الزيت، وتُفرد العجينة بسماكة 1.5 سم بالتساوي.',
            'تُقطّع العجينة بالسكين قبل الخبز على شكل معينات (بقلاوة) وتُزين بشرائح الطماطم.',
            'تُخبز في فرن محمى مسبقاً على حرارة 200 درجة مئوية مدة 30-35 دقيقة حتى تنضج وتتحمر.'
          ],
          secretTip: 'تقطيع العروق بالسكين إلى معينات قبل إدخالها الفرن يساعد على نضجها من الداخل بسرعة ويسمح بتشرب السمن بين القطع.'
        },
        {
          id: 'torshi-red-mosuli',
          title: 'الطرشي الموصلي الأحمر بالشوندر والشلغم',
          category: 'مخللات وطرشي',
          difficulty: 'سهل',
          svgType: 'torshi_red',
          description: 'أشهر مخلل في كل بيت موصلي؛ يمتاز بلونه الأحمر الياقوتي الطبيعي من الشوندر (البنجر) وقرمشة الشلغم والقرنبيط والثوم.',
          caloriesPerServing: 45,
          caloriesPer100g: 32,
          prepTimeText: '30 دقيقة',
          cookTimeText: '7 - 10 أيام تخليل',
          totalMinutes: 10080,
          timerMinutes: 15,
          timeCategory: 'long',
          servings: 12,
          ingredients: [
            { amount: 1, unit: 'كغم', name: 'شلغم (لفت) أبيض طازج مقشر ومقطع أصابع' },
            { amount: 400, unit: 'غم', name: 'شوندر أحمر (بنجر) مقطع شرائح سميكة' },
            { amount: 500, unit: 'غم', name: 'زهرة (قرنبيط) مقطعة زهرات متوسطة' },
            { amount: 1, unit: 'رأس', name: 'ثوم مقشر فصوص كاملة' },
            { amount: 2, unit: 'لتر', name: 'ماء مغلي ومبرد تماماً' },
            { amount: 1.5, unit: 'كوب', name: 'خل أبيض طبيعي أو خل تفاح' },
            { amount: 4, unit: 'ملعقة كبيرة', name: 'ملح خشن صخري (غير مضاف إليه اليود)' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'سكر (لتسريع التخمر والحفاظ على القرمشة)' }
          ],
          steps: [
            'تُغسل الخضروات جيداً وتُجفف، ويُقطّع الشلغم والشوندر إلى شرائح أو أصابع متساوية السماكة.',
            'يُعقم مرطبان زجاجي كبير بالماء الساخن ويُجفف تماماً.',
            'تُرتب طبقات الشلغم والقرنبيط وفصوص الثوم في المرطبان، وتُوزع شرائح الشوندر الأحمر بين الطبقات وفي الأعلى.',
            'يُذاب الملح الصخري الخشن والسكر في الماء المغلي والمبرد تماماً، ثم يُضاف الخل ويُحرّك المحلول.',
            'يُسكب المحلول الملحي فوق الخضروات حتى يغمرها بالكامل مع ترك 2 سم من حافة المرطبان.',
            'يُغلق المرطبان بإحكام ويُحفظ في مكان معتدل الحرارة بعيداً عن الشمس المباشرة مدة 7 إلى 10 أيام حتى ينضج ويكتسب اللون الأحمر الغني.'
          ],
          secretTip: 'لضمان عدم ظهور طبقة بيضاء على وجه الطرشي، استخدم الملح الصخري الخشن حصراً (فالملح اليودي يسبب ليونة الخضار)، واستخدم ماءً مغلياً ومبرداً تماماً.'
        },
        {
          id: 'torshi-cucumber-medabas',
          title: 'طرشي الخيار والقثاء المحشي المدبّس',
          category: 'مخللات وطرشي',
          difficulty: 'متوسط',
          svgType: 'torshi_cucumber',
          description: 'الطرشي الموصلي الملكي المعتّق بخل التمر المدبس؛ خيار صغير وقثاء (تعروزي) محشي بالكرفس والثوم والفلفل الحار.',
          caloriesPerServing: 65,
          caloriesPer100g: 48,
          prepTimeText: '45 دقيقة',
          cookTimeText: '10 - 14 يوماً تخليل',
          totalMinutes: 14400,
          timerMinutes: 15,
          timeCategory: 'long',
          servings: 12,
          ingredients: [
            { amount: 1.5, unit: 'كغم', name: 'خيار ناعم صغير وقثاء (تعروزي) طري' },
            { amount: 1, unit: 'باقة', name: 'كرفس طازج مفروم ناعماً' },
            { amount: 1, unit: 'رأس', name: 'ثوم مفروم ناعماً' },
            { amount: 3, unit: 'قرن', name: 'فلفل أخضر أو أحمر حار مفروم' },
            { amount: 1, unit: 'لتر', name: 'خل تمر أسود عراقي أصلي' },
            { amount: 0.5, unit: 'كوب', name: 'دبس التمر (لإعطاء النكهة المدبسة المميزة)' },
            { amount: 4, unit: 'ملعقة كبيرة', name: 'ملح خشن للتسوية الأولية' },
            { amount: 1, unit: 'ملعقة كبيرة', name: 'بهارات طرشي موصلية (كزبرة يابسة، كمون، حلبة)' }
          ],
          steps: [
            'يُغسل الخيار والقثاء ويُشق كل حبة طولياً من المنتصف دون فصلها تماماً.',
            'تُنقع حبات الخيار والقثاء في ماء وملح خشن مدة يومين حتى يتغير لونها إلى الأصفر الزيتوني وتصبح مرنة للحشو، ثم تُصفى وتُجفف جيداً.',
            'تُخلط الحشوة: الكرفس المفروم، الثوم، الفلفل الحار، وقليل من بهارات الطرشي ورشة ملح.',
            'تُحشى كل حبة خيار أو قثاء بمقدار ملعقة صغيرة من الحشوة وتُرصّ عمودياً وبإحكام داخل مرطبان زجاجي جاف.',
            'يُخلط خل التمر الأسود مع دبس التمر وقليل من الماء المغلي المبرد (بنسبة 3 خل إلى 1 ماء) ويُسكب فوق المخلل حتى يغمره.',
            'يُحفظ في مكان بارد ومظلم مدة 10 أيام ليأخذ نكهة التمر المعتّق.'
          ],
          secretTip: 'المرحلة الأولى (التمليح المبدئي لمدة يومين قبل إضافة الخل) هي السر الذي يمنع انكماش الخيار ويحافظ على قرمشته القوية داخل خل التمر المدبس.'
        },
        {
          id: 'torshi-cabbage-carrot',
          title: 'مخلل اللهانة والجزر والفلفل الحار الأصفر',
          category: 'مخللات وطرشي',
          difficulty: 'سهل',
          svgType: 'torshi_cabbage',
          description: 'مخلل مقرمش ذهبي اللون متبل بالكركم والكزبرة اليابسة، مثالي بجانب الكُبب المقلية واللحم بعجين.',
          caloriesPerServing: 40,
          caloriesPer100g: 30,
          prepTimeText: '25 دقيقة',
          cookTimeText: '5 - 7 أيام تخليل',
          totalMinutes: 7200,
          timerMinutes: 10,
          timeCategory: 'long',
          servings: 10,
          ingredients: [
            { amount: 1, unit: 'حبة', name: 'لهانة (ملفوف) بيضاء متوسطة مقطعة شرائح' },
            { amount: 500, unit: 'غم', name: 'جزر مقطع شرائح دائرية أو أعواد' },
            { amount: 150, unit: 'غم', name: 'فلفل أخضر حار مقطع حلقات' },
            { amount: 1.5, unit: 'لتر', name: 'ماء مغلي ومبرد' },
            { amount: 1.5, unit: 'كوب', name: 'خل أبيض طبيعي' },
            { amount: 3.5, unit: 'ملعقة كبيرة', name: 'ملح خشن صخري' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'كركم مطحون (لإعطاء اللون الذهبي)' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'بذور كزبرة يابسة صحيحة' }
          ],
          steps: [
            'تُقطّع اللهانة إلى مربعات أو شرائح متوسطة ويُقطع الجزر إلى شرائح رفيعة نسبياً لينضج مع اللهانة في الوقت نفسه.',
            'تُخلط اللهانة والجزر والفلفل الحار مع بذور الكزبرة وتُرصّ في مرطبان معقم.',
            'يُخلط الماء المغلي المبرد مع الخل والملح الخشن والكركم حتى يذوب الملح تماماً.',
            'يُسكب المحلول الذهبي فوق الخضروات ويُضغط عليها بقطعة بلاستيكية أو ورقة لهانة كبيرة لإبقائها مغمورة تحت السائل.',
            'يُغلق المرطبان ويُترك 5 إلى 7 أيام في درجة حرارة الغرفة ليصبح جاهزاً للتقديم.'
          ],
          secretTip: 'وضع ورقة لهانة كبيرة كاملة في أعلى المرطبان فوق الخضروات المقطعة يعمل كحاجز طبيعي يمنع طفو القطع الصغيرة فوق سطح الخل.'
        },
        {
          id: 'torshi-makdous-mosuli',
          title: 'مخلل الباذنجان المحشي بالجوز والثوم (المكدوس)',
          category: 'مخللات وطرشي',
          difficulty: 'متوسط',
          svgType: 'torshi_makdous',
          description: 'باذنجان عجمي صغير مسلوق ومكبس بعناية، محشو بالجوز المفروم والفليفلة الحمراء والثوم ومحفوظ بزيت الزيتون الصافي.',
          caloriesPerServing: 185,
          caloriesPer100g: 210,
          prepTimeText: '50 دقيقة',
          cookTimeText: '14 يوماً كبس وتخليل',
          totalMinutes: 20160,
          timerMinutes: 20,
          timeCategory: 'long',
          servings: 10,
          ingredients: [
            { amount: 1.5, unit: 'كغم', name: 'باذنجان صغير الحجم خاص بالمكدوس' },
            { amount: 250, unit: 'غم', name: 'جوز (عين الجمل) مفروم خشناً' },
            { amount: 3, unit: 'ملعقة كبيرة', name: 'دبس فليفلة حمراء حلوة أو حارة' },
            { amount: 1, unit: 'رأس', name: 'ثوم مهروس' },
            { amount: 4, unit: 'ملعقة كبيرة', name: 'ملح خشن لتمليح الباذنجان' },
            { amount: 3, unit: 'كوب', name: 'زيت زيتون بكر صافي للغمر' }
          ],
          steps: [
            'تُزال التيجان الخضراء عن الباذنجان مع الإبقاء على القمع، ويُسلق في ماء مغلي مدة 15 دقيقة حتى يلين دون أن يتهرأ.',
            'يُصفّى الباذنجان ويُشق طولياً من الجنب، وتُوضع رشة ملح خشن داخل كل حبة.',
            'يُرصّ الباذنجان في مصفاة ويُوضع فوقه ثقل كبير مدة 3 أيام لتصفية كل قطرة ماء منه تماماً.',
            'تُخلط حشوة الجوز المفروم مع دبس الفليفلة والثوم المهروس ورشة ملح خفيفة.',
            'تُحشى حبات الباذنجان وتُرصّ في مرطبان جاف وتُقلب رأساً على عقب ليوم واحد للتأكد من عدم وجود أي رطوبة.',
            'يُعدل المرطبان ويُغمر بزيت الزيتون بالكامل ويُترك أسبوعين قبل الأكل.'
          ],
          secretTip: 'عدو المكدوس الوحيد هو قطرة الماء المتبقية؛ لذا فإن مرحلة الكبس بالثقل لمدة 3 أيام وتصفيته بعد الحشو تضمن بقاءه مقرمشاً لذيذاً طوال العام.'
        },
        {
          id: 'lahm-bi-ajeen-mosuli',
          title: 'اللحم بعجين الموصلي الرقيق (الصفيحة)',
          category: 'معجنات وفطائر',
          difficulty: 'متوسط',
          svgType: 'lahm_bi_ajeen',
          description: 'أقراص عجين رقيقة ومقرمشة الأطراف مغطاة بخلطة اللحم المثروم باليد والطماطم ودبس الرمان والصنوبر المحمص.',
          caloriesPerServing: 460,
          caloriesPer100g: 255,
          prepTimeText: '45 دقيقة',
          cookTimeText: '15 دقيقة',
          totalMinutes: 60,
          timerMinutes: 15,
          timeCategory: 'medium',
          servings: 5,
          ingredients: [
            { amount: 4, unit: 'كوب', name: 'طحين أبيض منخول' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'خميرة فورية مع نصف ملعقة سكر' },
            { amount: 1.5, unit: 'كوب', name: 'ماء دافئ للعجن و3 ملاعق زيت' },
            { amount: 500, unit: 'غم', name: 'لحم غنم مثروم ناعماً مع قليل من الليّة' },
            { amount: 2, unit: 'حبة', name: 'طماطم مفرومة ناعماً ومصفاة من الماء' },
            { amount: 2, unit: 'حبة', name: 'بصل مفروم ناعم مع باقة بقدونس' },
            { amount: 2, unit: 'ملعقة كبيرة', name: 'دبس رمان وملعقة معجون طماطم' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'ملح وبهارات سبعة وصنوبر للتزيين' }
          ],
          steps: [
            'تُعجن مكونات العجينة (الطحين، الخميرة، السكر، الملح، الزيت، والماء الدافئ) حتى تصبح ناعمة وتُترك تختمر 30 دقيقة.',
            'تُخلط مكونات الحشوة باليد جيداً: اللحم المثروم، الطماطم، البصل، البقدونس، دبس الرمان، معجون الطماطم، والبهارات.',
            'تُقسم العجينة إلى كرات صغيرة وتُرقّ بالنشابة إلى أقراص رقيقة جداً.',
            'تُفرد طبقة رقيقة من خليط اللحم على كل قرص مع الضغط عليها لتلتصق بالعجين، ويُوزع الصنوبر على الوجه.',
            'تُخبز في فرن حار جداً (240 درجة مئوية) على الرف السفلي مدة 8-10 دقائق حتى تتحمر الحواف وينضج اللحم.'
          ],
          secretTip: 'سر نجاح اللحم بعجين الموصلي هو تصفية الطماطم والبصل من السوائل الزائدة قبل خلطها باللحم، والخبز على حرارة عالية جداً ليبقى العجين هشاً دون أن يجف اللحم.'
        },
        {
          id: 'borek-mosuli',
          title: 'البورك الموصلي المقرمش باللحم والكرفس',
          category: 'معجنات وفطائر',
          difficulty: 'سهل',
          svgType: 'borek',
          description: 'لفائف عجين رقيقة مقرمشة محشوة باللحم المفروم المتبل والبصل والكرفس الأخضر، لا تغيب عن موائد رمضان والضيافة.',
          caloriesPerServing: 390,
          caloriesPer100g: 280,
          prepTimeText: '30 دقيقة',
          cookTimeText: '15 دقيقة',
          totalMinutes: 45,
          timerMinutes: 15,
          timeCategory: 'fast',
          servings: 6,
          ingredients: [
            { amount: 3, unit: 'كوب', name: 'طحين أبيض مع 2 ملعقة نشا (للقرمشة)' },
            { amount: 1.25, unit: 'كوب', name: 'ماء دافئ مع 3 ملاعق زيت وملح' },
            { amount: 400, unit: 'غم', name: 'لحم غنم أو بقر مفروم' },
            { amount: 2, unit: 'حبة', name: 'بصل مفروم ناعم' },
            { amount: 0.75, unit: 'كوب', name: 'كرفس طازج مفروم ناعم' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'فلفل أسود وبهار حلو وملح' },
            { amount: 2, unit: 'كوب', name: 'زيت للقلي' }
          ],
          steps: [
            'يُعجن الطحين مع النشا والملح والزيت والماء حتى تتكون عجينة متماسكة، وتُترك لترتاح 20 دقيقة.',
            'يُقلّب اللحم المفروم مع البصل والبهارات على النار حتى ينضج ويجف ماؤه، ثم يُضاف الكرفس بعد أن يبرد.',
            'تُفرد العجينة إلى طبقة رقيقة جداً وتُقطّع إلى مستطيلات أو دوائر.',
            'تُوضع ملعقة من الحشوة وتُلفّ على شكل أصابع مع لصق الطرف بقليل من الماء والطحين.',
            'تُقلى في زيت ساخن متوسط الحرارة حتى تكتسب لوناً ذهبياً مقرمشاً.'
          ],
          secretTip: 'إضافة ملعقتين كبيرتين من النشا إلى طحين عجينة البورك تمنحها فقاعات مقرمشة وتمنع امتصاصها للزيت أثناء القلي.'
        },
        {
          id: 'lentil-soup-kubba',
          title: 'شوربة العدس الموصلية بالكبة الصغيرة',
          category: 'شوربات ويخنات',
          difficulty: 'سهل',
          svgType: 'lentil_soup',
          description: 'شوربة عدس مخملية دافئة بالكمون والكركم تسبح فيها كرات صغيرة من كبة الجريش، تُقدّم مع عصير الليمون الطازج.',
          caloriesPerServing: 310,
          caloriesPer100g: 120,
          prepTimeText: '20 دقيقة',
          cookTimeText: '25 دقيقة',
          totalMinutes: 45,
          timerMinutes: 25,
          timeCategory: 'fast',
          servings: 5,
          ingredients: [
            { amount: 1.5, unit: 'كوب', name: 'عدس أصفر مجروش مغسول جيداً' },
            { amount: 200, unit: 'غم', name: 'عجينة جريش مع 100 غم لحم مفروم (للكبة الصغيرة)' },
            { amount: 1, unit: 'حبة', name: 'بصل مفروم ناعم' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'كمون مطحون ونصف ملعقة كركم' },
            { amount: 2, unit: 'ملعقة كبيرة', name: 'زيت زيتون أو سمن' },
            { amount: 6, unit: 'كوب', name: 'ماء أو مرق دجاج/لحم' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'ملح وعصير ليمون للتقديم' }
          ],
          steps: [
            'يُشوّح البصل المفروم بالسمن حتى يذبل، ثم يُضاف العدس المغسول والكركم والماء الساخن.',
            'يُترك العدس يغلي على نار متوسطة مدة 20 دقيقة حتى ينضج تماماً، ثم يُهرس بالخلاط ليصبح ناعماً.',
            'تُحضّر كرات كبة صغيرة جداً بحجم حبة البندق من عجينة الجريش وتحشى بقليل من اللحم المفروم.',
            'تُسقط كرات الكبة الصغيرة في شوربة العدس المغلية وتُترك 10 دقائق حتى تطفو وتنضج.',
            'يُضاف الملح والكمون في الدقائق الأخيرة وتُقدّم ساخنة مع الليمون.'
          ],
          secretTip: 'لا تُضف الكمون إلى شوربة العدس في بداية الغليان لأنه قد يسبب مرارة خفيفة؛ أضفه في آخر 3 دقائق ليحافظ على نكهته العطرية.'
        },
        {
          id: 'bamya-mosuli',
          title: 'مرق البامية الموصلية باللحم والثوم',
          category: 'شوربات ويخنات',
          difficulty: 'سهل',
          svgType: 'bamya',
          description: 'يخنة البامية الموصلية الناعمة المطبوخة بعصير الطماطم الطازج ولحم الغنم وفصوص الثوم الكاملة، تُقدّم مع التمن بالشعرية.',
          caloriesPerServing: 340,
          caloriesPer100g: 135,
          prepTimeText: '25 دقيقة',
          cookTimeText: '40 دقيقة',
          totalMinutes: 65,
          timerMinutes: 40,
          timeCategory: 'medium',
          servings: 5,
          ingredients: [
            { amount: 600, unit: 'غم', name: 'بامية خضراء ناعمة مقمعة' },
            { amount: 500, unit: 'غم', name: 'لحم غنم مقطع مكعبات مع العظم' },
            { amount: 500, unit: 'غم', name: 'طماطم طازجة معصورة ومصفاة' },
            { amount: 2, unit: 'ملعقة كبيرة', name: 'معجون طماطم' },
            { amount: 1, unit: 'رأس', name: 'ثوم مقشر فصوص صحيحة' },
            { amount: 2, unit: 'ملعقة كبيرة', name: 'سمن أو زيت' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'ملح وعصير نصف ليمونة' }
          ],
          steps: [
            'يُسلق لحم الغنم حتى ينضج ثلاثة أرباع نضج مع الاحتفاظ بالمرق.',
            'في قدر الطبخ، يُحمّر اللحم المسلوق مع فصوص الثوم الصحيحة بالسمن مدة 3 دقائق.',
            'تُضاف البامية المقمعة وتُقلّب برفق مع اللحم والثوم مدة 5 دقائق دون كسر حبات البامية.',
            'يُضاف معجون الطماطم وعصير الطماطم الطازج ومرق اللحم وتُترك على نار هادئة مدة 30 دقيقة حتى تتسبك المرقة.',
            'يُضاف الملح وعصير الليمون قبل إطفاء النار بخمس دقائق.'
          ],
          secretTip: 'تقليب البامية بالسمن مع الثوم قبل إضافة الطماطم يغلف مسامها ويمنع خروج المادة اللزجة منها أثناء الغليان.'
        },
        {
          id: 'kleicha-mosuli',
          title: 'الكليجة الموصلية بالتمر والجوز والهيل',
          category: 'حلويات ومخبوزات',
          difficulty: 'متوسط',
          svgType: 'kleicha',
          description: 'معجنات العيد والضيافة الموصلية الفاخرة؛ عجينة هشة معطرة بالحوايج والهيل ومحشوة بالتمر المعجون بالسمن أو الجوز المطحون.',
          caloriesPerServing: 320,
          caloriesPer100g: 410,
          prepTimeText: '50 دقيقة',
          cookTimeText: '20 دقيقة',
          totalMinutes: 70,
          timerMinutes: 20,
          timeCategory: 'medium',
          servings: 10,
          ingredients: [
            { amount: 5, unit: 'كوب', name: 'طحين أبيض فاخر' },
            { amount: 1.5, unit: 'كوب', name: 'سمن حر موصلي أو زبدة مذابة دافئة' },
            { amount: 1, unit: 'كوب', name: 'حليب دافئ للعجن' },
            { amount: 1, unit: 'ملعقة كبيرة', name: 'خميرة فورية مع 2 ملعقة سكر' },
            { amount: 1, unit: 'ملعقة كبيرة', name: 'بهارات كليجة (هيل مطحون، حبة حلوة، محلب)' },
            { amount: 500, unit: 'غم', name: 'معجون تمر منزوع النوى مع ملعقة سمن وهيل' },
            { amount: 200, unit: 'غم', name: 'جوز مفروم مع 3 ملاعق سكر وهيل (للحشوة الثانية)' },
            { amount: 1, unit: 'حبة', name: 'صفار بيضة مع ملعقة حليب لدهن الوجه' }
          ],
          steps: [
            'يُفرك الطحين مع السمن الدافئ وبهارات الكليجة بأطراف الأصابع مدة 10 دقائق حتى يتشرب الطحين الدهن تماماً (مرحلة البسّ).',
            'تُذاب الخميرة والسكر في الحليب الدافئ وتُضاف إلى الطحين وتُعجن برفق دون مبالغة حتى تتلم العجينة وتُترك ترتاح 30 دقيقة.',
            'تُشكّل الكليجة إما على شكل لفائف حلزونية محشوة بالتمر (أم التمر) أو أقراص منقوشة محشوة بالجوز والهيل.',
            'تُصفّ القطع في صينية وتُدهن بخليط صفار البيض والحليب وتُرش بالسمسم.',
            'تُخبز في فرن محمى على 190 درجة مئوية مدة 15-20 دقيقة حتى تكتسب لوناً ذهبياً شهياً.'
          ],
          secretTip: 'لا تعجن الكليجة بقوة بعد إضافة الحليب؛ بل لمّ العجينة لماً فقط حتى لا يتكون الجلوتين وتصبح قاسية، فسر هشاشتها هو فرك الطحين بالسمن في البداية.'
        },
        {
          id: 'zarda-mosuli',
          title: 'الزردة الموصلية بالزعفران والدارسين',
          category: 'حلويات ومخبوزات',
          difficulty: 'سهل',
          svgType: 'zarda',
          description: 'حلوى المناسبات السعيدة في الموصل؛ مهلبية التمن الذهبية المعطرة بالزعفران والهيل وماء الورد والمزينة بخطوط الدارسين واللوز.',
          caloriesPerServing: 295,
          caloriesPer100g: 185,
          prepTimeText: '15 دقيقة',
          cookTimeText: '35 دقيقة',
          totalMinutes: 50,
          timerMinutes: 35,
          timeCategory: 'medium',
          servings: 6,
          ingredients: [
            { amount: 1, unit: 'كوب', name: 'رز عنبر قصير الحبة منقوع ساعة' },
            { amount: 5, unit: 'كوب', name: 'ماء للسلق' },
            { amount: 1.25, unit: 'كوب', name: 'سكر أبيض (حسب الرغبة)' },
            { amount: 0.5, unit: 'ملعقة صغيرة', name: 'زعفران منقوع في ملعقتي ماء ورد' },
            { amount: 0.5, unit: 'ملعقة صغيرة', name: 'هيل مطحون ناعم' },
            { amount: 2, unit: 'ملعقة كبيرة', name: 'زبدة أو سمن' },
            { amount: 1, unit: 'ملعقة صغيرة', name: 'دارسين (قرفة) مطحونة ولوز مقشر للتزيين' }
          ],
          steps: [
            'يُوضع الرز المنقوع مع الماء في قدر على نار متوسطة ويُترك يغلي مع التحريك المستمر حتى تتفتح حبات الرز وتنهرس تماماً.',
            'يُهرس المزيج بالخلاط اليدوي للحصول على قوام كريمي ناعم.',
            'يُضاف السكر والزعفران المنقوع بماء الورد والهيل المطحون وتُقلّب على نار هادئة مدة 10 دقائق حتى يثخن القوام.',
            'تُضاف الزبدة في الدقيقة الأخيرة لإعطاء لمعان ذهبي جذاب.',
            'تُسكب الزردة في أطباق التقديم وتُزين بخطوط هندسية من الدارسين واللوز المقشر.'
          ],
          secretTip: 'إضافة السكر قبل نضج حبات الرز تماماً يجعل حبة الرز تقسو ولا تتفتح؛ لذا انتظر حتى ينهرس الرز بالكامل ثم أضف السكر والزعفران.'
        }
      ];

      // -------------------------------------------------------------------
      // 4. الأقسام الثمانية (الكل + المفضلة + 6 أقسام رئيسية)
      // -------------------------------------------------------------------
      const CATEGORIES = [
        { id: 'all', label: 'الكل' },
        { id: 'favorites', label: 'المفضلة' },
        { id: 'كُبب موصلية', label: 'الكُبب الموصلية' },
        { id: 'أطباق رئيسية', label: 'الأطباق الرئيسية والرز' },
        { id: 'مخللات وطرشي', label: 'المخللات والطرشي الموصلي' },
        { id: 'معجنات وفطائر', label: 'المعجنات والفطائر' },
        { id: 'شوربات ويخنات', label: 'الشوربات واليخنات' },
        { id: 'حلويات ومخبوزات', label: 'الحلويات والمخبوزات' }
      ];

      // -------------------------------------------------------------------
      // 5. حالة التطبيق (Application State)
      // -------------------------------------------------------------------
      const state = {
        selectedCategory: 'all',
        favorites: safeGetJSON('aldhawq_alrafi_favs_v2', []),
        sofraItems: safeGetJSON('aldhawq_alrafi_sofra_v2', []),
        guestCount: 4,
        currentRecipe: null,
        multiplier: 1,
        checkedIngredients: {},
        completedSteps: {},
        timerSeconds: 1500,
        timerInitialSeconds: 1500,
        timerInterval: null,
        timerRunning: false
      };

      // -------------------------------------------------------------------
      // 6. نظام الإشعارات والصوت (Toast & Web Audio API)
      // -------------------------------------------------------------------
      function showToast(text, type = 'success') {
        const container = document.getElementById('toastContainer');
        const el = document.createElement('div');
        el.className = 'toast-msg' + (type === 'info' ? ' info' : '');
        el.textContent = text;
        container.appendChild(el);
        window.requestAnimationFrame(() => {
          el.classList.add('show');
        });
        window.setTimeout(() => {
          el.classList.remove('show');
          window.setTimeout(() => {
            if (el.parentNode) el.parentNode.removeChild(el);
          }, 260);
        }, 2800);
      }

      function playWebAudioChime() {
        try {
          const AudioContextClass = window.AudioContext || window.webkitAudioContext;
          if (!AudioContextClass) return;
          const ctx = new AudioContextClass();
          const notes = [523.25, 659.25, 783.99, 1046.5];
          notes.forEach((freq, idx) => {
            const osc = ctx.createOscillator();
            const gain = ctx.createGain();
            osc.type = 'sine';
            osc.frequency.setValueAtTime(freq, ctx.currentTime + idx * 0.22);
            gain.gain.setValueAtTime(0.16, ctx.currentTime + idx * 0.22);
            gain.gain.exponentialRampToValueAtTime(0.001, ctx.currentTime + idx * 0.22 + 0.55);
            osc.connect(gain);
            gain.connect(ctx.destination);
            osc.start(ctx.currentTime + idx * 0.22);
            osc.stop(ctx.currentTime + idx * 0.22 + 0.55);
          });
        } catch (err) {
          // تجاهل في حال حظر الصوت
        }
      }

      function copyTextToClipboard(text, successMsg) {
        const textarea = document.createElement('textarea');
        textarea.value = text;
        textarea.style.position = 'fixed';
        textarea.style.opacity = '0';
        document.body.appendChild(textarea);
        textarea.select();
        try {
          document.execCommand('copy');
          showToast(successMsg);
        } catch (err) {
          showToast('تعذر النسخ التلقائي', 'info');
        }
        document.body.removeChild(textarea);
      }

      // -------------------------------------------------------------------
      // 7. بناء شريط الأقسام والبطاقات والتصفية
      // -------------------------------------------------------------------
      function renderCategoryTabs() {
        const container = document.getElementById('categoryTabs');
        container.innerHTML = CATEGORIES.map((cat) => {
          let count = 0;
          if (cat.id === 'all') {
            count = RECIPES_DATA.length;
          } else if (cat.id === 'favorites') {
            count = state.favorites.length;
          } else {
            count = RECIPES_DATA.filter((r) => r.category === cat.id).length;
          }
          const activeClass = state.selectedCategory === cat.id ? ' active' : '';
          return `
            <button type="button" class="cat-tab${activeClass}" data-action="select-category" data-category="${cat.id}">
              <span>${cat.label}</span>
              <span class="cat-tab-count">${count}</span>
            </button>
          `;
        }).join('');

        // مزامنة زر المفضلة في الشريط العلوي
        const headerFavBtn = document.getElementById('headerFavBtn');
        if (state.selectedCategory === 'favorites') {
          headerFavBtn.classList.add('active');
        } else {
          headerFavBtn.classList.remove('active');
        }
      }

      function applyFilters() {
        const searchInput = document.getElementById('searchInput');
        const query = searchInput.value.trim().toLowerCase();
        const calorieFilter = document.getElementById('calorieFilter').value;
        const timeFilter = document.getElementById('timeFilter').value;
        const sortBy = document.getElementById('sortSelect').value;

        const clearBtn = document.getElementById('clearSearchBtn');
        if (query.length > 0) {
          clearBtn.classList.remove('hidden');
        } else {
          clearBtn.classList.add('hidden');
        }

        const filtered = RECIPES_DATA.filter((recipe) => {
          if (state.selectedCategory === 'favorites') {
            if (!state.favorites.includes(recipe.id)) return false;
          } else if (state.selectedCategory !== 'all') {
            if (recipe.category !== state.selectedCategory) return false;
          }

          if (query) {
            const matchTitle = recipe.title.toLowerCase().includes(query);
            const matchDesc = recipe.description.toLowerCase().includes(query);
            const matchIng = recipe.ingredients.some((i) => i.name.toLowerCase().includes(query));
            if (!matchTitle && !matchDesc && !matchIng) return false;
          }

          if (calorieFilter === 'low' && recipe.caloriesPerServing >= 350) return false;
          if (calorieFilter === 'medium' && (recipe.caloriesPerServing < 350 || recipe.caloriesPerServing > 550)) return false;
          if (calorieFilter === 'high' && recipe.caloriesPerServing <= 550) return false;

          if (timeFilter !== 'all' && recipe.timeCategory !== timeFilter) return false;

          return true;
        });

        if (sortBy === 'calories-asc') {
          filtered.sort((a, b) => a.caloriesPerServing - b.caloriesPerServing);
        } else if (sortBy === 'calories-desc') {
          filtered.sort((a, b) => b.caloriesPerServing - a.caloriesPerServing);
        } else if (sortBy === 'time-asc') {
          filtered.sort((a, b) => a.totalMinutes - b.totalMinutes);
        }

        const headingEl = document.getElementById('currentCategoryTitle');
        if (state.selectedCategory === 'all') {
          headingEl.textContent = 'جميع الوصفات والمخللات الموصلية';
        } else if (state.selectedCategory === 'favorites') {
          headingEl.textContent = 'وصفاتي الموصلية المفضلة';
        } else {
          headingEl.textContent = `قسم: ${state.selectedCategory}`;
        }

        document.getElementById('resultsCounterText').textContent = `تم العثور على ${filtered.length} وصفة موصلية`;
        renderRecipesGrid(filtered);
      }

      function renderRecipesGrid(recipes) {
        const grid = document.getElementById('recipesGrid');
        const emptyState = document.getElementById('emptyState');

        if (recipes.length === 0) {
          grid.innerHTML = '';
          emptyState.classList.remove('hidden');
          return;
        }

        emptyState.classList.add('hidden');
        grid.innerHTML = recipes.map((recipe, idx) => {
          const isFav = state.favorites.includes(recipe.id);
          const inSofra = state.sofraItems.some((item) => item.id === recipe.id);

          let diffClass = 'diff-easy';
          if (recipe.difficulty === 'متوسط') diffClass = 'diff-medium';
          if (recipe.difficulty === 'يحتاج خبرة') diffClass = 'diff-expert';

          return `
            <article class="recipe-card" style="animation-delay: ${Math.min(idx * 35, 280)}ms;">
              <div class="card-visual" data-action="open-recipe" data-id="${recipe.id}">
                <span class="card-cat-badge">${recipe.category}</span>
                <button type="button" class="card-fav-btn${isFav ? ' is-fav' : ''}" data-action="toggle-fav" data-id="${recipe.id}" title="حفظ في المفضلة">
                  <svg width="19" height="19" viewBox="0 0 24 24" fill="${isFav ? 'currentColor' : 'none'}" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12z" />
                  </svg>
                </button>
                <div class="card-svg-box">${getDishSVG(recipe.svgType)}</div>
              </div>

              <div class="card-body">
                <div class="card-meta-top">
                  <span class="diff-badge ${diffClass}">${recipe.difficulty}</span>
                  <span class="servings-text">يكفي ${recipe.servings} حصص</span>
                </div>

                <h3 class="card-title" data-action="open-recipe" data-id="${recipe.id}">${recipe.title}</h3>
                <p class="card-desc">${recipe.description}</p>

                <div class="card-metrics">
                  <div class="metric-pill">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#A8432A" stroke-width="2">
                      <path stroke-linecap="round" stroke-linejoin="round" d="M15.362 5.214A8.252 8.252 0 0112 21 8.25 8.25 0 016.038 7.048 8.287 8.287 0 009 9.6a8.983 8.983 0 013.361-6.867 8.21 8.21 0 003 2.48z" />
                    </svg>
                    <div>
                      <span class="metric-label">السعرات/حصة</span>
                      <span class="metric-val">${recipe.caloriesPerServing} سعرة</span>
                    </div>
                  </div>
                  <div class="metric-pill">
                    <svg width="16" height="16" viewBox="0 0 24 24" fill="none" stroke="#263228" stroke-width="2">
                      <circle cx="12" cy="12" r="9"/><path d="M12 7v5l3 2" stroke-linecap="round"/>
                    </svg>
                    <div>
                      <span class="metric-label">الاستواء/التخليل</span>
                      <span class="metric-val">${recipe.cookTimeText}</span>
                    </div>
                  </div>
                </div>

                <div class="card-actions">
                  <button type="button" class="btn-open-recipe" data-action="open-recipe" data-id="${recipe.id}">
                    طريقة التحضير والمقادير
                  </button>
                  <button type="button" class="btn-add-sofra-sm${inSofra ? ' in-sofra' : ''}" data-action="add-sofra" data-id="${recipe.id}" title="أضف لحاسبة السفرة">
                    <svg width="19" height="19" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.3">
                      <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
                    </svg>
                  </button>
                </div>
              </div>
            </article>
          `;
        }).join('');
      }

      // -------------------------------------------------------------------
      // 8. إدارة المفضلة (Favorites)
      // -------------------------------------------------------------------
      function toggleFavorite(recipeId) {
        const index = state.favorites.indexOf(recipeId);
        if (index === -1) {
          state.favorites.push(recipeId);
          showToast('تم حفظ الوصفة في قائمة المفضلة');
        } else {
          state.favorites.splice(index, 1);
          showToast('تمت إزالة الوصفة من المفضلة', 'info');
        }
        safeSetJSON('aldhawq_alrafi_favs_v2', state.favorites);
        updateBadges();
        renderCategoryTabs();
        applyFilters();
        if (state.currentRecipe && state.currentRecipe.id === recipeId) {
          updateModalFavState();
        }
      }

      function updateBadges() {
        document.getElementById('favCountBadge').textContent = state.favorites.length;
        const totalSofra = state.sofraItems.reduce((acc, item) => acc + item.portions, 0);
        document.getElementById('sofraCountBadge').textContent = totalSofra;
      }

      function updateModalFavState() {
        if (!state.currentRecipe) return;
        const isFav = state.favorites.includes(state.currentRecipe.id);
        const btn = document.getElementById('modalFavBtn');
        const icon = document.getElementById('modalFavIcon');
        if (isFav) {
          btn.classList.add('is-fav');
          icon.setAttribute('fill', 'currentColor');
        } else {
          btn.classList.remove('is-fav');
          icon.setAttribute('fill', 'none');
        }
      }

      // -------------------------------------------------------------------
      // 9. نافذة تفاصيل الوصفة التعليمية والمؤقت ومضاعف الكمية
      // -------------------------------------------------------------------
      function formatScaledQuantity(value) {
        const rounded = Math.round(value * 100) / 100;
        const whole = Math.floor(rounded);
        const frac = Math.round((rounded - whole) * 100);
        let fracLabel = '';
        if (frac === 25) fracLabel = '¼';
        else if (frac === 50) fracLabel = '½';
        else if (frac === 75) fracLabel = '¾';
        else if (frac > 0) return String(rounded);

        if (whole === 0 && fracLabel) return fracLabel;
        if (whole > 0 && fracLabel) return `${whole} و ${fracLabel}`;
        return String(whole);
      }

      function openRecipeModal(recipeId) {
        const recipe = RECIPES_DATA.find((r) => r.id === recipeId);
        if (!recipe) return;

        state.currentRecipe = recipe;
        state.multiplier = 1;
        state.checkedIngredients = {};
        state.completedSteps = {};

        document.getElementById('modalCategoryBadge').textContent = recipe.category;
        document.getElementById('modalDifficultyBadge').textContent = `المستوى: ${recipe.difficulty}`;
        document.getElementById('modalIllustration').innerHTML = getDishSVG(recipe.svgType);
        document.getElementById('modalTitle').textContent = recipe.title;
        document.getElementById('modalDescription').textContent = recipe.description;
        document.getElementById('modalCaloriesServing').textContent = `${recipe.caloriesPerServing} سعرة`;
        document.getElementById('modalCalories100g').textContent = `${recipe.caloriesPer100g} سعرة`;
        document.getElementById('modalPrepTime').textContent = recipe.prepTimeText;
        document.getElementById('modalCookTime').textContent = recipe.cookTimeText;
        document.getElementById('modalSecretTip').textContent = recipe.secretTip;

        updateModalFavState();
        updateMultiplierUI();
        renderModalIngredients();
        renderModalSteps();

        stopTimer();
        state.timerInitialSeconds = (recipe.timerMinutes || 20) * 60;
        state.timerSeconds = state.timerInitialSeconds;
        updateTimerDisplay();
        document.getElementById('timerHintText').textContent =
          recipe.category === 'مخللات وطرشي'
            ? 'مؤقت لتحضير المحلول الملحي والتعقيم'
            : `مدة الطهي المقترحة: ${recipe.timerMinutes} دقيقة`;

        document.getElementById('recipeModal').classList.remove('hidden');
        document.body.style.overflow = 'hidden';
      }

      function closeRecipeModal() {
        stopTimer();
        document.getElementById('recipeModal').classList.add('hidden');
        document.body.style.overflow = '';
      }

      function updateMultiplierUI() {
        document.querySelectorAll('.mult-btn').forEach((btn) => {
          const m = Number(btn.getAttribute('data-mult'));
          if (m === state.multiplier) {
            btn.classList.add('active');
          } else {
            btn.classList.remove('active');
          }
        });
        if (state.currentRecipe) {
          document.getElementById('servingsLabel').textContent =
            `تكفي لـ ${state.currentRecipe.servings * state.multiplier} حصص`;
        }
      }

      function renderModalIngredients() {
        const recipe = state.currentRecipe;
        if (!recipe) return;

        let checkedCount = 0;
        const listEl = document.getElementById('modalIngredientsList');

        listEl.innerHTML = recipe.ingredients.map((ing, idx) => {
          const isChecked = Boolean(state.checkedIngredients[idx]);
          if (isChecked) checkedCount++;
          const qtyText = formatScaledQuantity(ing.amount * state.multiplier);

          return `
            <li class="ingredient-item${isChecked ? ' checked' : ''}" data-action="toggle-ing" data-index="${idx}">
              <span class="check-box">
                ${isChecked ? '<svg width="13" height="13" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="3"><path stroke-linecap="round" stroke-linejoin="round" d="M5 13l4 4L19 7"/></svg>' : ''}
              </span>
              <span>
                <span class="ing-qty">${qtyText} ${ing.unit}</span>
                <span> ${ing.name}</span>
              </span>
            </li>
          `;
        }).join('');

        const total = recipe.ingredients.length;
        const pct = total > 0 ? Math.round((checkedCount / total) * 100) : 0;
        document.getElementById('ingredientsProgressText').textContent = `${checkedCount} / ${total}`;
        document.getElementById('ingredientsProgressBar').style.width = `${pct}%`;
      }

      function renderModalSteps() {
        const recipe = state.currentRecipe;
        if (!recipe) return;

        const listEl = document.getElementById('modalStepsList');
        listEl.innerHTML = recipe.steps.map((step, idx) => {
          const isDone = Boolean(state.completedSteps[idx]);
          return `
            <li class="step-item${isDone ? ' done' : ''}" data-action="toggle-step" data-index="${idx}">
              <span class="step-num">${isDone ? '✓' : idx + 1}</span>
              <p class="step-text">${step}</p>
            </li>
          `;
        }).join('');
      }

      function updateTimerDisplay() {
        const mins = Math.floor(state.timerSeconds / 60);
        const secs = state.timerSeconds % 60;
        document.getElementById('timerDisplay').textContent =
          `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
      }

      function toggleTimer() {
        if (state.timerRunning) {
          stopTimer();
        } else {
          if (state.timerSeconds <= 0) {
            state.timerSeconds = state.timerInitialSeconds;
          }
          state.timerRunning = true;
          document.getElementById('timerStartBtn').textContent = 'إيقاف مؤقت';
          state.timerInterval = window.setInterval(() => {
            if (state.timerSeconds > 0) {
              state.timerSeconds--;
              updateTimerDisplay();
            } else {
              stopTimer();
              playWebAudioChime();
              showToast('انتهى وقت المؤقت! تفقّد طبختك الآن.');
            }
          }, 1000);
        }
      }

      function stopTimer() {
        state.timerRunning = false;
        if (state.timerInterval) {
          window.clearInterval(state.timerInterval);
          state.timerInterval = null;
        }
        const btn = document.getElementById('timerStartBtn');
        if (btn) btn.textContent = 'بدء';
      }

      // -------------------------------------------------------------------
      // 10. حاسبة السفرة الموصلية (Mosul Sofra Calculator)
      // -------------------------------------------------------------------
      function addToSofra(recipeId) {
        const existing = state.sofraItems.find((item) => item.id === recipeId);
        if (existing) {
          existing.portions += 1;
          showToast('تمت زيادة حصة الطبق في السفرة الموصلية');
        } else {
          state.sofraItems.push({ id: recipeId, portions: 1 });
          showToast('أُضيف الطبق إلى حاسبة السفرة الموصلية');
        }
        saveSofraState();
      }

      function saveSofraState() {
        safeSetJSON('aldhawq_alrafi_sofra_v2', state.sofraItems);
        updateBadges();
        applyFilters();
        renderSofraDrawer();
      }

      function openSofraDrawer() {
        renderSofraDrawer();
        document.getElementById('sofraDrawer').classList.remove('hidden');
        document.body.style.overflow = 'hidden';
      }

      function closeSofraDrawer() {
        document.getElementById('sofraDrawer').classList.add('hidden');
        document.body.style.overflow = '';
      }

      function renderSofraDrawer() {
        const container = document.getElementById('sofraItemsList');
        let totalCalories = 0;
        let totalMinutes = 0;
        let hasPickles = false;
        const categoriesSet = new Set();

        if (state.sofraItems.length === 0) {
          container.innerHTML = `
            <div class="empty-state" style="padding: 32px 16px;">
              <h4 class="section-heading" style="font-size: 1.3rem;">سفرتك الموصلية فارغة حالياً</h4>
              <p class="results-sub" style="margin-top: 6px;">اضغط على زر (+) في أي بطاقة أكلة أو مخلل لإضافته هنا وحساب السعرات.</p>
            </div>
          `;
        } else {
          container.innerHTML = state.sofraItems.map((item) => {
            const recipe = RECIPES_DATA.find((r) => r.id === item.id);
            if (!recipe) return '';
            const itemCal = recipe.caloriesPerServing * item.portions;
            totalCalories += itemCal;
            categoriesSet.add(recipe.category);

            if (recipe.category === 'مخللات وطرشي') {
              hasPickles = true;
              totalMinutes += 15;
            } else {
              totalMinutes += recipe.totalMinutes;
            }

            return `
              <div class="sofra-item-card">
                <div class="sofra-item-svg">${getDishSVG(recipe.svgType)}</div>
                <div class="sofra-item-info">
                  <div class="sofra-item-name">${recipe.title}</div>
                  <div class="sofra-item-cal">${itemCal} سعرة (${item.portions} حصة)</div>
                </div>
                <div class="stepper-btns">
                  <button type="button" class="stepper-btn" data-action="sofra-portion" data-id="${recipe.id}" data-delta="-1">-</button>
                  <span style="font-size: 0.82rem; font-weight: 800; min-width: 18px; text-align: center;">${item.portions}</span>
                  <button type="button" class="stepper-btn" data-action="sofra-portion" data-id="${recipe.id}" data-delta="1">+</button>
                </div>
              </div>
            `;
          }).join('');
        }

        document.getElementById('sofraTotalCalories').textContent = `${totalCalories} سعرة`;
        const hrs = Math.floor(totalMinutes / 60);
        const mins = totalMinutes % 60;
        const timeStr = hrs > 0 ? `${hrs} س و ${mins} د` : `${mins} دقيقة`;
        document.getElementById('sofraTotalTime').textContent = timeStr + (hasPickles ? ' (+تخليل)' : '');

        document.getElementById('sofraGuestCount').textContent = state.guestCount;
        document.getElementById('sofraPerGuestCal').textContent = Math.round(totalCalories / state.guestCount);

        const balanceEl = document.getElementById('sofraBalanceAlert');
        if (state.sofraItems.length === 0) {
          balanceEl.textContent = 'أضف أطباقاً رئيسية وكُبب وطرشي لتكتمل سفرتك الموصلية!';
        } else if (!categoriesSet.has('مخللات وطرشي')) {
          balanceEl.textContent = 'نصيحة موصلية: السفرة الموصلية لا تكتمل بدون الطرشي الأحمر أو المدبّس!';
        } else if (categoriesSet.size >= 3) {
          balanceEl.textContent = 'ما شاء الله! سفرة موصلية متوازنة وعامرة تجمع الأصالة والتنوع.';
        } else {
          balanceEl.textContent = 'سفرة شهية! يمكنك إضافة شوربة أو كليجة موصلية للضيافة.';
        }
      }

      // -------------------------------------------------------------------
      // 11. تفويض الأحداث العام (Clean Event Delegation via data-action)
      // -------------------------------------------------------------------
      document.addEventListener('click', (event) => {
        const target = event.target.closest('[data-action]');
        if (!target) return;

        const action = target.getAttribute('data-action');
        const id = target.getAttribute('data-id');

        if (action === 'select-category') {
          state.selectedCategory = target.getAttribute('data-category') || 'all';
          renderCategoryTabs();
          applyFilters();
          return;
        }

        if (action === 'toggle-fav-filter') {
          state.selectedCategory = state.selectedCategory === 'favorites' ? 'all' : 'favorites';
          renderCategoryTabs();
          applyFilters();
          return;
        }

        if (action === 'reset-filters') {
          event.preventDefault();
          document.getElementById('searchInput').value = '';
          document.getElementById('calorieFilter').value = 'all';
          document.getElementById('timeFilter').value = 'all';
          document.getElementById('sortSelect').value = 'default';
          state.selectedCategory = 'all';
          renderCategoryTabs();
          applyFilters();
          return;
        }

        if (action === 'clear-search') {
          document.getElementById('searchInput').value = '';
          applyFilters();
          return;
        }

        if (action === 'toggle-fav' && id) {
          event.stopPropagation();
          toggleFavorite(id);
          return;
        }

        if (action === 'open-recipe' && id) {
          openRecipeModal(id);
          return;
        }

        if (action === 'close-modal') {
          closeRecipeModal();
          return;
        }

        if (action === 'close-modal-backdrop') {
          if (event.target.id === 'recipeModal') {
            closeRecipeModal();
          }
          return;
        }

        if (action === 'toggle-modal-fav') {
          if (state.currentRecipe) {
            toggleFavorite(state.currentRecipe.id);
          }
          return;
        }

        if (action === 'add-sofra' && id) {
          event.stopPropagation();
          addToSofra(id);
          return;
        }

        if (action === 'add-modal-to-sofra') {
          if (state.currentRecipe) {
            addToSofra(state.currentRecipe.id);
          }
          return;
        }

        if (action === 'set-multiplier') {
          state.multiplier = Number(target.getAttribute('data-mult')) || 1;
          updateMultiplierUI();
          renderModalIngredients();
          return;
        }

        if (action === 'toggle-ing') {
          const idx = Number(target.getAttribute('data-index'));
          state.checkedIngredients[idx] = !state.checkedIngredients[idx];
          renderModalIngredients();
          return;
        }

        if (action === 'toggle-step') {
          const idx = Number(target.getAttribute('data-index'));
          state.completedSteps[idx] = !state.completedSteps[idx];
          renderModalSteps();
          return;
        }

        if (action === 'copy-ingredients') {
          if (!state.currentRecipe) return;
          const r = state.currentRecipe;
          const lines = [
            `مقادير: ${r.title} (${state.multiplier}x - تكفي ${r.servings * state.multiplier} حصص)`,
            '----------------------------------------',
            ...r.ingredients.map((i) => `• ${formatScaledQuantity(i.amount * state.multiplier)} ${i.unit} ${i.name}`),
            '----------------------------------------',
            'تطبيق الذوق الرفيع - موسوعة المطبخ الموصلي'
          ];
          copyTextToClipboard(lines.join('\n'), 'تم نسخ قائمة المقادير بنجاح!');
          return;
        }

        if (action === 'timer-toggle') {
          toggleTimer();
          return;
        }

        if (action === 'timer-reset') {
          stopTimer();
          state.timerSeconds = state.timerInitialSeconds;
          updateTimerDisplay();
          return;
        }

        if (action === 'timer-add') {
          const addMins = Number(target.getAttribute('data-mins')) || 5;
          state.timerSeconds += addMins * 60;
          updateTimerDisplay();
          return;
        }

        if (action === 'open-sofra') {
          openSofraDrawer();
          return;
        }

        if (action === 'close-sofra') {
          closeSofraDrawer();
          return;
        }

        if (action === 'close-sofra-backdrop') {
          if (event.target.id === 'sofraDrawer') {
            closeSofraDrawer();
          }
          return;
        }

        if (action === 'sofra-portion' && id) {
          const delta = Number(target.getAttribute('data-delta')) || 0;
          const idx = state.sofraItems.findIndex((item) => item.id === id);
          if (idx !== -1) {
            state.sofraItems[idx].portions += delta;
            if (state.sofraItems[idx].portions <= 0) {
              state.sofraItems.splice(idx, 1);
            }
            saveSofraState();
          }
          return;
        }

        if (action === 'change-guests') {
          const delta = Number(target.getAttribute('data-delta')) || 0;
          state.guestCount = Math.max(1, Math.min(50, state.guestCount + delta));
          renderSofraDrawer();
          return;
        }

        if (action === 'copy-sofra') {
          if (state.sofraItems.length === 0) {
            showToast('السفرة فارغة، أضف أطباقاً أولاً', 'info');
            return;
          }
          let totalCal = 0;
          const lines = [
            `قائمة السفرة الموصلية (لعدد ${state.guestCount} ضيوف):`,
            '====================================',
            ...state.sofraItems.map((item) => {
              const r = RECIPES_DATA.find((x) => x.id === item.id);
              const cal = r.caloriesPerServing * item.portions;
              totalCal += cal;
              return `• ${r.title} (${item.portions} حصة) — ${cal} سعرة`;
            }),
            '====================================',
            `إجمالي السعرات: ${totalCal} سعرة (معدل ${Math.round(totalCal / state.guestCount)} سعرة لكل ضيف)`,
            'تطبيق الذوق الرفيع - المطبخ الموصلي الأصيل'
          ];
          copyTextToClipboard(lines.join('\n'), 'تم نسخ خطة السفرة الموصلية!');
          return;
        }

        if (action === 'clear-sofra') {
          state.sofraItems = [];
          saveSofraState();
          showToast('تم إفراغ السفرة الموصلية', 'info');
        }
      });

      // مستمعات حقول البحث والتصفية
      document.getElementById('searchInput').addEventListener('input', applyFilters);
      document.getElementById('calorieFilter').addEventListener('change', applyFilters);
      document.getElementById('timeFilter').addEventListener('change', applyFilters);
      document.getElementById('sortSelect').addEventListener('change', applyFilters);

      // إغلاق النوافذ بزر Escape
      document.addEventListener('keydown', (event) => {
        if (event.key === 'Escape') {
          closeRecipeModal();
          closeSofraDrawer();
        }
      });

      // التهيئة الأولية للتطبيق
      document.getElementById('totalRecipesStat').textContent = RECIPES_DATA.length;
      updateBadges();
      renderCategoryTabs();
      applyFilters();
    });
  </script>
</body>
</html>