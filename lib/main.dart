<!DOCTYPE html>
<html lang="ar" dir="rtl" class="light">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>إنجازي اليومي — إدارة الأعمال والروتين</title>

  <!-- الخط العربي الواضح (Tajawal + IBM Plex Sans Arabic) -->
  <link rel="preconnect" href="https://fonts.googleapis.com" />
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
  <link href="https://fonts.googleapis.com/css2?family=IBM+Plex+Sans+Arabic:wght@400;500;600;700&family=Tajawal:wght@500;700;800&display=swap" rel="stylesheet" />

  <!-- Tailwind CSS -->
  <script src="https://cdn.tailwindcss.com"></script>
  <script>
    tailwind.config = {
      darkMode: 'class',
      theme: {
        extend: {
          fontFamily: {
            sans: ['IBM Plex Sans Arabic', 'Tajawal', 'sans-serif'],
            display: ['Tajawal', 'IBM Plex Sans Arabic', 'sans-serif'],
          },
          colors: {
            brand: {
              50: '#eef2ff',
              100: '#e0e7ff',
              500: '#4f46e5',
              600: '#4338ca',
              700: '#3730a3',
            },
          },
          boxShadow: {
            soft: '0 4px 20px -2px rgba(15, 23, 42, 0.05), 0 1px 3px 0 rgba(15, 23, 42, 0.03)',
            cardHover: '0 10px 25px -5px rgba(79, 70, 229, 0.12), 0 4px 10px -2px rgba(15, 23, 42, 0.04)',
          },
        },
      },
    };
  </script>

  <!-- Lucide Icons -->
  <script src="https://unpkg.com/lucide@latest/dist/umd/lucide.min.js"></script>

  <style>
    :root {
      --bg-page: #f8fafc;
      --bg-surface: #ffffff;
      --bg-subtle: #f1f5f9;
      --border-color: #e2e8f0;
      --text-main: #0f172a;
      --text-muted: #64748b;
    }

    html.dark {
      --bg-page: #0b1120;
      --bg-surface: #131c31;
      --bg-subtle: #1e293b;
      --border-color: #26334d;
      --text-main: #f8fafc;
      --text-muted: #94a3b8;
    }

    body {
      background-color: var(--bg-page);
      color: var(--text-main);
      font-family: 'IBM Plex Sans Arabic', 'Tajawal', sans-serif;
      transition: background-color 0.25s ease, color 0.25s ease;
      -webkit-tap-highlight-color: transparent;
    }

    .task-card {
      transition: transform 0.2s ease, box-shadow 0.2s ease, border-color 0.2s ease, opacity 0.2s ease;
    }
    .task-card:hover {
      transform: translateY(-2px);
    }
    .task-card.dragging {
      opacity: 0.55;
      transform: scale(0.98);
      border-style: dashed;
      border-color: #4f46e5;
    }
    .task-card.drag-over {
      border-top: 3px solid #4f46e5;
    }

    .check-pop {
      animation: checkPop 0.28s cubic-bezier(0.34, 1.56, 0.64, 1);
    }
    @keyframes checkPop {
      0% { transform: scale(0.8); }
      60% { transform: scale(1.18); }
      100% { transform: scale(1); }
    }

    ::-webkit-scrollbar {
      width: 7px;
      height: 7px;
    }
    ::-webkit-scrollbar-track {
      background: transparent;
    }
    ::-webkit-scrollbar-thumb {
      background: rgba(100, 116, 139, 0.3);
      border-radius: 9999px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: rgba(100, 116, 139, 0.5);
    }
  </style>
</head>
<body class="min-h-screen selection:bg-indigo-500 selection:text-white">

  <!-- الشريط العلوي -->
  <header class="sticky top-0 z-30 border-b border-slate-200/80 dark:border-slate-800/80 bg-white/85 dark:bg-[#131c31]/85 backdrop-blur-md">
    <div class="max-w-5xl mx-auto px-4 sm:px-6 h-16 flex items-center justify-between gap-3">
      <div class="flex items-center gap-3">
        <div class="w-10 h-10 rounded-xl bg-gradient-to-tr from-indigo-600 to-violet-500 text-white flex items-center justify-center shadow-md shadow-indigo-500/20">
          <i data-lucide="check-circle-2" class="w-5 h-5"></i>
        </div>
        <div>
          <h1 class="font-display font-extrabold text-lg sm:text-xl tracking-tight leading-none">إنجازي اليومي</h1>
          <p id="currentDateLabel" class="text-xs text-slate-500 dark:text-slate-400 mt-1"></p>
        </div>
      </div>

      <div class="flex items-center gap-1.5 sm:gap-2">
        <!-- زر محاكاة يوم جديد لاختبار المهام المتكررة -->
        <button
          id="simulateNewDayBtn"
          type="button"
          title="بدء يوم جديد (تجديد المهام الروتينية المتكررة)"
          class="hidden sm:inline-flex items-center gap-1.5 px-3 py-2 rounded-xl text-xs font-semibold bg-slate-100 hover:bg-slate-200 dark:bg-slate-800 dark:hover:bg-slate-700 text-slate-700 dark:text-slate-200 transition cursor-pointer"
        >
          <i data-lucide="sunrise" class="w-4 h-4 text-amber-500"></i>
          <span>يوم جديد</span>
        </button>

        <!-- تصدير JSON -->
        <button
          id="exportJsonBtn"
          type="button"
          title="تصدير نسخة احتياطية (JSON)"
          class="p-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 dark:bg-slate-800 dark:hover:bg-slate-700 text-slate-700 dark:text-slate-200 transition cursor-pointer"
        >
          <i data-lucide="download" class="w-4 h-4"></i>
        </button>

        <!-- استيراد JSON -->
        <button
          id="importJsonBtn"
          type="button"
          title="استيراد نسخة احتياطية (JSON)"
          class="p-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 dark:bg-slate-800 dark:hover:bg-slate-700 text-slate-700 dark:text-slate-200 transition cursor-pointer"
        >
          <i data-lucide="upload" class="w-4 h-4"></i>
        </button>
        <input id="importFileInput" type="file" accept=".json,application/json" class="hidden" />

        <!-- تبديل الوضع النهاري / الليلي -->
        <button
          id="themeToggleBtn"
          type="button"
          aria-label="تبديل الوضع النهاري والليلي"
          class="p-2.5 rounded-xl bg-indigo-50 hover:bg-indigo-100 dark:bg-indigo-950/70 dark:hover:bg-indigo-900/70 text-indigo-600 dark:text-indigo-300 transition cursor-pointer"
        >
          <i id="themeIcon" data-lucide="moon" class="w-4 h-4"></i>
        </button>
      </div>
    </div>
  </header>

  <!-- المحتوى الرئيسي -->
  <main class="max-w-5xl mx-auto px-4 sm:px-6 py-6 space-y-6">

    <!-- 1. شريط التقدم اليومي الذكي -->
    <section aria-label="شريط التقدم اليومي" class="rounded-2xl bg-white dark:bg-[#131c31] border border-slate-200/80 dark:border-slate-800 p-5 shadow-soft">
      <div class="flex flex-col sm:flex-row sm:items-center justify-between gap-2 mb-3">
        <div>
          <span class="text-xs font-semibold uppercase tracking-wider text-indigo-600 dark:text-indigo-400">مؤشر الإنجاز اليومي</span>
          <h2 id="progressHeadline" class="font-display font-bold text-lg sm:text-xl mt-0.5">لا توجد مهام مضافة بعد</h2>
        </div>
        <div class="flex items-center gap-2 self-start sm:self-auto px-3 py-1.5 rounded-full bg-indigo-50 dark:bg-indigo-950/60 text-indigo-700 dark:text-indigo-300 text-xs sm:text-sm font-bold">
          <i data-lucide="sparkles" class="w-4 h-4 shrink-0"></i>
          <span id="motivationalQuote">ابدأ بإضافة أول مهمة ليومك!</span>
        </div>
      </div>

      <!-- شريط التقدم المرئي -->
      <div class="w-full h-3.5 rounded-full bg-slate-100 dark:bg-slate-800 overflow-hidden p-0.5">
        <div
          id="progressBarFill"
          class="h-full rounded-full bg-gradient-to-l from-indigo-600 via-indigo-500 to-emerald-500 transition-all duration-500 ease-out"
          style="width: 0%"
        ></div>
      </div>

      <div class="flex items-center justify-between text-xs text-slate-500 dark:text-slate-400 mt-2.5">
        <span id="progressStatsDetail">0 مكتملة • 0 قيد التنفيذ</span>
        <span id="progressPercentText" class="font-bold text-slate-700 dark:text-slate-200">0%</span>
      </div>
    </section>

    <!-- 2. نموذج إضافة مهمة سريعة -->
    <section aria-label="إضافة مهمة جديدة" class="rounded-2xl bg-white dark:bg-[#131c31] border border-slate-200/80 dark:border-slate-800 p-5 shadow-soft">
      <form id="addTaskForm" class="space-y-4">
        <div class="flex flex-col sm:flex-row gap-3">
          <div class="relative flex-1">
            <input
              id="taskTitleInput"
              type="text"
              required
              placeholder="ما المهمة التي تريد إنجازها اليوم؟ (مثال: مراجعة تقرير المشروع)"
              class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50/70 dark:bg-slate-800/70 px-4 py-3 text-sm sm:text-base placeholder:text-slate-400 focus:outline-none focus:ring-2 focus:ring-indigo-500/40 focus:border-indigo-500 transition"
            />
          </div>
          <button
            type="submit"
            class="inline-flex items-center justify-center gap-2 px-6 py-3 rounded-xl bg-indigo-600 hover:bg-indigo-700 active:scale-[0.99] text-white font-semibold text-sm sm:text-base shadow-md shadow-indigo-600/20 transition cursor-pointer shrink-0"
          >
            <i data-lucide="plus" class="w-5 h-5"></i>
            <span>إضافة مهمة</span>
          </button>
        </div>

        <!-- خيارات سريعة: الوقت/الفترة، الأولوية، التصنيف، مهمة متكررة -->
        <div class="grid grid-cols-1 sm:grid-cols-2 lg:grid-cols-4 gap-3 pt-1">
          <!-- وقت أو فترة مقترحة -->
          <div>
            <label for="taskTimeInput" class="block text-xs font-medium text-slate-500 dark:text-slate-400 mb-1">الوقت أو الفترة المقترحة</label>
            <div class="relative">
              <input
                id="taskTimeInput"
                type="text"
                list="suggestedPeriods"
                placeholder="مثال: 09:00 ص أو الفترة الصباحية"
                class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50/50 dark:bg-slate-800/50 px-3 py-2 text-xs sm:text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500/30 focus:border-indigo-500"
              />
              <datalist id="suggestedPeriods">
                <option value="الفترة الصباحية"></option>
                <option value="فترة الظهيرة"></option>
                <option value="الفترة المسائية"></option>
                <option value="قبل النوم"></option>
              </datalist>
            </div>
          </div>

          <!-- درجة الأولوية -->
          <div>
            <label for="taskPriorityInput" class="block text-xs font-medium text-slate-500 dark:text-slate-400 mb-1">درجة الأولوية</label>
            <select
              id="taskPriorityInput"
              class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50/50 dark:bg-slate-800/50 px-3 py-2 text-xs sm:text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500/30 focus:border-indigo-500 cursor-pointer"
            >
              <option value="high">🔴 أولوية عالية</option>
              <option value="medium" selected>🟡 أولوية متوسطة</option>
              <option value="low">🟢 أولوية منخفضة</option>
            </select>
          </div>

          <!-- التصنيف -->
          <div>
            <label for="taskCategoryInput" class="block text-xs font-medium text-slate-500 dark:text-slate-400 mb-1">التصنيف</label>
            <select
              id="taskCategoryInput"
              class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50/50 dark:bg-slate-800/50 px-3 py-2 text-xs sm:text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500/30 focus:border-indigo-500 cursor-pointer"
            >
              <option value="work">💼 عمل</option>
              <option value="study">📚 دراسة</option>
              <option value="health">🏃 صحة</option>
              <option value="personal" selected>🌿 شخصي</option>
            </select>
          </div>

          <!-- مهمة يومية متكررة -->
          <div class="flex items-end">
            <label
              for="taskRecurringInput"
              class="w-full flex items-center justify-between gap-2 rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50/50 dark:bg-slate-800/50 px-3.5 py-2 cursor-pointer select-none hover:border-indigo-400 transition"
            >
              <span class="flex items-center gap-2 text-xs sm:text-sm font-medium">
                <i data-lucide="repeat" class="w-4 h-4 text-indigo-500"></i>
                <span>روتين يومي متكرر</span>
              </span>
              <input
                id="taskRecurringInput"
                type="checkbox"
                class="w-4 h-4 rounded accent-indigo-600 cursor-pointer"
              />
            </label>
          </div>
        </div>
      </form>
    </section>

    <!-- الشبكة الرئيسية: قائمة المهام (8 أعمدة) + ملخص نهاية اليوم (4 أعمدة) -->
    <div class="grid grid-cols-1 lg:grid-cols-12 gap-6 items-start">

      <!-- 3. قائمة المهام والفلترة -->
      <section aria-label="قائمة المهام اليومية" class="lg:col-span-8 space-y-4">

        <!-- شريط الفلاتر والبحث -->
        <div class="rounded-2xl bg-white dark:bg-[#131c31] border border-slate-200/80 dark:border-slate-800 p-4 shadow-soft space-y-3">
          <div class="flex flex-wrap items-center justify-between gap-2">
            <!-- فلتر الحالة -->
            <div class="inline-flex rounded-xl bg-slate-100 dark:bg-slate-800 p-1" role="tablist">
              <button data-status="all" type="button" class="status-filter-btn px-3.5 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition cursor-pointer bg-white dark:bg-[#131c31] text-indigo-600 dark:text-indigo-400 shadow-sm">
                الكل
              </button>
              <button data-status="pending" type="button" class="status-filter-btn px-3.5 py-1.5 rounded-lg text-xs sm:text-sm font-semibold text-slate-600 dark:text-slate-300 hover:text-slate-900 dark:hover:text-white transition cursor-pointer">
                قيد التنفيذ
              </button>
              <button data-status="completed" type="button" class="status-filter-btn px-3.5 py-1.5 rounded-lg text-xs sm:text-sm font-semibold text-slate-600 dark:text-slate-300 hover:text-slate-900 dark:hover:text-white transition cursor-pointer">
                مكتملة
              </button>
            </div>

            <!-- البحث السريع -->
            <div class="relative flex-1 min-w-[180px] max-w-xs">
              <i data-lucide="search" class="w-4 h-4 text-slate-400 absolute right-3 top-1/2 -translate-y-1/2 pointer-events-none"></i>
              <input
                id="searchTaskInput"
                type="text"
                placeholder="ابحث في المهام..."
                class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50/70 dark:bg-slate-800/70 pr-9 pl-3 py-1.5 text-xs sm:text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500/30 focus:border-indigo-500"
              />
            </div>
          </div>

          <!-- فلترة حسب التصنيف والأولوية -->
          <div class="flex flex-wrap items-center gap-2 pt-1 border-t border-slate-100 dark:border-slate-800/80">
            <select
              id="filterCategorySelect"
              aria-label="فلترة حسب التصنيف"
              class="rounded-lg border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 px-2.5 py-1.5 text-xs font-medium focus:outline-none focus:border-indigo-500 cursor-pointer"
            >
              <option value="all">كل التصنيفات</option>
              <option value="work">💼 عمل</option>
              <option value="study">📚 دراسة</option>
              <option value="health">🏃 صحة</option>
              <option value="personal">🌿 شخصي</option>
            </select>

            <select
              id="filterPrioritySelect"
              aria-label="فلترة حسب الأولوية"
              class="rounded-lg border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 px-2.5 py-1.5 text-xs font-medium focus:outline-none focus:border-indigo-500 cursor-pointer"
            >
              <option value="all">كل الأولويات</option>
              <option value="high">🔴 عالية</option>
              <option value="medium">🟡 متوسطة</option>
              <option value="low">🟢 منخفضة</option>
            </select>

            <button
              id="resetFiltersBtn"
              type="button"
              class="mr-auto text-xs text-indigo-600 dark:text-indigo-400 hover:underline font-medium hidden cursor-pointer"
            >
              إعادة ضبط الفلاتر
            </button>
          </div>
        </div>

        <!-- حاوية بطاقات المهام -->
        <div id="tasksList" class="space-y-3"></div>

        <!-- حالة عدم وجود مهام -->
        <div id="emptyState" class="hidden rounded-2xl bg-white dark:bg-[#131c31] border border-dashed border-slate-300 dark:border-slate-700 p-10 text-center">
          <div class="w-14 h-14 rounded-2xl bg-indigo-50 dark:bg-indigo-950/60 text-indigo-500 flex items-center justify-center mx-auto mb-3">
            <i data-lucide="clipboard-list" class="w-7 h-7"></i>
          </div>
          <h3 id="emptyStateTitle" class="font-display font-bold text-base sm:text-lg">لا توجد مهام مطابقة</h3>
          <p id="emptyStateDesc" class="text-xs sm:text-sm text-slate-500 dark:text-slate-400 mt-1 max-w-sm mx-auto">
            أضف مهمة جديدة من الأعلى أو غيّر خيارات الفلترة لعرض مهامك.
          </p>
        </div>
      </section>

      <!-- 4. ملخص سريع لنهاية اليوم -->
      <aside aria-label="ملخص نهاية اليوم" class="lg:col-span-4 space-y-4">
        <div class="rounded-2xl bg-white dark:bg-[#131c31] border border-slate-200/80 dark:border-slate-800 p-5 shadow-soft space-y-4">
          <div class="flex items-center justify-between">
            <h2 class="font-display font-bold text-base sm:text-lg flex items-center gap-2">
              <i data-lucide="moon-star" class="w-5 h-5 text-indigo-500"></i>
              <span>ملخص نهاية اليوم</span>
            </h2>
            <span class="text-[11px] px-2.5 py-0.5 rounded-full bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300 font-medium">
              حفظ تلقائي
            </span>
          </div>

          <!-- إحصائيتان سريعتان -->
          <div class="grid grid-cols-2 gap-3">
            <div class="rounded-xl bg-emerald-50/80 dark:bg-emerald-950/30 border border-emerald-200/60 dark:border-emerald-800/40 p-3.5">
              <div class="text-xs text-emerald-700 dark:text-emerald-300 font-medium">المنجزة اليوم</div>
              <div id="summaryCompletedCount" class="font-display font-extrabold text-2xl text-emerald-600 dark:text-emerald-400 mt-1">0</div>
            </div>
            <div class="rounded-xl bg-amber-50/80 dark:bg-amber-950/30 border border-amber-200/60 dark:border-amber-800/40 p-3.5">
              <div class="text-xs text-amber-700 dark:text-amber-300 font-medium">المتبقية</div>
              <div id="summaryRemainingCount" class="font-display font-extrabold text-2xl text-amber-600 dark:text-amber-400 mt-1">0</div>
            </div>
          </div>

          <!-- قائمة مختصرة بالمهام المتبقية -->
          <div>
            <div class="text-xs font-semibold text-slate-500 dark:text-slate-400 mb-2">المهام غير المكتملة حالياً:</div>
            <ul id="remainingTasksPreview" class="space-y-1.5 max-h-44 overflow-y-auto text-xs"></ul>
          </div>

          <!-- زر ترحيل المهام المتبقية للغد -->
          <button
            id="rolloverTasksBtn"
            type="button"
            class="w-full inline-flex items-center justify-center gap-2 px-4 py-3 rounded-xl bg-slate-900 hover:bg-slate-800 dark:bg-indigo-600 dark:hover:bg-indigo-700 text-white font-semibold text-xs sm:text-sm transition cursor-pointer disabled:opacity-45 disabled:cursor-not-allowed"
          >
            <i data-lucide="corner-up-left" class="w-4 h-4"></i>
            <span>ترحيل المهام المتبقية للغد</span>
          </button>

          <!-- زر يوم جديد على الهاتف -->
          <button
            id="mobileNewDayBtn"
            type="button"
            class="sm:hidden w-full inline-flex items-center justify-center gap-2 px-4 py-2.5 rounded-xl bg-slate-100 hover:bg-slate-200 dark:bg-slate-800 dark:hover:bg-slate-700 text-slate-700 dark:text-slate-200 font-semibold text-xs transition cursor-pointer"
          >
            <i data-lucide="sunrise" class="w-4 h-4 text-amber-500"></i>
            <span>بدء يوم جديد (تجديد الروتين)</span>
          </button>
        </div>

        <!-- بطاقة ملاحظة النسخ الاحتياطي -->
        <div class="rounded-2xl bg-indigo-50/70 dark:bg-indigo-950/30 border border-indigo-200/60 dark:border-indigo-800/40 p-4 text-xs text-slate-600 dark:text-slate-300 leading-relaxed">
          <div class="font-bold text-indigo-700 dark:text-indigo-300 mb-1 flex items-center gap-1.5">
            <i data-lucide="shield-check" class="w-4 h-4"></i>
            <span>بياناتك محفوظة محلياً</span>
          </div>
          يتم حفظ جميع مهامك وتفضيلاتك تلقائياً في متصفحك. يمكنك استخدام أزرار التصدير والاستيراد في الشريط العلوي لحفظ نسخة احتياطية بصيغة <span class="font-mono font-semibold">JSON</span>.
        </div>
      </aside>
    </div>
  </main>

  <!-- نافذة تعديل المهمة (Modal) -->
  <div id="editModal" class="fixed inset-0 z-50 hidden items-center justify-center bg-slate-950/60 backdrop-blur-xs p-4">
    <div class="w-full max-w-md rounded-2xl bg-white dark:bg-[#131c31] border border-slate-200 dark:border-slate-700 p-6 shadow-2xl space-y-4">
      <div class="flex items-center justify-between">
        <h3 class="font-display font-bold text-lg">تعديل المهمة</h3>
        <button id="closeEditModalBtn" type="button" class="p-1.5 rounded-lg hover:bg-slate-100 dark:hover:bg-slate-800 text-slate-500 cursor-pointer">
          <i data-lucide="x" class="w-5 h-5"></i>
        </button>
      </div>

      <form id="editTaskForm" class="space-y-3.5">
        <input id="editTaskId" type="hidden" />
        <div>
          <label for="editTaskTitle" class="block text-xs font-medium text-slate-500 dark:text-slate-400 mb-1">عنوان المهمة</label>
          <input
            id="editTaskTitle"
            type="text"
            required
            class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 px-3.5 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500/40 focus:border-indigo-500"
          />
        </div>

        <div>
          <label for="editTaskTime" class="block text-xs font-medium text-slate-500 dark:text-slate-400 mb-1">الوقت أو الفترة المقترحة</label>
          <input
            id="editTaskTime"
            type="text"
            placeholder="مثال: 05:00 م أو الفترة المسائية"
            class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 px-3.5 py-2.5 text-sm focus:outline-none focus:ring-2 focus:ring-indigo-500/40 focus:border-indigo-500"
          />
        </div>

        <div class="grid grid-cols-2 gap-3">
          <div>
            <label for="editTaskPriority" class="block text-xs font-medium text-slate-500 dark:text-slate-400 mb-1">الأولوية</label>
            <select
              id="editTaskPriority"
              class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 px-3 py-2 text-sm focus:outline-none focus:border-indigo-500 cursor-pointer"
            >
              <option value="high">🔴 عالية</option>
              <option value="medium">🟡 متوسطة</option>
              <option value="low">🟢 منخفضة</option>
            </select>
          </div>

          <div>
            <label for="editTaskCategory" class="block text-xs font-medium text-slate-500 dark:text-slate-400 mb-1">التصنيف</label>
            <select
              id="editTaskCategory"
              class="w-full rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800 px-3 py-2 text-sm focus:outline-none focus:border-indigo-500 cursor-pointer"
            >
              <option value="work">💼 عمل</option>
              <option value="study">📚 دراسة</option>
              <option value="health">🏃 صحة</option>
              <option value="personal">🌿 شخصي</option>
            </select>
          </div>
        </div>

        <label class="flex items-center justify-between rounded-xl border border-slate-200 dark:border-slate-700 bg-slate-50 dark:bg-slate-800/60 px-3.5 py-2.5 cursor-pointer">
          <span class="flex items-center gap-2 text-sm font-medium">
            <i data-lucide="repeat" class="w-4 h-4 text-indigo-500"></i>
            <span>مهمة يومية متكررة (روتين)</span>
          </span>
          <input id="editTaskRecurring" type="checkbox" class="w-4 h-4 rounded accent-indigo-600 cursor-pointer" />
        </label>

        <div class="flex items-center justify-end gap-2 pt-2">
          <button type="button" id="cancelEditBtn" class="px-4 py-2 rounded-xl text-sm font-medium bg-slate-100 hover:bg-slate-200 dark:bg-slate-800 dark:hover:bg-slate-700 transition cursor-pointer">
            إلغاء
          </button>
          <button type="submit" class="px-5 py-2 rounded-xl text-sm font-semibold bg-indigo-600 hover:bg-indigo-700 text-white transition cursor-pointer">
            حفظ التعديلات
          </button>
        </div>
      </form>
    </div>
  </div>

  <!-- تنبيه منبثق (Toast) -->
  <div id="toastContainer" class="fixed bottom-5 left-5 z-50 flex flex-col gap-2 pointer-events-none"></div>

  <script>
    const STORAGE_KEY = 'daily_tasks_app_v1';

    const CATEGORY_META = {
      work: { label: 'عمل', icon: 'briefcase', badge: 'bg-blue-50 text-blue-700 dark:bg-blue-950/60 dark:text-blue-300 border-blue-200/60 dark:border-blue-800/40' },
      study: { label: 'دراسة', icon: 'book-open', badge: 'bg-purple-50 text-purple-700 dark:bg-purple-950/60 dark:text-purple-300 border-purple-200/60 dark:border-purple-800/40' },
      health: { label: 'صحة', icon: 'heart-pulse', badge: 'bg-rose-50 text-rose-700 dark:bg-rose-950/60 dark:text-rose-300 border-rose-200/60 dark:border-rose-800/40' },
      personal: { label: 'شخصي', icon: 'sparkles', badge: 'bg-teal-50 text-teal-700 dark:bg-teal-950/60 dark:text-teal-300 border-teal-200/60 dark:border-teal-800/40' },
    };

    const PRIORITY_META = {
      high: { label: 'عالية', dot: 'bg-rose-500', badge: 'bg-rose-50 text-rose-700 dark:bg-rose-950/60 dark:text-rose-300' },
      medium: { label: 'متوسطة', dot: 'bg-amber-400', badge: 'bg-amber-50 text-amber-700 dark:bg-amber-950/60 dark:text-amber-300' },
      low: { label: 'منخفضة', dot: 'bg-emerald-500', badge: 'bg-emerald-50 text-emerald-700 dark:bg-emerald-950/60 dark:text-emerald-300' },
    };

    function getTodayISO() {
      const now = new Date();
      const y = now.getFullYear();
      const m = String(now.getMonth() + 1).padStart(2, '0');
      const d = String(now.getDate()).padStart(2, '0');
      return `${y}-${m}-${d}`;
    }

    function formatArabicDate() {
      const now = new Date();
      return new Intl.DateTimeFormat('ar-EG', {
        weekday: 'long',
        day: 'numeric',
        month: 'long',
        year: 'numeric',
      }).format(now);
    }

    function createSampleTasks() {
      return [
        {
          id: crypto.randomUUID ? crypto.randomUUID() : String(Date.now() + 1),
          title: 'قراءة ورد اليوم أو مراجعة الأهداف الصباحية',
          time: 'الفترة الصباحية',
          priority: 'high',
          category: 'personal',
          recurring: true,
          completed: true,
          rolledOver: false,
        },
        {
          id: crypto.randomUUID ? crypto.randomUUID() : String(Date.now() + 2),
          title: 'إنهاء المهام الأساسية للعمل قبل الظهر',
          time: '10:30 ص',
          priority: 'high',
          category: 'work',
          recurring: false,
          completed: false,
          rolledOver: false,
        },
        {
          id: crypto.randomUUID ? crypto.randomUUID() : String(Date.now() + 3),
          title: 'مشي سريع أو تمرين رياضي لمدة 25 دقيقة',
          time: 'الفترة المسائية',
          priority: 'medium',
          category: 'health',
          recurring: true,
          completed: false,
          rolledOver: false,
        },
      ];
    }

    function loadState() {
      const today = getTodayISO();
      try {
        const raw = localStorage.getItem(STORAGE_KEY);
        if (!raw) {
          return {
            theme: 'light',
            lastActiveDate: today,
            tasks: createSampleTasks(),
          };
        }
        const parsed = JSON.parse(raw);
        let tasks = Array.isArray(parsed.tasks) ? parsed.tasks : [];

        // إذا تغيّر التاريخ منذ آخر زيارة، نجدد المهام الروتينية المتكررة تلقائياً
        if (parsed.lastActiveDate && parsed.lastActiveDate !== today) {
          tasks = rolloverForNewDay(tasks);
        }

        return {
          theme: parsed.theme === 'dark' ? 'dark' : 'light',
          lastActiveDate: today,
          tasks,
        };
      } catch (e) {
        return {
          theme: 'light',
          lastActiveDate: today,
          tasks: createSampleTasks(),
        };
      }
    }

    function rolloverForNewDay(currentTasks) {
      const nextTasks = [];
      currentTasks.forEach((task) => {
        if (task.recurring) {
          // المهمة المتكررة تعود لليوم الجديد بحالة غير مكتملة
          nextTasks.push({
            ...task,
            id: crypto.randomUUID ? crypto.randomUUID() : `${Date.now()}-${Math.random()}`,
            completed: false,
            rolledOver: false,
          });
        } else if (!task.completed) {
          // المهام غير المتكررة التي لم تُنجز تبقى لليوم الجديد
          nextTasks.push({
            ...task,
            rolledOver: true,
          });
        }
      });
      return nextTasks;
    }

    let state = loadState();
    let filters = {
      status: 'all',
      category: 'all',
      priority: 'all',
      search: '',
    };

    function saveState() {
      state.lastActiveDate = getTodayISO();
      localStorage.setItem(STORAGE_KEY, JSON.stringify(state));
    }

    function applyTheme() {
      const htmlEl = document.documentElement;
      const iconEl = document.getElementById('themeIcon');
      if (state.theme === 'dark') {
        htmlEl.classList.add('dark');
        iconEl.setAttribute('data-lucide', 'sun');
      } else {
        htmlEl.classList.remove('dark');
        iconEl.setAttribute('data-lucide', 'moon');
      }
      lucide.createIcons();
    }

    function showToast(message, type = 'info') {
      const container = document.getElementById('toastContainer');
      const toast = document.createElement('div');
      const colorMap = {
        info: 'bg-slate-900 text-white dark:bg-slate-100 dark:text-slate-900',
        success: 'bg-emerald-600 text-white',
        warn: 'bg-amber-600 text-white',
      };
      toast.className = `px-4 py-2.5 rounded-xl text-xs sm:text-sm font-semibold shadow-lg transition-all duration-300 ${colorMap[type] || colorMap.info}`;
      toast.textContent = message;
      container.appendChild(toast);

      setTimeout(() => {
        toast.style.opacity = '0';
        toast.style.transform = 'translateY(8px)';
        setTimeout(() => toast.remove(), 250);
      }, 2600);
    }

    function escapeHTML(str = '') {
      return str
        .replace(/&/g, '&amp;')
        .replace(/</g, '&lt;')
        .replace(/>/g, '&gt;')
        .replace(/"/g, '&quot;')
        .replace(/'/g, '&#039;');
    }

    function getMotivationalMessage(percent, total, completed) {
      if (total === 0) return 'ابدأ بإضافة أول مهمة ليومك!';
      if (completed === 0) return 'خطوة واحدة صغيرة تكفي للانطلاق الآن.';
      if (percent < 50) return 'بداية موفقة! استمر في وتيرتك الهادئة.';
      if (percent < 100) return 'أداء رائع! أنت قريب جداً من إنهاء مهام اليوم.';
      return 'مذهل! أتممت جميع مهامك اليوم بنجاح 🎉';
    }

    function renderProgress() {
      const total = state.tasks.length;
      const completed = state.tasks.filter((t) => t.completed).length;
      const pending = total - completed;
      const percent = total === 0 ? 0 : Math.round((completed / total) * 100);

      document.getElementById('progressHeadline').textContent =
        total === 0
          ? 'لا توجد مهام مضافة بعد'
          : `تم إنجاز ${completed} من ${total} مهام — ${percent}%`;

      document.getElementById('progressBarFill').style.width = `${percent}%`;
      document.getElementById('progressPercentText').textContent = `${percent}%`;
      document.getElementById('progressStatsDetail').textContent =
        `${completed} مكتملة • ${pending} قيد التنفيذ`;
      document.getElementById('motivationalQuote').textContent =
        getMotivationalMessage(percent, total, completed);
    }

    function renderEndOfDaySummary() {
      const completedTasks = state.tasks.filter((t) => t.completed);
      const remainingTasks = state.tasks.filter((t) => !t.completed);

      document.getElementById('summaryCompletedCount').textContent = completedTasks.length;
      document.getElementById('summaryRemainingCount').textContent = remainingTasks.length;

      const previewList = document.getElementById('remainingTasksPreview');
      previewList.innerHTML = '';

      if (remainingTasks.length === 0) {
        previewList.innerHTML = `<li class="text-emerald-600 dark:text-emerald-400 font-medium py-1">✨ لا توجد مهام متبقية، يومك مكتمل!</li>`;
      } else {
        remainingTasks.forEach((task) => {
          const li = document.createElement('li');
          li.className = 'flex items-center gap-2 py-1 px-2 rounded-lg bg-slate-50 dark:bg-slate-800/60 text-slate-700 dark:text-slate-300';
          li.innerHTML = `<span class="w-1.5 h-1.5 rounded-full ${PRIORITY_META[task.priority]?.dot || 'bg-slate-400'} shrink-0"></span><span class="truncate">${escapeHTML(task.title)}</span>`;
          previewList.appendChild(li);
        });
      }

      const rolloverBtn = document.getElementById('rolloverTasksBtn');
      rolloverBtn.disabled = remainingTasks.length === 0;
    }

    function getFilteredTasks() {
      return state.tasks.filter((task) => {
        if (filters.status === 'completed' && !task.completed) return false;
        if (filters.status === 'pending' && task.completed) return false;
        if (filters.category !== 'all' && task.category !== filters.category) return false;
        if (filters.priority !== 'all' && task.priority !== filters.priority) return false;
        if (filters.search.trim() !== '') {
          const q = filters.search.trim().toLowerCase();
          const inTitle = task.title.toLowerCase().includes(q);
          const inTime = (task.time || '').toLowerCase().includes(q);
          if (!inTitle && !inTime) return false;
        }
        return true;
      });
    }

    function hasActiveFilters() {
      return (
        filters.status !== 'all' ||
        filters.category !== 'all' ||
        filters.priority !== 'all' ||
        filters.search.trim() !== ''
      );
    }

    let draggedTaskId = null;

    function renderTasks() {
      const listEl = document.getElementById('tasksList');
      const emptyEl = document.getElementById('emptyState');
      const resetBtn = document.getElementById('resetFiltersBtn');
      resetBtn.classList.toggle('hidden', !hasActiveFilters());

      const filtered = getFilteredTasks();
      listEl.innerHTML = '';

      if (filtered.length === 0) {
        emptyEl.classList.remove('hidden');
        document.getElementById('emptyStateTitle').textContent =
          state.tasks.length === 0 ? 'جدولك اليومي فارغ حالياً' : 'لا توجد مهام مطابقة للفلتر';
        document.getElementById('emptyStateDesc').textContent =
          state.tasks.length === 0
            ? 'أضف أول مهمة من النموذج بالأعلى لتبدأ تنظيم يومك بوضوح.'
            : 'جرّب تغيير الفلتر أو البحث بكلمة أخرى.';
        return;
      }

      emptyEl.classList.add('hidden');
      const canReorder = !hasActiveFilters();

      filtered.forEach((task, idx) => {
        const realIndex = state.tasks.findIndex((t) => t.id === task.id);
        const cat = CATEGORY_META[task.category] || CATEGORY_META.personal;
        const prio = PRIORITY_META[task.priority] || PRIORITY_META.medium;

        const card = document.createElement('div');
        card.dataset.id = task.id;
        card.draggable = canReorder;
        card.className = `task-card group rounded-2xl bg-white dark:bg-[#131c31] border ${
          task.completed
            ? 'border-slate-200/60 dark:border-slate-800/70 opacity-75'
            : 'border-slate-200/90 dark:border-slate-800 hover:shadow-cardHover'
        } p-4 flex items-start gap-3.5 shadow-soft`;

        // أحداث السحب والإفلات لإعادة الترتيب
        if (canReorder) {
          card.addEventListener('dragstart', (e) => {
            draggedTaskId = task.id;
            card.classList.add('dragging');
            e.dataTransfer.effectAllowed = 'move';
          });
          card.addEventListener('dragend', () => {
            card.classList.remove('dragging');
            document.querySelectorAll('.drag-over').forEach((el) => el.classList.remove('drag-over'));
            draggedTaskId = null;
          });
          card.addEventListener('dragover', (e) => {
            e.preventDefault();
            if (draggedTaskId && draggedTaskId !== task.id) {
              card.classList.add('drag-over');
            }
          });
          card.addEventListener('dragleave', () => {
            card.classList.remove('drag-over');
          });
          card.addEventListener('drop', (e) => {
            e.preventDefault();
            card.classList.remove('drag-over');
            if (!draggedTaskId || draggedTaskId === task.id) return;
            const fromIdx = state.tasks.findIndex((t) => t.id === draggedTaskId);
            const toIdx = state.tasks.findIndex((t) => t.id === task.id);
            if (fromIdx === -1 || toIdx === -1) return;
            const [moved] = state.tasks.splice(fromIdx, 1);
            state.tasks.splice(toIdx, 0, moved);
            saveState();
            renderAll();
          });
        }

        // زر إتمام المهمة
        const checkBtn = document.createElement('button');
        checkBtn.type = 'button';
        checkBtn.setAttribute('aria-label', task.completed ? 'إلغاء إتمام المهمة' : 'تعليم المهمة كمكتملة');
        checkBtn.className = `mt-0.5 w-6 h-6 rounded-full border-2 flex items-center justify-center shrink-0 transition cursor-pointer ${
          task.completed
            ? 'bg-emerald-500 border-emerald-500 text-white check-pop'
            : 'border-slate-300 dark:border-slate-600 hover:border-indigo-500 text-transparent hover:text-indigo-400'
        }`;
        checkBtn.innerHTML = `<i data-lucide="check" class="w-3.5 h-3.5 stroke-[3]"></i>`;
        checkBtn.addEventListener('click', () => toggleTaskComplete(task.id));

        // محتوى المهمة
        const contentDiv = document.createElement('div');
        contentDiv.className = 'flex-1 min-w-0';

        const titleRow = document.createElement('div');
        titleRow.className = 'flex items-start justify-between gap-2';

        const titleEl = document.createElement('p');
        titleEl.className = `text-sm sm:text-base font-semibold leading-snug break-words ${
          task.completed ? 'line-through text-slate-400 dark:text-slate-500' : 'text-slate-800 dark:text-slate-100'
        }`;
        titleEl.textContent = task.title;
        titleRow.appendChild(titleEl);

        // أزرار الإجراءات (ترتيب، تعديل، حذف)
        const actionsDiv = document.createElement('div');
        actionsDiv.className = 'flex items-center gap-0.5 shrink-0';

        if (canReorder) {
          const upBtn = document.createElement('button');
          upBtn.type = 'button';
          upBtn.title = 'رفع الأولوية للأعلى';
          upBtn.disabled = realIndex === 0;
          upBtn.className = 'p-1.5 rounded-lg text-slate-400 hover:text-indigo-600 hover:bg-slate-100 dark:hover:bg-slate-800 disabled:opacity-25 disabled:pointer-events-none transition cursor-pointer';
          upBtn.innerHTML = `<i data-lucide="chevron-up" class="w-4 h-4"></i>`;
          upBtn.addEventListener('click', () => moveTask(realIndex, realIndex - 1));

          const downBtn = document.createElement('button');
          downBtn.type = 'button';
          downBtn.title = 'خفض الأولوية للأسفل';
          downBtn.disabled = realIndex === state.tasks.length - 1;
          downBtn.className = 'p-1.5 rounded-lg text-slate-400 hover:text-indigo-600 hover:bg-slate-100 dark:hover:bg-slate-800 disabled:opacity-25 disabled:pointer-events-none transition cursor-pointer';
          downBtn.innerHTML = `<i data-lucide="chevron-down" class="w-4 h-4"></i>`;
          downBtn.addEventListener('click', () => moveTask(realIndex, realIndex + 1));

          actionsDiv.appendChild(upBtn);
          actionsDiv.appendChild(downBtn);
        }

        const editBtn = document.createElement('button');
        editBtn.type = 'button';
        editBtn.title = 'تعديل المهمة';
        editBtn.className = 'p-1.5 rounded-lg text-slate-400 hover:text-indigo-600 hover:bg-slate-100 dark:hover:bg-slate-800 transition cursor-pointer';
        editBtn.innerHTML = `<i data-lucide="pencil" class="w-4 h-4"></i>`;
        editBtn.addEventListener('click', () => openEditModal(task.id));

        const delBtn = document.createElement('button');
        delBtn.type = 'button';
        delBtn.title = 'حذف المهمة';
        delBtn.className = 'p-1.5 rounded-lg text-slate-400 hover:text-rose-600 hover:bg-rose-50 dark:hover:bg-rose-950/50 transition cursor-pointer';
        delBtn.innerHTML = `<i data-lucide="trash-2" class="w-4 h-4"></i>`;
        delBtn.addEventListener('click', () => deleteTask(task.id));

        actionsDiv.appendChild(editBtn);
        actionsDiv.appendChild(delBtn);
        titleRow.appendChild(actionsDiv);
        contentDiv.appendChild(titleRow);

        // الشارات والبيانات الإضافية
        const metaRow = document.createElement('div');
        metaRow.className = 'flex flex-wrap items-center gap-1.5 mt-2.5 text-xs';

        metaRow.innerHTML += `
          <span class="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full font-medium border ${cat.badge}">
            <i data-lucide="${cat.icon}" class="w-3 h-3"></i>
            <span>${cat.label}</span>
          </span>
          <span class="inline-flex items-center gap-1.5 px-2.5 py-0.5 rounded-full font-medium ${prio.badge}">
            <span class="w-1.5 h-1.5 rounded-full ${prio.dot}"></span>
            <span>أولوية ${prio.label}</span>
          </span>
        `;

        if (task.time) {
          metaRow.innerHTML += `
            <span class="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-slate-100 dark:bg-slate-800 text-slate-600 dark:text-slate-300 font-medium">
              <i data-lucide="clock" class="w-3 h-3 text-slate-400"></i>
              <span>${escapeHTML(task.time)}</span>
            </span>
          `;
        }

        if (task.recurring) {
          metaRow.innerHTML += `
            <span class="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-indigo-50 dark:bg-indigo-950/60 text-indigo-700 dark:text-indigo-300 font-medium">
              <i data-lucide="repeat" class="w-3 h-3"></i>
              <span>متكررة يومياً</span>
            </span>
          `;
        }

        if (task.rolledOver && !task.completed) {
          metaRow.innerHTML += `
            <span class="inline-flex items-center gap-1 px-2.5 py-0.5 rounded-full bg-amber-50 dark:bg-amber-950/60 text-amber-700 dark:text-amber-300 font-medium">
              <i data-lucide="corner-up-left" class="w-3 h-3"></i>
              <span>مرحّلة</span>
            </span>
          `;
        }

        contentDiv.appendChild(metaRow);
        card.appendChild(checkBtn);
        card.appendChild(contentDiv);
        listEl.appendChild(card);
      });

      lucide.createIcons();
    }

    function renderAll() {
      renderProgress();
      renderTasks();
      renderEndOfDaySummary();
    }

    // عمليات المهام
    function addTask(e) {
      e.preventDefault();
      const titleInput = document.getElementById('taskTitleInput');
      const title = titleInput.value.trim();
      if (!title) return;

      const time = document.getElementById('taskTimeInput').value.trim();
      const priority = document.getElementById('taskPriorityInput').value;
      const category = document.getElementById('taskCategoryInput').value;
      const recurring = document.getElementById('taskRecurringInput').checked;

      const newTask = {
        id: crypto.randomUUID ? crypto.randomUUID() : String(Date.now()),
        title,
        time,
        priority,
        category,
        recurring,
        completed: false,
        rolledOver: false,
      };

      // إضافة المهمة عالية الأولوية في الأعلى أو حسب الترتيب
      if (priority === 'high') {
        state.tasks.unshift(newTask);
      } else {
        state.tasks.push(newTask);
      }

      saveState();
      renderAll();

      titleInput.value = '';
      document.getElementById('taskTimeInput').value = '';
      document.getElementById('taskRecurringInput').checked = false;
      titleInput.focus();
      showToast('تمت إضافة المهمة بنجاح', 'success');
    }

    function toggleTaskComplete(id) {
      const task = state.tasks.find((t) => t.id === id);
      if (!task) return;
      task.completed = !task.completed;
      if (task.completed) task.rolledOver = false;
      saveState();
      renderAll();
    }

    function deleteTask(id) {
      state.tasks = state.tasks.filter((t) => t.id !== id);
      saveState();
      renderAll();
      showToast('تم حذف المهمة', 'info');
    }

    function moveTask(fromIndex, toIndex) {
      if (toIndex < 0 || toIndex >= state.tasks.length) return;
      const [moved] = state.tasks.splice(fromIndex, 1);
      state.tasks.splice(toIndex, 0, moved);
      saveState();
      renderAll();
    }

    // نافذة التعديل
    function openEditModal(id) {
      const task = state.tasks.find((t) => t.id === id);
      if (!task) return;

      document.getElementById('editTaskId').value = task.id;
      document.getElementById('editTaskTitle').value = task.title;
      document.getElementById('editTaskTime').value = task.time || '';
      document.getElementById('editTaskPriority').value = task.priority;
      document.getElementById('editTaskCategory').value = task.category;
      document.getElementById('editTaskRecurring').checked = Boolean(task.recurring);

      const modal = document.getElementById('editModal');
      modal.classList.remove('hidden');
      modal.classList.add('flex');
      document.getElementById('editTaskTitle').focus();
    }

    function closeEditModal() {
      const modal = document.getElementById('editModal');
      modal.classList.add('hidden');
      modal.classList.remove('flex');
    }

    function saveEditedTask(e) {
      e.preventDefault();
      const id = document.getElementById('editTaskId').value;
      const task = state.tasks.find((t) => t.id === id);
      if (!task) return;

      const title = document.getElementById('editTaskTitle').value.trim();
      if (!title) return;

      task.title = title;
      task.time = document.getElementById('editTaskTime').value.trim();
      task.priority = document.getElementById('editTaskPriority').value;
      task.category = document.getElementById('editTaskCategory').value;
      task.recurring = document.getElementById('editTaskRecurring').checked;

      saveState();
      renderAll();
      closeEditModal();
      showToast('تم حفظ التعديلات', 'success');
    }

    // ترحيل المهام المتبقية للغد
    function rolloverRemainingTasks() {
      let count = 0;
      state.tasks = state.tasks.map((task) => {
        if (!task.completed) {
          count++;
          return { ...task, rolledOver: true };
        }
        return task;
      });
      if (count > 0) {
        saveState();
        renderAll();
        showToast(`تم تمييز ${count} مهام متبقية للترحيل للغد`, 'success');
      }
    }

    // بدء يوم جديد (إعادة ضبط المهام المتكررة)
    function startNewDay() {
      state.tasks = rolloverForNewDay(state.tasks);
      saveState();
      renderAll();
      showToast('صباح الخير! تم تجديد المهام الروتينية لليوم الجديد', 'success');
    }

    // تصدير واستيراد JSON
    function exportDataAsJSON() {
      const payload = {
        exportedAt: new Date().toISOString(),
        app: 'إنجازي اليومي',
        data: state,
      };
      const blob = new Blob([JSON.stringify(payload, null, 2)], { type: 'application/json' });
      const url = URL.createObjectURL(blob);
      const a = document.createElement('a');
      a.href = url;
      a.download = `daily-tasks-backup-${getTodayISO()}.json`;
      document.body.appendChild(a);
      a.click();
      a.remove();
      URL.revokeObjectURL(url);
      showToast('تم تصدير النسخة الاحتياطية بنجاح', 'success');
    }

    function handleImportJSON(e) {
      const file = e.target.files?.[0];
      if (!file) return;
      const reader = new FileReader();
      reader.onload = () => {
        try {
          const parsed = JSON.parse(reader.result);
          const importedData = parsed.data && Array.isArray(parsed.data.tasks) ? parsed.data : parsed;
          if (!Array.isArray(importedData.tasks)) {
            throw new Error('صيغة الملف غير متوافقة');
          }
          state = {
            theme: importedData.theme === 'dark' ? 'dark' : state.theme,
            lastActiveDate: getTodayISO(),
            tasks: importedData.tasks,
          };
          saveState();
          applyTheme();
          renderAll();
          showToast('تم استيراد البيانات بنجاح', 'success');
        } catch (err) {
          showToast('تعذر قراءة ملف JSON، تأكد من صحة الملف', 'warn');
        } finally {
          e.target.value = '';
        }
      };
      reader.readAsText(file);
    }

    // تهيئة الأحداث
    document.getElementById('currentDateLabel').textContent = formatArabicDate();
    applyTheme();
    renderAll();

    document.getElementById('themeToggleBtn').addEventListener('click', () => {
      state.theme = state.theme === 'dark' ? 'light' : 'dark';
      saveState();
      applyTheme();
    });

    document.getElementById('addTaskForm').addEventListener('submit', addTask);
    document.getElementById('editTaskForm').addEventListener('submit', saveEditedTask);
    document.getElementById('closeEditModalBtn').addEventListener('click', closeEditModal);
    document.getElementById('cancelEditBtn').addEventListener('click', closeEditModal);
    document.getElementById('editModal').addEventListener('click', (e) => {
      if (e.target.id === 'editModal') closeEditModal();
    });

    // فلاتر الحالة
    document.querySelectorAll('.status-filter-btn').forEach((btn) => {
      btn.addEventListener('click', () => {
        filters.status = btn.dataset.status;
        document.querySelectorAll('.status-filter-btn').forEach((b) => {
          const active = b.dataset.status === filters.status;
          b.className = active
            ? 'status-filter-btn px-3.5 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition cursor-pointer bg-white dark:bg-[#131c31] text-indigo-600 dark:text-indigo-400 shadow-sm'
            : 'status-filter-btn px-3.5 py-1.5 rounded-lg text-xs sm:text-sm font-semibold text-slate-600 dark:text-slate-300 hover:text-slate-900 dark:hover:text-white transition cursor-pointer';
        });
        renderTasks();
      });
    });

    document.getElementById('filterCategorySelect').addEventListener('change', (e) => {
      filters.category = e.target.value;
      renderTasks();
    });

    document.getElementById('filterPrioritySelect').addEventListener('change', (e) => {
      filters.priority = e.target.value;
      renderTasks();
    });

    document.getElementById('searchTaskInput').addEventListener('input', (e) => {
      filters.search = e.target.value;
      renderTasks();
    });

    document.getElementById('resetFiltersBtn').addEventListener('click', () => {
      filters = { status: 'all', category: 'all', priority: 'all', search: '' };
      document.getElementById('filterCategorySelect').value = 'all';
      document.getElementById('filterPrioritySelect').value = 'all';
      document.getElementById('searchTaskInput').value = '';
      document.querySelectorAll('.status-filter-btn').forEach((b) => {
        const active = b.dataset.status === 'all';
        b.className = active
          ? 'status-filter-btn px-3.5 py-1.5 rounded-lg text-xs sm:text-sm font-semibold transition cursor-pointer bg-white dark:bg-[#131c31] text-indigo-600 dark:text-indigo-400 shadow-sm'
          : 'status-filter-btn px-3.5 py-1.5 rounded-lg text-xs sm:text-sm font-semibold text-slate-600 dark:text-slate-300 hover:text-slate-900 dark:hover:text-white transition cursor-pointer';
      });
      renderTasks();
    });

    document.getElementById('rolloverTasksBtn').addEventListener('click', rolloverRemainingTasks);
    document.getElementById('simulateNewDayBtn').addEventListener('click', startNewDay);
    document.getElementById('mobileNewDayBtn').addEventListener('click', startNewDay);

    document.getElementById('exportJsonBtn').addEventListener('click', exportDataAsJSON);
    document.getElementById('importJsonBtn').addEventListener('click', () => {
      document.getElementById('importFileInput').click();
    });
    document.getElementById('importFileInput').addEventListener('change', handleImportJSON);
  </script>
</body>
</html>
