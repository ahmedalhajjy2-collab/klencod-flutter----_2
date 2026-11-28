<!DOCTYPE html>
<html lang="ar" dir="rtl">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>الذوق الرفيع | موسوعة المطبخ الموصلي الأصيل</title>
  
  <!-- خطوط جوجل العربية التراثية والعصرية -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=Amiri:ital,wght@0,400;0,700;1,400&family=Cairo:wght@400;500;600;700;800&display=swap" rel="stylesheet" />

  <!-- مكتبة Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      theme: {
        extend: {
          colors: {
            sandstone: {
              DEFAULT: '#FAF7F2',
              dark: '#F1EAE0',
              border: '#E4D8C6',
            },
            olive: {
              DEFAULT: '#233827',
              light: '#324E37',
              dark: '#18271B',
            },
            terracotta: {
              DEFAULT: '#B84A27',
              light: '#D15D38',
              dark: '#94381B',
            },
            gold: {
              DEFAULT: '#C59B27',
              light: '#DFB642',
              soft: '#F7EFE0',
            }
          },
          fontFamily: {
            amiri: ['Amiri', 'serif'],
            cairo: ['Cairo', 'sans-serif'],
          },
          boxShadow: {
            'heritage': '0 10px 30px -10px rgba(35, 56, 39, 0.10)',
            'card-hover': '0 18px 36px -12px rgba(184, 74, 39, 0.16)',
          }
        }
      }
    };
  </script>

  <style>
    /* تنسيقات عامة وإخفاء شريط التمرير الأفقي */
    html, body {
      overflow-x: hidden;
      background-color: #FAF7F2;
      color: #1F2922;
      font-family: 'Cairo', sans-serif;
      scroll-behavior: smooth;
    }

    h1, h2, h3, .font-heritage {
      font-family: 'Amiri', serif;
    }

    /* شريط تمرير أنيق مخصص */
    ::-webkit-scrollbar {
      width: 8px;
      height: 8px;
    }
    ::-webkit-scrollbar-track {
      background: #F1EAE0;
    }
    ::-webkit-scrollbar-thumb {
      background: #C59B27;
      border-radius: 9999px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: #B84A27;
    }

    /* إخفاء شريط التمرير في شريط التبويبات الأفقي مع إبقاء التمرير باللمس */
    .no-scrollbar::-webkit-scrollbar {
      display: none;
    }
    .no-scrollbar {
      -ms-overflow-style: none;
      scrollbar-width: none;
    }

    /* زخرفة هندسية مستوحاة من الأقواس الموصلية */
    .mosul-pattern-bg {
      background-image: radial-gradient(#C59B27 0.75px, transparent 0.75px), radial-gradient(#233827 0.75px, #FAF7F2 0.75px);
      background-size: 32px 32px;
      background-position: 0 0, 16px 16px;
    }

    /* حركات ناعمة للنوافذ والبطاقات */
    @keyframes fadeSlideUp {
      from {
        opacity: 0;
        transform: translateY(14px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }
    .animate-card {
      animation: fadeSlideUp 0.35s ease-out forwards;
    }
  </style>
</head>
<body class="bg-sandstone text-olive antialiased selection:bg-terracotta selection:text-white">

  <!-- الشريط العلوي الثابت (Navbar) -->
  <header class="sticky top-0 z-40 bg-sandstone/95 backdrop-blur-md border-b border-sandstone-border shadow-sm">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div class="flex items-center justify-between h-20 gap-3">
        
        <!-- الشعار والهوية -->
        <a href="#" onclick="resetAllFilters(); return false;" class="flex items-center gap-3 group focus:outline-none">
          <div class="w-12 h-12 rounded-2xl bg-olive flex items-center justify-center shadow-md border-2 border-gold/60 group-hover:scale-105 transition-transform">
            <!-- أيقونة قوس موصلي وطبق تراثي -->
            <svg class="w-7 h-7 text-gold" viewBox="0 0 36 36" fill="none" xmlns="http://www.w3.org/2000/svg">
              <path d="M6 28V16C6 9.37258 11.3726 4 18 4C24.6274 4 30 9.37258 30 16V28" stroke="currentColor" stroke-width="2.2" stroke-linecap="round"/>
              <path d="M10 28V17C10 12.5817 13.5817 9 18 9C22.4183 9 26 12.5817 26 17V28" stroke="#FAF7F2" stroke-width="1.5" stroke-dasharray="2 2"/>
              <path d="M8 25H28C28 28.5 23.5 31 18 31C12.5 31 8 28.5 8 25Z" fill="#B84A27" stroke="currentColor" stroke-width="1.5"/>
              <circle cx="18" cy="18" r="2.5" fill="currentColor"/>
            </svg>
          </div>
          <div>
            <div class="flex items-center gap-2">
              <h1 class="font-heritage text-2xl sm:text-3xl font-bold text-olive tracking-wide leading-none">الذوق الرفيع</h1>
              <span class="hidden sm:inline-block text-[11px] font-bold px-2 py-0.5 rounded-full bg-gold/20 text-olive border border-gold/40">تراث الموصل</span>
            </div>
            <p class="text-xs text-olive/70 mt-0.5 font-medium">موسوعة المطبخ الموصلي والمخللات الأصيلة</p>
          </div>
        </a>

        <!-- أزرار الأدوات الذكية (المفضلة + حاسبة السفرة) -->
        <div class="flex items-center gap-2 sm:gap-3">
          <!-- زر المفضلة -->
          <button id="favFilterBtn" onclick="toggleFavoritesFilter()" 
            class="relative flex items-center gap-2 px-3 sm:px-4 py-2.5 rounded-xl border border-sandstone-border bg-white hover:bg-sandstone-dark text-olive font-semibold text-xs sm:text-sm transition-all shadow-sm active:scale-95"
            title="عرض الوصفات المفضلة">
            <svg id="favHeaderIcon" class="w-5 h-5 text-terracotta transition-transform" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round" d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12z" />
            </svg>
            <span class="hidden md:inline">المفضلة</span>
            <span id="favCountBadge" class="inline-flex items-center justify-center min-w-[20px] h-5 px-1.5 text-xs font-bold rounded-full bg-terracotta/15 text-terracotta">0</span>
          </button>

          <!-- زر حاسبة السفرة الموصلية -->
          <button onclick="openSofraDrawer()" 
            class="relative flex items-center gap-2 px-3.5 sm:px-4 py-2.5 rounded-xl bg-olive hover:bg-olive-light text-sandstone font-semibold text-xs sm:text-sm transition-all shadow-md border border-gold/40 active:scale-95">
            <svg class="w-5 h-5 text-gold" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round" d="M3 13h18M5 13a7 7 0 0114 0M12 4v2M9 17h6M7 20h10" />
            </svg>
            <span>حاسبة السفرة</span>
            <span id="sofraCountBadge" class="inline-flex items-center justify-center min-w-[22px] h-5 px-1.5 text-xs font-bold rounded-full bg-gold text-olive">0</span>
          </button>
        </div>

      </div>
    </div>
  </header>

  <!-- القسم الترحيبي التراثي (Hero Section) -->
  <section class="relative overflow-hidden border-b border-sandstone-border bg-gradient-to-b from-sandstone-dark/70 via-sandstone to-sandstone">
    <!-- زخرفة خلفية خفيفة -->
    <div class="absolute inset-0 mosul-pattern-bg opacity-[0.045] pointer-events-none"></div>
    
    <div class="relative max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 sm:py-12">
      <div class="flex flex-col lg:flex-row items-center justify-between gap-8">
        
        <!-- النص الترحيبي -->
        <div class="max-w-2xl text-center lg:text-right">
          <div class="inline-flex items-center gap-2 px-3.5 py-1.5 rounded-full bg-white border border-gold/40 shadow-sm mb-4">
            <span class="w-2 h-2 rounded-full bg-terracotta animate-pulse"></span>
            <span class="text-xs font-bold text-olive">عراقة المذاق الموصلي من أم الربيعين</span>
          </div>
          
          <h2 class="font-heritage text-3xl sm:text-4xl lg:text-5xl font-bold text-olive leading-tight">
            أسرار المطبخ الموصلي الأصيل
            <span class="block text-terracotta mt-1">من الكُبّة والدولمة إلى الطرشي المدبّس</span>
          </h2>
          
          <p class="mt-4 text-sm sm:text-base text-olive/80 leading-relaxed">
            اكتشف أصول الطبخ الموصلي العريق بمقادير دقيقة قابلة للمضاعفة، حساب السعرات الحرارية، مدة الاستواء أو التخليل، وأسرار الجدّات في ضبط الحموضة والنكهة.
          </p>

          <!-- إحصائيات سريعة -->
          <div class="mt-6 flex flex-wrap items-center justify-center lg:justify-start gap-3 sm:gap-5 text-xs sm:text-sm">
            <div class="flex items-center gap-2 bg-white px-3.5 py-2 rounded-xl border border-sandstone-border shadow-sm">
              <span class="w-2.5 h-2.5 rounded-full bg-olive"></span>
              <span class="font-bold text-olive" id="totalRecipesStat">18</span>
              <span class="text-olive/70">وصفة موصلية متكاملة</span>
            </div>
            <div class="flex items-center gap-2 bg-white px-3.5 py-2 rounded-xl border border-sandstone-border shadow-sm">
              <span class="w-2.5 h-2.5 rounded-full bg-terracotta"></span>
              <span class="font-bold text-olive">4</span>
              <span class="text-olive/70">أصول للطرشي والمخللات</span>
            </div>
            <div class="flex items-center gap-2 bg-white px-3.5 py-2 rounded-xl border border-sandstone-border shadow-sm">
              <span class="w-2.5 h-2.5 rounded-full bg-gold"></span>
              <span class="text-olive/80 font-semibold">مؤقت طبخ وحاسبة سعرات</span>
            </div>
          </div>
        </div>

        <!-- لوحة البحث والفلاتر الذكية -->
        <div class="w-full lg:w-[440px] bg-white p-5 sm:p-6 rounded-3xl border border-sandstone-border shadow-heritage">
          <div class="flex items-center justify-between mb-3">
            <h3 class="font-heritage text-xl font-bold text-olive flex items-center gap-2">
              <svg class="w-5 h-5 text-terracotta" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35" stroke-linecap="round"/>
              </svg>
              ابحث في كنوز المطبخ الموصلي
            </h3>
            <button onclick="resetAllFilters()" class="text-xs font-semibold text-terracotta hover:underline">إعادة ضبط</button>
          </div>

          <!-- حقل البحث الفوري -->
          <div class="relative">
            <input type="text" id="searchInput" oninput="applyFilters()" 
              placeholder="ابحث باسم الأكلة أو المكون (مثلاً: شوندر، برغل، تمر)..."
              class="w-full pl-10 pr-4 py-3 rounded-xl bg-sandstone border border-sandstone-border text-sm text-olive placeholder-olive/45 focus:outline-none focus:border-gold focus:ring-2 focus:ring-gold/25 transition-all" />
            <button id="clearSearchBtn" onclick="clearSearch()" class="hidden absolute left-3 top-1/2 -translate-y-1/2 text-olive/50 hover:text-terracotta">
              <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
              </svg>
            </button>
          </div>

          <!-- فلاتر السعرات والوقت -->
          <div class="grid grid-cols-1 sm:grid-cols-2 gap-3 mt-3.5">
            <div>
              <label for="calorieFilter" class="block text-xs font-bold text-olive/75 mb-1">تصفية حسب السعرات</label>
              <select id="calorieFilter" onchange="applyFilters()" 
                class="w-full px-3 py-2.5 rounded-xl bg-sandstone border border-sandstone-border text-xs font-semibold text-olive focus:outline-none focus:border-gold">
                <option value="all">جميع السعرات</option>
                <option value="low">خفيف (أقل من 350 سعرة)</option>
                <option value="medium">متوسط (350 - 550 سعرة)</option>
                <option value="high">وجبات دسمة (أكثر من 550)</option>
              </select>
            </div>
            <div>
              <label for="timeFilter" class="block text-xs font-bold text-olive/75 mb-1">مدة التحضير والاستواء</label>
              <select id="timeFilter" onchange="applyFilters()" 
                class="w-full px-3 py-2.5 rounded-xl bg-sandstone border border-sandstone-border text-xs font-semibold text-olive focus:outline-none focus:border-gold">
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

  <!-- شريط الأقسام الاحترافي (Categories Tabs) -->
  <nav aria-label="أقسام المطبخ الموصلي" class="sticky top-20 z-30 bg-sandstone/95 backdrop-blur-md border-b border-sandstone-border py-3">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8">
      <div id="categoryTabs" class="flex items-center gap-2 overflow-x-auto no-scrollbar pb-1">
        <!-- يتم توليد أزرار التبويب ديناميكياً عبر JavaScript -->
      </div>
    </div>
  </nav>

  <!-- المحتوى الرئيسي: شبكة عرض الوصفات -->
  <main class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-8 sm:py-10">
    
    <!-- شريط معلومات النتائج الحالية -->
    <div class="flex flex-wrap items-center justify-between gap-3 mb-6">
      <div>
        <h3 id="currentCategoryTitle" class="font-heritage text-2xl sm:text-3xl font-bold text-olive">جميع الوصفات الموصلية</h3>
        <p id="resultsCounterText" class="text-xs sm:text-sm text-olive/70 mt-0.5">عرض 18 وصفة أصيلة</p>
      </div>
      
      <!-- مفتاح الفرز السريع -->
      <div class="flex items-center gap-2">
        <span class="text-xs font-semibold text-olive/70 hidden sm:inline">ترتيب حسب:</span>
        <select id="sortSelect" onchange="applyFilters()" 
          class="px-3 py-2 rounded-xl bg-white border border-sandstone-border text-xs font-semibold text-olive focus:outline-none focus:border-gold shadow-sm">
          <option value="default">الترتيب التراثي المختار</option>
          <option value="calories-asc">الأقل سعرات حرارية</option>
          <option value="calories-desc">الأعلى سعرات حرارية</option>
          <option value="time-asc">الأسرع تحضيراً</option>
        </select>
      </div>
    </div>

    <!-- شبكة البطاقات (Recipe Grid) -->
    <div id="recipesGrid" class="grid grid-cols-1 md:grid-cols-2 lg:grid-cols-3 gap-6 sm:gap-7">
      <!-- يتم حقن بطاقات الوصفات هنا -->
    </div>

    <!-- حالة عدم وجود نتائج -->
    <div id="emptyState" class="hidden text-center py-16 px-4 bg-white rounded-3xl border border-sandstone-border shadow-sm my-6">
      <div class="w-16 h-16 mx-auto rounded-2xl bg-sandstone-dark flex items-center justify-center text-terracotta mb-4">
        <svg class="w-8 h-8" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
          <circle cx="11" cy="11" r="8"/><path d="M21 21l-4.35-4.35" stroke-linecap="round"/>
        </svg>
      </div>
      <h4 class="font-heritage text-2xl font-bold text-olive">لم نعثر على وصفة مطابقة لبحثك</h4>
      <p class="text-sm text-olive/70 mt-2 max-w-md mx-auto">جرّب البحث بكلمة أخرى أو قم بإزالة قيود السعرات الحرارية ومدة التحضير لعرض كافة الأكلات الموصلية.</p>
      <button onclick="resetAllFilters()" class="mt-5 px-6 py-2.5 rounded-xl bg-olive text-sandstone text-sm font-bold hover:bg-olive-light transition-colors">
        عرض جميع الوصفات
      </button>
    </div>

  </main>

  <!-- تذييل الصفحة التراثي (Footer) -->
  <footer class="bg-olive text-sandstone border-t-4 border-gold mt-14">
    <div class="max-w-7xl mx-auto px-4 sm:px-6 lg:px-8 py-10">
      <div class="flex flex-col md:flex-row items-center justify-between gap-6">
        <div class="text-center md:text-right">
          <div class="flex items-center justify-center md:justify-start gap-2.5">
            <span class="w-3 h-3 rounded-full bg-gold"></span>
            <h2 class="font-heritage text-2xl font-bold text-gold">الذوق الرفيع — المطبخ الموصلي</h2>
          </div>
          <p class="text-xs sm:text-sm text-sandstone/80 mt-2 max-w-xl leading-relaxed">
            توثيق رقمي احترافي لأشهى الأطباق الموصلية العريقة، الكُبب، المخللات والطرشي، والحلويات التراثية بمقادير دقيقة وأسرار التحضير الأصيلة.
          </p>
        </div>
        <div class="flex flex-wrap justify-center gap-3 text-xs">
          <button onclick="selectCategory('كُبب موصلية')" class="px-3 py-1.5 rounded-lg bg-olive-light hover:bg-gold hover:text-olive transition-colors">الكُبب الموصلية</button>
          <button onclick="selectCategory('أطباق رئيسية')" class="px-3 py-1.5 rounded-lg bg-olive-light hover:bg-gold hover:text-olive transition-colors">الأطباق الرئيسية</button>
          <button onclick="selectCategory('مخللات وطرشي')" class="px-3 py-1.5 rounded-lg bg-olive-light hover:bg-gold hover:text-olive transition-colors">الطرشي والمخللات</button>
          <button onclick="selectCategory('حلويات ومخبوزات')" class="px-3 py-1.5 rounded-lg bg-olive-light hover:bg-gold hover:text-olive transition-colors">الحلويات والكليجة</button>
        </div>
      </div>
      <div class="border-t border-sandstone/15 mt-6 pt-5 text-center text-xs text-sandstone/60">
        جميع الحقوق محفوظة © تطبيق الذوق الرفيع لفنون الطهي الموصلي الأصيل
      </div>
    </div>
  </footer>

  <!-- =====================================================================
       نافذة تفاصيل الوصفة التعليمية الكاملة (Recipe Detail Modal)
  ====================================================================== -->
  <div id="recipeModal" class="fixed inset-0 z-50 hidden overflow-y-auto bg-olive-dark/75 backdrop-blur-sm p-2 sm:p-4 md:p-6" role="dialog" aria-modal="true">
    <div class="relative w-full max-w-4xl mx-auto my-2 sm:my-6 bg-sandstone rounded-3xl border-2 border-gold/50 shadow-2xl overflow-hidden">
      
      <!-- شريط علوي ثابت داخل النافذة -->
      <div class="sticky top-0 z-20 flex items-center justify-between px-4 sm:px-6 py-3.5 bg-olive text-sandstone border-b border-gold/30">
        <div class="flex items-center gap-2">
          <span id="modalCategoryBadge" class="text-xs font-bold px-3 py-1 rounded-full bg-gold text-olive">التصنيف</span>
          <span id="modalDifficultyBadge" class="text-xs font-semibold px-2.5 py-1 rounded-full bg-olive-light text-sandstone border border-sandstone/20">متوسط</span>
        </div>
        <div class="flex items-center gap-2">
          <button id="modalFavBtn" onclick="toggleFavoriteCurrentModal()" class="p-2 rounded-xl bg-olive-light hover:bg-terracotta text-sandstone transition-colors" title="إضافة للمفضلة">
            <svg id="modalFavIcon" class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round" d="M21 8.25c0-2.485-2.099-4.5-4.688-4.5-1.935 0-3.597 1.126-4.312 2.733-.715-1.607-2.377-2.733-4.313-2.733C5.1 3.75 3 5.765 3 8.25c0 7.22 9 12 9 12s9-4.78 9-12z" />
            </svg>
          </button>
          <button onclick="closeRecipeModal()" class="p-2 rounded-xl bg-olive-light hover:bg-terracotta text-sandstone transition-colors" title="إغلاق">
            <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
              <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>
      </div>

      <!-- جسم النافذة -->
      <div class="p-4 sm:p-7 space-y-7">
        
        <!-- رأس الوصفة: الرسمة التوضيحية + العنوان + البطاقات الرقمية -->
        <div class="flex flex-col md:flex-row items-center gap-6 bg-white p-5 sm:p-6 rounded-2xl border border-sandstone-border shadow-sm">
          <div id="modalIllustration" class="w-40 h-40 sm:w-44 sm:h-44 flex-shrink-0 rounded-2xl bg-sandstone-dark/70 border border-gold/40 flex items-center justify-center p-2 shadow-inner">
            <!-- SVG الوصفة -->
          </div>
          
          <div class="flex-1 text-center md:text-right">
            <h2 id="modalTitle" class="font-heritage text-3xl sm:text-4xl font-bold text-olive leading-snug">اسم الوصفة</h2>
            <p id="modalDescription" class="text-sm text-olive/80 mt-2 leading-relaxed">وصف الوصفة التراثي</p>
            
            <!-- بطاقات القيم الغذائية والوقت -->
            <div class="grid grid-cols-2 sm:grid-cols-4 gap-2.5 mt-4">
              <div class="bg-sandstone p-2.5 rounded-xl border border-sandstone-border text-center">
                <span class="block text-[11px] text-olive/65 font-semibold">لكل حصة</span>
                <span id="modalCaloriesServing" class="text-sm sm:text-base font-extrabold text-terracotta">450 سعرة</span>
              </div>
              <div class="bg-sandstone p-2.5 rounded-xl border border-sandstone-border text-center">
                <span class="block text-[11px] text-olive/65 font-semibold">لكل 100 غرام</span>
                <span id="modalCalories100g" class="text-sm sm:text-base font-extrabold text-olive">210 سعرة</span>
              </div>
              <div class="bg-sandstone p-2.5 rounded-xl border border-sandstone-border text-center">
                <span class="block text-[11px] text-olive/65 font-semibold">التحضير</span>
                <span id="modalPrepTime" class="text-sm sm:text-base font-extrabold text-olive">30 دقيقة</span>
              </div>
              <div class="bg-sandstone p-2.5 rounded-xl border border-sandstone-border text-center">
                <span class="block text-[11px] text-olive/65 font-semibold">الاستواء / التخليل</span>
                <span id="modalCookTime" class="text-sm sm:text-base font-extrabold text-olive">45 دقيقة</span>
              </div>
            </div>

            <!-- زر إضافة للسفرة الموصلية -->
            <div class="mt-4 flex flex-wrap items-center justify-center md:justify-start gap-3">
              <button id="modalAddSofraBtn" onclick="addCurrentModalToSofra()" 
                class="flex items-center gap-2 px-4 py-2 rounded-xl bg-terracotta hover:bg-terracotta-dark text-white text-xs sm:text-sm font-bold shadow-sm transition-all active:scale-95">
                <svg class="w-4 h-4" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
                  <path stroke-linecap="round" stroke-linejoin="round" d="M12 4.5v15m7.5-7.5h-15" />
                </svg>
                <span>أضف إلى حاسبة السفرة الموصلية</span>
              </button>
            </div>
          </div>
        </div>

        <!-- مؤقت الطبخ المدمج (Smart Kitchen Timer) -->
        <div class="bg-olive text-sandstone p-4 sm:p-5 rounded-2xl border border-gold/40 shadow-md">
          <div class="flex flex-col sm:flex-row items-center justify-between gap-4">
            <div class="flex items-center gap-3">
              <div class="w-11 h-11 rounded-xl bg-gold/20 border border-gold/50 flex items-center justify-center text-gold">
                <svg class="w-6 h-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                  <circle cx="12" cy="13" r="8"/><path d="M12 9v4l2.5 2.5M9 2h6M12 2v3" stroke-linecap="round"/>
                </svg>
              </div>
              <div>
                <h4 class="font-heritage text-lg font-bold text-gold">مؤقت المطبخ الذكي</h4>
                <p id="timerHintText" class="text-xs text-sandstone/75">اضبط المؤقت لمتابعة استواء الطبخة بدقة</p>
              </div>
            </div>

            <!-- شاشة عرض الوقت وأزرار التحكم -->
            <div class="flex flex-wrap items-center justify-center gap-2.5">
              <div id="timerDisplay" class="font-mono text-2xl sm:text-3xl font-bold px-4 py-1.5 rounded-xl bg-olive-dark border border-gold/40 text-gold tracking-wider">
                30:00
              </div>
              <button id="timerStartBtn" onclick="toggleTimer()" class="px-4 py-2 rounded-xl bg-gold hover:bg-gold-light text-olive font-bold text-xs sm:text-sm transition-colors">
                بدء
              </button>
              <button onclick="resetTimer()" class="px-3 py-2 rounded-xl bg-olive-light hover:bg-terracotta text-sandstone font-semibold text-xs sm:text-sm transition-colors">
                إعادة
              </button>
              <div class="flex items-center gap-1 border-r border-sandstone/20 pr-2">
                <button onclick="adjustTimerMinutes(5)" class="px-2 py-1.5 rounded-lg bg-olive-light hover:bg-gold/30 text-xs font-bold">+5 د</button>
                <button onclick="adjustTimerMinutes(15)" class="px-2 py-1.5 rounded-lg bg-olive-light hover:bg-gold/30 text-xs font-bold">+15 د</button>
              </div>
            </div>
          </div>
        </div>

        <!-- قسم المقادير التفاعلي + خطوات التحضير -->
        <div class="grid grid-cols-1 lg:grid-cols-12 gap-6">
          
          <!-- العمود الأيمن: المقادير ومضاعف الكمية -->
          <div class="lg:col-span-5 bg-white p-5 rounded-2xl border border-sandstone-border shadow-sm h-fit">
            <div class="flex items-center justify-between border-b border-sandstone-border pb-3 mb-4">
              <div>
                <h3 class="font-heritage text-2xl font-bold text-olive">المقادير الدقيقة</h3>
                <p id="servingsLabel" class="text-xs text-olive/70 font-semibold mt-0.5">تكفي لـ 4 حصص</p>
              </div>
              
              <!-- أزرار مضاعفة الكمية (1x, 2x, 3x) -->
              <div class="inline-flex rounded-xl bg-sandstone p-1 border border-sandstone-border" role="group" aria-label="مضاعفة الكمية">
                <button onclick="setMultiplier(1)" id="multBtn1" class="mult-btn px-2.5 py-1 rounded-lg text-xs font-bold bg-olive text-sandstone transition-all">1x</button>
                <button onclick="setMultiplier(2)" id="multBtn2" class="mult-btn px-2.5 py-1 rounded-lg text-xs font-bold text-olive hover:bg-sandstone-dark transition-all">2x</button>
                <button onclick="setMultiplier(3)" id="multBtn3" class="mult-btn px-2.5 py-1 rounded-lg text-xs font-bold text-olive hover:bg-sandstone-dark transition-all">3x</button>
              </div>
            </div>

            <!-- شريط تقدم تجهيز المكونات -->
            <div class="mb-3">
              <div class="flex justify-between text-[11px] font-bold text-olive/70 mb-1">
                <span>تجهيز المكونات</span>
                <span id="ingredientsProgressText">0 / 0</span>
              </div>
              <div class="w-full h-2 rounded-full bg-sandstone-dark overflow-hidden">
                <div id="ingredientsProgressBar" class="h-full bg-olive transition-all duration-300" style="width: 0%"></div>
              </div>
            </div>

            <!-- قائمة المكونات القابلة للتأشير -->
            <ul id="modalIngredientsList" class="space-y-2 text-sm">
              <!-- يتم حقن المكونات هنا -->
            </ul>

            <!-- زر نسخ المقادير -->
            <button onclick="copyIngredientsToClipboard()" class="mt-5 w-full py-2.5 px-4 rounded-xl bg-sandstone hover:bg-sandstone-dark border border-sandstone-border text-olive text-xs font-bold flex items-center justify-center gap-2 transition-colors">
              <svg class="w-4 h-4 text-terracotta" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                <rect x="9" y="9" width="13" height="13" rx="2"/><path d="M5 15H4a2 2 0 01-2-2V4a2 2 0 012-2h9a2 2 0 012 2v1"/>
              </svg>
              <span>نسخ قائمة المقادير للتسوق</span>
            </button>
          </div>

          <!-- العمود الأيسر: خطوات التحضير والطبخ + سر النكهة الموصلية -->
          <div class="lg:col-span-7 space-y-6">
            <div class="bg-white p-5 sm:p-6 rounded-2xl border border-sandstone-border shadow-sm">
              <div class="flex items-center justify-between border-b border-sandstone-border pb-3 mb-4">
                <h3 class="font-heritage text-2xl font-bold text-olive">طريقة التحضير والعمل خطوة بخطوة</h3>
                <span class="text-[11px] text-olive/60 font-semibold">انقر على الخطوة لتحديد إنجازها</span>
              </div>
              
              <ol id="modalStepsList" class="space-y-3.5">
                <!-- يتم حقن الخطوات المرقمة هنا -->
              </ol>
            </div>

            <!-- فقرة سر النكهة الموصلية -->
            <div class="relative bg-gradient-to-l from-gold-soft to-white p-5 sm:p-6 rounded-2xl border-2 border-gold shadow-sm">
              <div class="flex items-start gap-3.5">
                <div class="w-11 h-11 rounded-xl bg-terracotta text-white flex items-center justify-center flex-shrink-0 shadow-sm mt-0.5">
                  <svg class="w-6 h-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
                    <path stroke-linecap="round" stroke-linejoin="round" d="M12 18v-5.25m0 0a6.01 6.01 0 001.5-.189m-1.5.189a6.01 6.01 0 01-1.5-.189m3.75 7.478a12.06 12.06 0 01-4.5 0m3.75 2.383a14.406 14.406 0 01-3 0M14.25 18v-.192c0-.983.658-1.823 1.508-2.316a7.5 7.5 0 10-7.517 0c.85.493 1.509 1.333 1.509 2.316V18" />
                  </svg>
                </div>
                <div>
                  <h4 class="font-heritage text-xl font-bold text-terracotta">سر النكهة الموصلية</h4>
                  <p id="modalSecretTip" class="text-sm text-olive/90 mt-1.5 leading-relaxed font-medium">
                    نصيحة موصلية ذهبية
                  </p>
                </div>
              </div>
            </div>

          </div>
        </div>

      </div>
    </div>
  </div>

  <!-- =====================================================================
       اللوحة الجانبية لحاسبة السفرة الموصلية (Mosuli Sofra Calculator Drawer)
  ====================================================================== -->
  <div id="sofraDrawer" class="fixed inset-0 z-50 hidden bg-olive-dark/70 backdrop-blur-sm transition-opacity" role="dialog" aria-modal="true">
    <div class="fixed inset-y-0 left-0 w-full max-w-md bg-sandstone border-r-2 border-gold shadow-2xl flex flex-col">
      
      <!-- رأس اللوحة -->
      <div class="p-5 bg-olive text-sandstone flex items-center justify-between border-b border-gold/40">
        <div class="flex items-center gap-2.5">
          <div class="w-10 h-10 rounded-xl bg-gold/20 border border-gold/50 flex items-center justify-center text-gold">
            <svg class="w-6 h-6" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2">
              <path stroke-linecap="round" stroke-linejoin="round" d="M3 13h18M5 13a7 7 0 0114 0M12 4v2M9 17h6M7 20h10" />
            </svg>
          </div>
          <div>
            <h3 class="font-heritage text-2xl font-bold text-gold leading-none">حاسبة السفرة الموصلية</h3>
            <p class="text-xs text-sandstone/75 mt-1">خطّط مائدتك واحسب السعرات والوقت الكلي</p>
          </div>
        </div>
        <button onclick="closeSofraDrawer()" class="p-2 rounded-xl bg-olive-light hover:bg-terracotta text-sandstone transition-colors">
          <svg class="w-5 h-5" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2.5">
            <path stroke-linecap="round" stroke-linejoin="round" d="M6 18L18 6M6 6l12 12" />
          </svg>
        </button>
      </div>

      <!-- ملخص الإحصائيات للسفرة -->
      <div class="p-4 bg-white border-b border-sandstone-border space-y-3">
        <div class="grid grid-cols-2 gap-3">
          <div class="p-3 rounded-2xl bg-sandstone border border-sandstone-border text-center">
            <span class="block text-xs text-olive/70 font-semibold">إجمالي السعرات للسفرة</span>
            <span id="sofraTotalCalories" class="text-xl font-extrabold text-terracotta mt-0.5 block">0 سعرة</span>
          </div>
          <div class="p-3 rounded-2xl bg-sandstone border border-sandstone-border text-center">
            <span class="block text-xs text-olive/70 font-semibold">الوقت الكلي للطبخ</span>
            <span id="sofraTotalTime" class="text-xl font-extrabold text-olive mt-0.5 block">0 دقيقة</span>
          </div>
        </div>

        <!-- تحديد عدد الضيوف لحساب نصيب الفرد -->
        <div class="flex items-center justify-between bg-gold-soft/70 px-3.5 py-2.5 rounded-xl border border-gold/30">
          <span class="text-xs font-bold text-olive">عدد الضيوف على المائدة:</span>
          <div class="flex items-center gap-2">
            <button onclick="changeGuestCount(-1)" class="w-7 h-7 rounded-lg bg-white border border-sandstone-border font-bold text-olive hover:bg-sandstone">-</button>
            <span id="sofraGuestCount" class="text-sm font-extrabold text-olive w-6 text-center">4</span>
            <button onclick="changeGuestCount(1)" class="w-7 h-7 rounded-lg bg-white border border-sandstone-border font-bold text-olive hover:bg-sandstone">+</button>
            <span class="text-xs font-bold text-terracotta mr-1">(<span id="sofraPerGuestCal">0</span> سعرة/فرد)</span>
          </div>
        </div>

        <!-- تقييم توازن السفرة الموصلية -->
        <div id="sofraBalanceAlert" class="text-xs text-olive/80 bg-sandstone-dark/70 px-3 py-2 rounded-xl border border-sandstone-border">
          أضف أطباقاً رئيسية وكُبب وطرشي لتكتمل سفرتك الموصلية!
        </div>
      </div>

      <!-- قائمة الأطباق المختارة -->
      <div id="sofraItemsList" class="flex-1 overflow-y-auto p-4 space-y-3">
        <!-- يتم حقن الأطباق المضافة للسفرة هنا -->
      </div>

      <!-- أزرار الإجراءات السفلية -->
      <div class="p-4 bg-white border-t border-sandstone-border flex items-center gap-2.5">
        <button onclick="copySofraSummary()" class="flex-1 py-2.5 px-4 rounded-xl bg-olive hover:bg-olive-light text-sandstone text-xs sm:text-sm font-bold transition-colors">
          نسخ قائمة السفرة
        </button>
        <button onclick="clearSofra()" class="py-2.5 px-4 rounded-xl bg-sandstone hover:bg-terracotta hover:text-white border border-sandstone-border text-olive text-xs sm:text-sm font-bold transition-colors">
          إفراغ
        </button>
      </div>

    </div>
  </div>

  <!-- =====================================================================
       إشعار منبثق أنيق (Toast Notification - بديل احترافي لـ alert)
  ====================================================================== -->
  <div id="toastContainer" class="fixed bottom-5 right-5 z-50 flex flex-col gap-2 pointer-events-none"></div>

  <!-- =====================================================================
       المنطق البرمجي والبيانات الشاملة للمطبخ الموصلي (JavaScript)
  ====================================================================== -->
  <script>
    // -----------------------------------------------------------------------
    // 1. مكتبة الرسومات التوضيحية المخصصة (SVG) لكل صنف وطبق موصلي
    // -----------------------------------------------------------------------
    function getDishSVG(type) {
      const commonFrame = `
        <defs>
          <radialGradient id="plateGrad" cx="50%" cy="50%" r="50%">
            <stop offset="0%" stop-color="#FFFFFF"/>
            <stop offset="80%" stop-color="#F5EFE6"/>
            <stop offset="100%" stop-color="#E2D3BC"/>
          </radialGradient>
        </defs>
        <circle cx="100" cy="100" r="88" fill="url(#plateGrad)" stroke="#C59B27" stroke-width="3"/>
        <circle cx="100" cy="100" r="78" fill="none" stroke="#233827" stroke-width="1" stroke-dasharray="4 3" opacity="0.4"/>
      `;

      const illustrations = {
        // كبة السراي الموصلية المدورة
        kubba_saray: `
          ${commonFrame}
          <circle cx="100" cy="100" r="62" fill="#D49A42" stroke="#9C6B23" stroke-width="2.5"/>
          <circle cx="100" cy="100" r="54" fill="none" stroke="#B67E2B" stroke-width="1.5" stroke-dasharray="6 4"/>
          <!-- حبات الصنوبر واللوز -->
          <ellipse cx="85" cy="82" rx="6" ry="3" transform="rotate(-25 85 82)" fill="#FFF3D6"/>
          <ellipse cx="115" cy="85" rx="6" ry="3" transform="rotate(30 115 85)" fill="#FFF3D6"/>
          <ellipse cx="100" cy="105" rx="7" ry="3.5" fill="#FFF3D6"/>
          <ellipse cx="82" cy="115" rx="6" ry="3" transform="rotate(15 82 115)" fill="#FFF3D6"/>
          <ellipse cx="118" cy="114" rx="6" ry="3" transform="rotate(-20 118 114)" fill="#FFF3D6"/>
          <!-- أوراق بقدونس خضراء -->
          <circle cx="100" cy="92" r="5" fill="#2E6F3E"/>
          <circle cx="94" cy="95" r="4" fill="#3B874D"/>
          <circle cx="106" cy="95" r="4" fill="#3B874D"/>
        `,

        // كبة حامض بالشلقم
        kubba_hamudh: `
          ${commonFrame}
          <circle cx="100" cy="100" r="64" fill="#B84A27"/>
          <circle cx="100" cy="100" r="58" fill="#C95934"/>
          <!-- قطع الشلغم الوردية -->
          <rect x="65" y="75" width="16" height="16" rx="4" fill="#F2B8C6" transform="rotate(12 65 75)"/>
          <rect x="118" y="110" width="15" height="15" rx="4" fill="#F2B8C6" transform="rotate(-15 118 110)"/>
          <!-- كرات الكبة -->
          <circle cx="96" cy="84" r="15" fill="#EFE4CE" stroke="#C7B28E" stroke-width="1.5"/>
          <circle cx="116" cy="92" r="14" fill="#EFE4CE" stroke="#C7B28E" stroke-width="1.5"/>
          <circle cx="88" cy="114" r="15" fill="#EFE4CE" stroke="#C7B28E" stroke-width="1.5"/>
          <!-- أوراق السلق الخضراء -->
          <path d="M68 112 Q78 100 84 114 Q74 122 68 112Z" fill="#2A5C34"/>
          <path d="M112 68 Q124 64 122 76 Q112 78 112 68Z" fill="#2A5C34"/>
        `,

        // كبة البرغل المقلية
        kubba_fried: `
          ${commonFrame}
          <ellipse cx="86" cy="88" rx="34" ry="17" transform="rotate(-28 86 88)" fill="#B5651D" stroke="#7D410E" stroke-width="2"/>
          <ellipse cx="114" cy="108" rx="34" ry="17" transform="rotate(-28 114 108)" fill="#C67428" stroke="#7D410E" stroke-width="2"/>
          <!-- شريحة ليمون -->
          <path d="M62 122 A18 18 0 0 0 92 134 Z" fill="#F4D03F" stroke="#D4AC0D" stroke-width="1.5"/>
          <!-- نعناع -->
          <circle cx="122" cy="74" r="7" fill="#2E7D32"/>
          <circle cx="130" cy="80" r="6" fill="#388E3C"/>
        `,

        // كبة الحلب والرز الصفراء
        kubba_halab: `
          ${commonFrame}
          <ellipse cx="84" cy="94" rx="30" ry="16" transform="rotate(20 84 94)" fill="#E5A922" stroke="#B57E0E" stroke-width="2"/>
          <ellipse cx="116" cy="98" rx="30" ry="16" transform="rotate(-15 116 98)" fill="#F0B933" stroke="#B57E0E" stroke-width="2"/>
          <ellipse cx="100" cy="122" rx="28" ry="15" fill="#E5A922" stroke="#B57E0E" stroke-width="2"/>
          <circle cx="100" cy="74" r="6" fill="#2E6F3E"/>
        `,

        // الدولمة الموصلية
        dolma: `
          ${commonFrame}
          <circle cx="100" cy="100" r="63" fill="#4A5D23"/>
          <!-- أصابع ورق العنب والسلق -->
          <rect x="64" y="72" width="32" height="11" rx="5" transform="rotate(-20 64 72)" fill="#5E7A29" stroke="#394B17" stroke-width="1.5"/>
          <rect x="102" y="68" width="32" height="11" rx="5" transform="rotate(22 102 68)" fill="#6B8A30" stroke="#394B17" stroke-width="1.5"/>
          <rect x="58" y="96" width="34" height="12" rx="5" fill="#556E24" stroke="#394B17" stroke-width="1.5"/>
          <rect x="106" y="96" width="34" height="12" rx="5" fill="#6B8A30" stroke="#394B17" stroke-width="1.5"/>
          <!-- بصلة محشية وباذنجان -->
          <circle cx="100" cy="118" r="16" fill="#F3E5D8" stroke="#C7A98E" stroke-width="2"/>
          <circle cx="100" cy="118" r="9" fill="#B84A27"/>
          <!-- حبات رمان -->
          <circle cx="92" cy="86" r="3" fill="#C0392B"/>
          <circle cx="108" cy="88" r="3" fill="#C0392B"/>
          <circle cx="100" cy="94" r="3" fill="#C0392B"/>
        `,

        // القوزي الموصلي بالتمن واللوز
        quzi: `
          ${commonFrame}
          <!-- جبل التمن الذهبي -->
          <ellipse cx="100" cy="110" rx="56" ry="36" fill="#F4D37E" stroke="#D4AA42" stroke-width="2"/>
          <!-- قطعة لحم القوزي المحمرة -->
          <path d="M72 95 Q100 62 130 92 Q122 114 98 112 Q74 110 72 95Z" fill="#7E3517" stroke="#54200B" stroke-width="2"/>
          <!-- لوز وزبيب -->
          <ellipse cx="76" cy="122" rx="5" ry="2.5" fill="#FFF7E2"/>
          <ellipse cx="96" cy="128" rx="5" ry="2.5" fill="#FFF7E2"/>
          <ellipse cx="118" cy="122" rx="5" ry="2.5" fill="#FFF7E2"/>
          <circle cx="86" cy="126" r="2.5" fill="#4A2311"/>
          <circle cx="108" cy="127" r="2.5" fill="#4A2311"/>
        `,

        // الباتشة الموصلية
        pacha: `
          ${commonFrame}
          <circle cx="100" cy="100" r="62" fill="#C88A36"/>
          <circle cx="100" cy="100" r="55" fill="#DDA04B"/>
          <!-- كروشات محشية -->
          <path d="M74 88 Q96 72 114 90 Q100 106 74 88Z" fill="#E8D3B9" stroke="#A68A68" stroke-width="2"/>
          <path d="M84 114 Q108 102 126 118 Q106 132 84 114Z" fill="#E8D3B9" stroke="#A68A68" stroke-width="2"/>
          <circle cx="76" cy="112" r="7" fill="#8C421E"/>
        `,

        // العروق الموصلية
        aroog: `
          ${commonFrame}
          <circle cx="100" cy="100" r="60" fill="#B86B2B" stroke="#7D4112" stroke-width="2.5"/>
          <!-- تقطيع المعينات الموصلية -->
          <line x1="60" y1="75" x2="140" y2="125" stroke="#6E350C" stroke-width="1.8"/>
          <line x1="60" y1="125" x2="140" y2="75" stroke="#6E350C" stroke-width="1.8"/>
          <line x1="100" y1="42" x2="100" y2="158" stroke="#6E350C" stroke-width="1.8"/>
          <!-- شرائح طماطم وبقدونس -->
          <circle cx="85" cy="95" r="8" fill="#C0392B"/>
          <circle cx="115" cy="105" r="8" fill="#C0392B"/>
          <circle cx="100" cy="80" r="4" fill="#2E6F3E"/>
        `,

        // الطرشي الموصلي الأحمر بالشوندر والشلغم
        torshi_red: `
          ${commonFrame}
          <!-- مرطبان الطرشي الزجاجي -->
          <rect x="68" y="58" width="64" height="86" rx="14" fill="#9E1933" stroke="#E0D6C8" stroke-width="3"/>
          <!-- غطاء المرطبان النحاسي -->
          <rect x="73" y="47" width="54" height="12" rx="4" fill="#C59B27" stroke="#8C6B11" stroke-width="1.5"/>
          <!-- شرائح الشوندر والشلغم والقرنبيط داخل المرطبان -->
          <circle cx="88" cy="84" r="11" fill="#6E0D20"/>
          <circle cx="112" cy="94" r="10" fill="#F4A4B8"/>
          <circle cx="88" cy="116" r="10" fill="#F8CBD6"/>
          <circle cx="112" cy="122" r="9" fill="#6E0D20"/>
          <ellipse cx="100" cy="104" rx="6" ry="4" fill="#FFF5E4"/>
        `,

        // طرشي الخيار والقثاء المحشي المدبس
        torshi_cucumber: `
          ${commonFrame}
          <rect x="68" y="58" width="64" height="86" rx="14" fill="#5C2C16" stroke="#E0D6C8" stroke-width="3"/>
          <rect x="73" y="47" width="54" height="12" rx="4" fill="#233827"/>
          <!-- حبات الخيار والقثاء المحشية -->
          <rect x="78" y="70" width="14" height="60" rx="7" fill="#557A2E" stroke="#355218" stroke-width="1.5"/>
          <line x1="85" y1="78" x2="85" y2="120" stroke="#B84A27" stroke-width="2.5" stroke-dasharray="3 2"/>
          <rect x="96" y="68" width="14" height="64" rx="7" fill="#668F38" stroke="#355218" stroke-width="1.5"/>
          <line x1="103" y1="76" x2="103" y2="122" stroke="#B84A27" stroke-width="2.5" stroke-dasharray="3 2"/>
          <rect x="113" y="74" width="12" height="54" rx="6" fill="#4D7028"/>
        `,

        // مخلل اللهانة والجزر والفلفل
        torshi_cabbage: `
          ${commonFrame}
          <rect x="68" y="58" width="64" height="86" rx="14" fill="#D99B26" stroke="#E0D6C8" stroke-width="3"/>
          <rect x="73" y="47" width="54" height="12" rx="4" fill="#B84A27"/>
          <!-- شرائح اللهانة والجزر والفلفل -->
          <path d="M76 80 Q100 72 124 84" stroke="#FFF4C2" stroke-width="6" stroke-linecap="round" fill="none"/>
          <path d="M76 98 Q100 90 124 102" stroke="#E65100" stroke-width="6" stroke-linecap="round" fill="none"/>
          <path d="M76 116 Q100 108 124 120" stroke="#2E7D32" stroke-width="5" stroke-linecap="round" fill="none"/>
          <circle cx="92" cy="130" r="4" fill="#C62828"/>
          <circle cx="110" cy="130" r="4" fill="#C62828"/>
        `,

        // مخلل الباذنجان المكدوس الموصلي
        torshi_makdous: `
          ${commonFrame}
          <rect x="68" y="58" width="64" height="86" rx="14" fill="#C9A236" stroke="#E0D6C8" stroke-width="3"/>
          <rect x="73" y="47" width="54" height="12" rx="4" fill="#C59B27"/>
          <!-- حبات الباذنجان الصغيرة -->
          <ellipse cx="88" cy="86" rx="11" ry="17" fill="#3B1D36"/>
          <ellipse cx="112" cy="90" rx="11" ry="17" fill="#4A2444"/>
          <ellipse cx="90" cy="118" rx="11" ry="16" fill="#3B1D36"/>
          <ellipse cx="112" cy="120" rx="10" ry="15" fill="#4A2444"/>
          <circle cx="88" cy="86" r="3" fill="#B84A27"/>
          <circle cx="112" cy="90" r="3" fill="#B84A27"/>
        `,

        // اللحم بعجين الموصلي
        lahm_bi_ajeen: `
          ${commonFrame}
          <circle cx="100" cy="100" r="64" fill="#E8C794" stroke="#C49A5B" stroke-width="2"/>
          <circle cx="100" cy="100" r="56" fill="#9E3B24"/>
          <circle cx="84" cy="84" r="4" fill="#2E7D32"/>
          <circle cx="116" cy="88" r="4" fill="#2E7D32"/>
          <circle cx="92" cy="116" r="4" fill="#2E7D32"/>
          <circle cx="112" cy="112" r="4" fill="#2E7D32"/>
          <ellipse cx="100" cy="98" rx="5" ry="2.5" fill="#FFF3D6"/>
        `,

        // البورك الموصلي
        borek: `
          ${commonFrame}
          <rect x="58" y="74" width="84" height="18" rx="8" transform="rotate(-12 100 83)" fill="#D99438" stroke="#9E6216" stroke-width="2"/>
          <rect x="58" y="96" width="84" height="18" rx="8" transform="rotate(-12 100 105)" fill="#E6A447" stroke="#9E6216" stroke-width="2"/>
          <rect x="64" y="118" width="76" height="17" rx="8" transform="rotate(-12 102 126)" fill="#D99438" stroke="#9E6216" stroke-width="2"/>
        `,

        // شوربة العدس بالكبة الصغيرة
        lentil_soup: `
          ${commonFrame}
          <circle cx="100" cy="100" r="62" fill="#D9822B"/>
          <circle cx="100" cy="100" r="56" fill="#E8983E"/>
          <circle cx="88" cy="90" r="8" fill="#F2DFC1"/>
          <circle cx="112" cy="94" r="8" fill="#F2DFC1"/>
          <circle cx="98" cy="114" r="8" fill="#F2DFC1"/>
          <path d="M114 70 A14 14 0 0 1 128 86 Z" fill="#F4D03F"/>
        `,

        // مرق البامية الموصلية
        bamya: `
          ${commonFrame}
          <circle cx="100" cy="100" r="62" fill="#A82C1E"/>
          <circle cx="100" cy="100" r="55" fill="#C43B2B"/>
          <ellipse cx="84" cy="86" rx="12" ry="5" transform="rotate(30 84 86)" fill="#4B7A2C"/>
          <ellipse cx="114" cy="92" rx="12" ry="5" transform="rotate(-25 114 92)" fill="#4B7A2C"/>
          <ellipse cx="92" cy="116" rx="12" ry="5" transform="rotate(-15 92 116)" fill="#4B7A2C"/>
          <circle cx="110" cy="114" r="7" fill="#F7EFE0"/>
          <circle cx="96" cy="98" r="8" fill="#6E2C1B"/>
        `,

        // الكليجة الموصلية
        kleicha: `
          ${commonFrame}
          <!-- قطعة كليجة مدورة منقوشة -->
          <circle cx="82" cy="86" r="24" fill="#DFA248" stroke="#9E681E" stroke-width="2"/>
          <circle cx="82" cy="86" r="14" fill="none" stroke="#6E3B16" stroke-width="3" stroke-dasharray="4 3"/>
          <!-- كليجة بالتمر حلزونية -->
          <circle cx="120" cy="96" r="22" fill="#E6AE58" stroke="#9E681E" stroke-width="2"/>
          <path d="M120 96 m-12 0 a12 12 0 1 0 24 0 a9 9 0 1 0 -18 0" fill="none" stroke="#5C2A12" stroke-width="3"/>
          <!-- قطعة ثالثة -->
          <circle cx="98" cy="124" r="21" fill="#DFA248" stroke="#9E681E" stroke-width="2"/>
          <circle cx="98" cy="124" r="8" fill="#5C2A12"/>
        `,

        // الزردة وحلاوة التمن بالزعفران
        zarda: `
          ${commonFrame}
          <circle cx="100" cy="100" r="62" fill="#F2B71D"/>
          <!-- زخرفة الدارسين (القرفة) الهندسية -->
          <line x1="65" y1="100" x2="135" y2="100" stroke="#7E3517" stroke-width="3" stroke-linecap="round"/>
          <line x1="100" y1="65" x2="100" y2="135" stroke="#7E3517" stroke-width="3" stroke-linecap="round"/>
          <ellipse cx="82" cy="82" rx="6" ry="3" fill="#FFF8E7"/>
          <ellipse cx="118" cy="82" rx="6" ry="3" fill="#FFF8E7"/>
          <ellipse cx="82" cy="118" rx="6" ry="3" fill="#FFF8E7"/>
          <ellipse cx="118" cy="118" rx="6" ry="3" fill="#FFF8E7"/>
        `
      };

      return `<svg viewBox="0 0 200 200" class="w-full h-full drop-shadow-sm" xmlns="http://www.w3.org/2000/svg">${illustrations[type] || illustrations.kubba_saray}</svg>`;
    }

    // -----------------------------------------------------------------------
    // 2. قاعدة بيانات الوصفات الموصلية الشاملة (18 وصفة أصيلة ومكتملة)
    // -----------------------------------------------------------------------
    const RECIPES_DATA = [
      // ==================== 1. الكُبب الموصلية ====================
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
          { amount: 750, unit: