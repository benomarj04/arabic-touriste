<!DOCTYPE html>
<html lang="de" dir="ltr">
<head>
   <meta charset="UTF-8">
   <meta name="viewport" content="width=device-width, initial-scale=1.0">
   <title>مرشد السفر الأوروبي - European Travel Guide</title>
   <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@400;600;700&family=Noto+Sans+Arabic:wght@400;600;700&family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
   <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
   <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>
   <style>
       :root {
           --primary: #c17817;
           --primary-dark: #8b5811;
           --secondary: #2c5f7c;
           --accent: #d4a574;
           --bg-light: #faf8f5;
           --bg-white: #ffffff;
           --text-dark: #2d2d2d;
           --text-light: #6b6b6b;
           --shadow: rgba(193, 120, 23, 0.1);
           --gradient: linear-gradient(135deg, #c17817 0%, #d4a574 100%);
       }

       .dark {
           --primary: #d4a574;
           --primary-dark: #c17817;
           --secondary: #5a9bc4;
           --accent: #c17817;
           --bg-light: #1a1a1a;
           --bg-white: #242424;
           --text-dark: #e8e8e8;
           --text-light: #b0b0b0;
           --shadow: rgba(212, 165, 116, 0.15);
       }

       * {
           margin: 0;
           padding: 0;
           box-sizing: border-box;
       }

       body {
           font-family: 'Poppins', 'Noto Sans Arabic', sans-serif;
           background: var(--bg-light);
           color: var(--text-dark);
           line-height: 1.6;
           overflow-x: hidden;
       }

       body[dir="rtl"] {
           font-family: 'Noto Sans Arabic', 'Poppins', sans-serif;
       }

       /* Animated background pattern */
       body::before {
           content: '';
           position: fixed;
           top: 0;
           left: 0;
           width: 100%;
           height: 100%;
           background:
               radial-gradient(circle at 20% 30%, rgba(193, 120, 23, 0.05) 0%, transparent 50%),
               radial-gradient(circle at 80% 70%, rgba(44, 95, 124, 0.05) 0%, transparent 50%);
           pointer-events: none;
           z-index: -1;
       }

       /* Header */
       .header {
           background: var(--gradient);
           color: white;
           padding: 2rem 1.5rem;
           text-align: center;
           box-shadow: 0 4px 20px var(--shadow);
           position: relative;
           overflow: hidden;
       }

       .header::before {
           content: '';
           position: absolute;
           top: -50%;
           left: -50%;
           width: 200%;
           height: 200%;
           background: repeating-linear-gradient(
               45deg,
               transparent,
               transparent 10px,
               rgba(255, 255, 255, 0.03) 10px,
               rgba(255, 255, 255, 0.03) 20px
           );
           animation: slide 20s linear infinite;
       }

       @keyframes slide {
           0% { transform: translate(0, 0); }
           100% { transform: translate(50px, 50px); }
       }

       .header-content {
           position: relative;
           z-index: 1;
       }

       .logo {
           font-family: 'Playfair Display', serif;
           font-size: 2.5rem;
           font-weight: 700;
           margin-bottom: 0.5rem;
           animation: fadeInDown 0.8s ease;
       }

       .subtitle {
           font-size: 1.1rem;
           opacity: 0.95;
           font-weight: 300;
           animation: fadeInUp 0.8s ease;
       }

       @keyframes fadeInDown {
           from {
               opacity: 0;
               transform: translateY(-20px);
           }
           to {
               opacity: 1;
               transform: translateY(0);
           }
       }

       @keyframes fadeInUp {
           from {
               opacity: 0;
               transform: translateY(20px);
           }
           to {
               opacity: 1;
               transform: translateY(0);
           }
       }

       /* Language Selector */
       .lang-selector {
           display: flex;
           gap: 0.5rem;
           justify-content: center;
           margin-top: 1.5rem;
           flex-wrap: wrap;
       }

       .lang-btn {
           background: rgba(255, 255, 255, 0.2);
           border: 2px solid rgba(255, 255, 255, 0.3);
           color: white;
           padding: 0.5rem 1.5rem;
           border-radius: 25px;
           cursor: pointer;
           transition: all 0.3s ease;
           font-weight: 500;
           font-size: 0.95rem;
       }

       .lang-btn:hover {
           background: rgba(255, 255, 255, 0.3);
           transform: translateY(-2px);
       }

       .lang-btn.active {
           background: white;
           color: var(--primary);
           border-color: white;
       }

       /* Container */
       .container {
           max-width: 900px;
           margin: 0 auto;
           padding: 2rem 1.5rem;
       }

       /* Selection Cards */
       .selection-section {
           background: var(--bg-white);
           border-radius: 20px;
           padding: 2rem;
           margin-bottom: 2rem;
           box-shadow: 0 4px 20px var(--shadow);
           animation: fadeIn 0.6s ease;
           animation-delay: 0.2s;
           animation-fill-mode: backwards;
       }

       @keyframes fadeIn {
           from {
               opacity: 0;
               transform: translateY(20px);
           }
           to {
               opacity: 1;
               transform: translateY(0);
           }
       }

       .section-title {
           font-family: 'Playfair Display', serif;
           font-size: 1.8rem;
           color: var(--primary);
           margin-bottom: 1.5rem;
           display: flex;
           align-items: center;
           gap: 0.5rem;
       }

       .section-title i {
           font-size: 1.5rem;
       }

       /* Destination Grid */
       .destination-grid {
           display: grid;
           grid-template-columns: repeat(auto-fill, minmax(140px, 1fr));
           gap: 1rem;
           margin-bottom: 1.5rem;
       }

       .destination-card {
           background: var(--bg-light);
           border: 2px solid transparent;
           border-radius: 15px;
           padding: 1.5rem 1rem;
           text-align: center;
           cursor: pointer;
           transition: all 0.3s ease;
           position: relative;
           overflow: hidden;
       }

       .destination-card::before {
           content: '';
           position: absolute;
           top: 0;
           left: 0;
           right: 0;
           bottom: 0;
           background: var(--gradient);
           opacity: 0;
           transition: opacity 0.3s ease;
           z-index: 0;
       }

       .destination-card:hover {
           transform: translateY(-5px);
           box-shadow: 0 8px 20px var(--shadow);
       }

       .destination-card.selected {
           border-color: var(--primary);
       }

       .destination-card.selected::before {
           opacity: 1;
       }

       .destination-card.selected * {
           color: white !important;
       }

       .destination-card i {
           font-size: 2rem;
           color: var(--primary);
           margin-bottom: 0.5rem;
           position: relative;
           z-index: 1;
           transition: color 0.3s ease;
       }

       .destination-card span {
           display: block;
           font-weight: 500;
           position: relative;
           z-index: 1;
           transition: color 0.3s ease;
       }

       /* Category Buttons */
       .category-grid {
           display: grid;
           grid-template-columns: repeat(auto-fill, minmax(160px, 1fr));
           gap: 1rem;
       }

       .category-btn {
           background: var(--bg-light);
           border: 2px solid transparent;
           color: var(--text-dark);
           padding: 1rem;
           border-radius: 15px;
           cursor: pointer;
           transition: all 0.3s ease;
           font-weight: 500;
           display: flex;
           flex-direction: column;
           align-items: center;
           gap: 0.5rem;
           text-align: center;
       }

       .category-btn i {
           font-size: 1.8rem;
           color: var(--primary);
       }

       .category-btn:hover {
           transform: translateY(-3px);
           box-shadow: 0 6px 15px var(--shadow);
       }

       .category-btn.selected {
           background: var(--gradient);
           color: white;
           border-color: var(--primary);
       }

       .category-btn.selected i {
           color: white;
       }

       /* Ask Button */
       .ask-btn {
           width: 100%;
           background: var(--gradient);
           color: white;
           border: none;
           padding: 1.2rem;
           border-radius: 15px;
           font-size: 1.1rem;
           font-weight: 600;
           cursor: pointer;
           margin-top: 2rem;
           transition: all 0.3s ease;
           box-shadow: 0 4px 15px var(--shadow);
       }

       .ask-btn:hover:not(:disabled) {
           transform: translateY(-3px);
           box-shadow: 0 8px 25px var(--shadow);
       }

       .ask-btn:disabled {
           opacity: 0.5;
           cursor: not-allowed;
       }

       /* Results Section */
       .results-section {
           background: var(--bg-white);
           border-radius: 20px;
           padding: 2rem;
           margin-top: 2rem;
           box-shadow: 0 4px 20px var(--shadow);
           animation: fadeIn 0.6s ease;
       }

       .loading {
           text-align: center;
           padding: 3rem;
       }

       .spinner {
           width: 50px;
           height: 50px;
           margin: 0 auto 1rem;
           border: 4px solid var(--bg-light);
           border-top: 4px solid var(--primary);
           border-radius: 50%;
           animation: spin 1s linear infinite;
       }

       @keyframes spin {
           0% { transform: rotate(0deg); }
           100% { transform: rotate(360deg); }
       }

       .response-content {
           line-height: 1.8;
           color: var(--text-dark);
       }

       .response-content h1,
       .response-content h2,
       .response-content h3 {
           font-family: 'Playfair Display', serif;
           color: var(--primary);
           margin-top: 1.5rem;
           margin-bottom: 1rem;
       }

       .response-content ul,
       .response-content ol {
           margin-left: 2rem;
           margin-bottom: 1rem;
       }

       [dir="rtl"] .response-content ul,
       [dir="rtl"] .response-content ol {
           margin-left: 0;
           margin-right: 2rem;
       }

       .response-content li {
           margin-bottom: 0.5rem;
       }

       .response-content strong {
           color: var(--primary);
       }

       .error {
           background: #fee;
           color: #c33;
           padding: 1rem;
           border-radius: 10px;
           border-left: 4px solid #c33;
       }

       [dir="rtl"] .error {
           border-left: none;
           border-right: 4px solid #c33;
       }

       /* Responsive */
       @media (max-width: 768px) {
           .logo {
               font-size: 2rem;
           }

           .subtitle {
               font-size: 1rem;
           }

           .container {
               padding: 1rem;
           }

           .selection-section {
               padding: 1.5rem;
           }

           .section-title {
               font-size: 1.5rem;
           }

           .destination-grid {
               grid-template-columns: repeat(auto-fill, minmax(100px, 1fr));
               gap: 0.75rem;
           }

           .category-grid {
               grid-template-columns: repeat(auto-fill, minmax(130px, 1fr));
           }
       }

       /* Custom scrollbar */
       ::-webkit-scrollbar {
           width: 10px;
       }

       ::-webkit-scrollbar-track {
           background: var(--bg-light);
       }

       ::-webkit-scrollbar-thumb {
           background: var(--primary);
           border-radius: 5px;
       }

       ::-webkit-scrollbar-thumb:hover {
           background: var(--primary-dark);
       }
   </style>
</head>
<body>
   <div class="header">
       <div class="header-content">
           <h1 class="logo" id="mainTitle">مرشد السفر الأوروبي</h1>
           <p class="subtitle" id="subtitle">دليلك الشامل للسفر في أوروبا</p>
           <div class="lang-selector">
               <button class="lang-btn active" onclick="setLanguage('ar')" data-lang="ar">العربية</button>
               <button class="lang-btn" onclick="setLanguage('de')" data-lang="de">Deutsch</button>
               <button class="lang-btn" onclick="setLanguage('en')" data-lang="en">English</button>
           </div>
       </div>
   </div>

   <div class="container">
       <div class="selection-section">
           <h2 class="section-title">
               <i class="fas fa-map-marked-alt"></i>
               <span id="destinationTitle">اختر وجهتك</span>
           </h2>
           <div class="destination-grid" id="destinationGrid">
               <div class="destination-card" onclick="selectDestination(this, 'Paris')">
                   <i class="fas fa-monument"></i>
                   <span>Paris</span>
               </div>
               <div class="destination-card" onclick="selectDestination(this, 'London')">
                   <i class="fas fa-landmark"></i>
                   <span>London</span>
               </div>
               <div class="destination-card" onclick="selectDestination(this, 'Berlin')">
                   <i class="fas fa-archway"></i>
                   <span>Berlin</span>
               </div>
               <div class="destination-card" onclick="selectDestination(this, 'Rome')">
                   <i class="fas fa-place-of-worship"></i>
                   <span>Roma</span>
               </div>
               <div class="destination-card" onclick="selectDestination(this, 'Barcelona')">
                   <i class="fas fa-church"></i>
                   <span>Barcelona</span>
               </div>
               <div class="destination-card" onclick="selectDestination(this, 'Vienna')">
                   <i class="fas fa-theater-masks"></i>
                   <span>Vienna</span>
               </div>
               <div class="destination-card" onclick="selectDestination(this, 'Amsterdam')">
                   <i class="fas fa-water"></i>
                   <span>Amsterdam</span>
               </div>
               <div class="destination-card" onclick="selectDestination(this, 'Prague')">
                   <i class="fas fa-crown"></i>
                   <span>Prague</span>
               </div>
           </div>
       </div>

       <div class="selection-section" style="animation-delay: 0.3s;">
           <h2 class="section-title">
               <i class="fas fa-list-check"></i>
               <span id="categoryTitle">اختر الفئة</span>
           </h2>
           <div class="category-grid" id="categoryGrid">
               <button class="category-btn" onclick="selectCategory(this, 'hotels')" data-ar="أفضل الفنادق" data-de="Beste Hotels" data-en="Best Hotels">
                   <i class="fas fa-hotel"></i>
                   <span>أفضل الفنادق</span>
               </button>
               <button class="category-btn" onclick="selectCategory(this, 'restaurants')" data-ar="مطاعم عربية" data-de="Arabische Restaurants" data-en="Arabic Restaurants">
                   <i class="fas fa-utensils"></i>
                   <span>مطاعم عربية</span>
               </button>
               <button class="category-btn" onclick="selectCategory(this, 'transport')" data-ar="التنقل والمواصلات" data-de="Transport & Taxi" data-en="Transport & Taxi">
                   <i class="fas fa-taxi"></i>
                   <span>التنقل والمواصلات</span>
               </button>
               <button class="category-btn" onclick="selectCategory(this, 'services')" data-ar="خدمات بالعربية" data-de="Arabischsprachige Dienste" data-en="Arabic Services">
                   <i class="fas fa-language"></i>
                   <span>خدمات بالعربية</span>
               </button>
               <button class="category-btn" onclick="selectCategory(this, 'itinerary')" data-ar="مسارات سياحية" data-de="Reiserouten" data-en="Travel Routes">
                   <i class="fas fa-route"></i>
                   <span>مسارات سياحية</span>
               </button>
               <button class="category-btn" onclick="selectCategory(this, 'attractions')" data-ar="معالم سياحية" data-de="Sehenswürdigkeiten" data-en="Attractions">
                   <i class="fas fa-camera"></i>
                   <span>معالم سياحية</span>
               </button>
           </div>

           <button class="ask-btn" id="askBtn" onclick="getRecommendations()" disabled>
               <i class="fas fa-search"></i> <span id="askBtnText">احصل على التوصيات</span>
           </button>
       </div>

       <div id="resultsSection" style="display: none;"></div>
   </div>

   <script>
       // Dark mode detection
       if (window.matchMedia && window.matchMedia('(prefers-color-scheme: dark)').matches) {
           document.documentElement.classList.add('dark');
       }
       window.matchMedia('(prefers-color-scheme: dark)').addEventListener('change', event => {
           if (event.matches) {
               document.documentElement.classList.add('dark');
           } else {
               document.documentElement.classList.remove('dark');
           }
       });

       // Translations
       const translations = {
           ar: {
               mainTitle: 'مرشد السفر الأوروبي',
               subtitle: 'دليلك الشامل للسفر في أوروبا',
               destinationTitle: 'اختر وجهتك',
               categoryTitle: 'اختر الفئة',
               askBtnText: 'احصل على التوصيات',
               loading: 'جاري البحث عن أفضل التوصيات...',
               dir: 'rtl'
           },
           de: {
               mainTitle: 'Europäischer Reiseführer',
               subtitle: 'Ihr umfassender Reiseführer für Europa',
               destinationTitle: 'Wählen Sie Ihr Ziel',
               categoryTitle: 'Wählen Sie eine Kategorie',
               askBtnText: 'Empfehlungen erhalten',
               loading: 'Suche nach den besten Empfehlungen...',
               dir: 'ltr'
           },
           en: {
               mainTitle: 'European Travel Guide',
               subtitle: 'Your comprehensive guide to traveling in Europe',
               destinationTitle: 'Choose Your Destination',
               categoryTitle: 'Choose a Category',
               askBtnText: 'Get Recommendations',
               loading: 'Searching for the best recommendations...',
               dir: 'ltr'
           }
       };

       let currentLang = 'ar';
       let selectedDestination = null;
       let selectedCategory = null;

       function setLanguage(lang) {
           currentLang = lang;

           // Update active button
           document.querySelectorAll('.lang-btn').forEach(btn => {
               btn.classList.toggle('active', btn.dataset.lang === lang);
           });

           // Update text direction
           document.documentElement.setAttribute('dir', translations[lang].dir);
           document.documentElement.setAttribute('lang', lang);

           // Update UI texts
           document.getElementById('mainTitle').textContent = translations[lang].mainTitle;
           document.getElementById('subtitle').textContent = translations[lang].subtitle;
           document.getElementById('destinationTitle').textContent = translations[lang].destinationTitle;
           document.getElementById('categoryTitle').textContent = translations[lang].categoryTitle;
           document.getElementById('askBtnText').textContent = translations[lang].askBtnText;

           // Update category buttons
           document.querySelectorAll('.category-btn').forEach(btn => {
               const text = btn.querySelector('span');
               if (text && btn.dataset[lang]) {
                   text.textContent = btn.dataset[lang];
               }
           });
       }

       function selectDestination(element, destination) {
           document.querySelectorAll('.destination-card').forEach(card => {
               card.classList.remove('selected');
           });
           element.classList.add('selected');
           selectedDestination = destination;
           updateAskButton();
       }

       function selectCategory(element, category) {
           document.querySelectorAll('.category-btn').forEach(btn => {
               btn.classList.remove('selected');
           });
           element.classList.add('selected');
           selectedCategory = category;
           updateAskButton();
       }

       function updateAskButton() {
           const btn = document.getElementById('askBtn');
           btn.disabled = !(selectedDestination && selectedCategory);
       }

       // Register handler for responses
       window.Poe.registerHandler('travel-handler', (result, context) => {
           const msg = result.responses[0];
           const resultsSection = document.getElementById('resultsSection');

           if (msg.status === 'error') {
               resultsSection.innerHTML = `
                   <div class="results-section">
                       <div class="error">
                           <strong>Error:</strong> ${msg.statusText || 'An error occurred'}
                       </div>
                   </div>
               `;
           } else if (msg.status === 'incomplete') {
               // Show loading or partial content
               const loadingHtml = `
                   <div class="results-section">
                       <div class="loading">
                           <div class="spinner"></div>
                           <p>${translations[currentLang].loading}</p>
                       </div>
                       ${msg.content ? `<div class="response-content">${marked.parse(msg.content)}</div>` : ''}
                   </div>
               `;
               resultsSection.innerHTML = loadingHtml;
           } else if (msg.status === 'complete') {
               resultsSection.innerHTML = `
                   <div class="results-section">
                       <div class="response-content">${marked.parse(msg.content)}</div>
                   </div>
               `;
           }

           resultsSection.style.display = 'block';
           resultsSection.scrollIntoView({ behavior: 'smooth', block: 'nearest' });
       });

       async function getRecommendations() {
           if (!selectedDestination || !selectedCategory) return;

           const categoryMap = {
               ar: {
                   hotels: 'أفضل الفنادق',
                   restaurants: 'مطاعم عربية',
                   transport: 'التنقل والمواصلات',
                   services: 'خدمات بالعربية',
                   itinerary: 'مسارات سياحية',
                   attractions: 'معالم سياحية'
               },
               de: {
                   hotels: 'beste Hotels',
                   restaurants: 'arabische Restaurants',
                   transport: 'Transport und Taxi-Unternehmen',
                   services: 'arabischsprachige Dienstleister',
                   itinerary: 'Reiserouten',
                   attractions: 'Sehenswürdigkeiten'
               },
               en: {
                   hotels: 'best hotels',
                   restaurants: 'Arabic restaurants',
                   transport: 'transport and taxi services',
                   services: 'Arabic-speaking service providers',
                   itinerary: 'travel itineraries',
                   attractions: 'tourist attractions'
               }
           };

           const categoryText = categoryMap[currentLang][selectedCategory];

           let prompt = '';
           if (currentLang === 'ar') {
               prompt = `أنا سائح عربي سأزور ${selectedDestination}. أريد توصيات مفصلة عن ${categoryText}. `;

               if (selectedCategory === 'services' || selectedCategory === 'transport') {
                   prompt += 'يرجى التركيز على الخدمات التي يتحدث موظفوها اللغة العربية أو لديهم خبرة في خدمة السياح العرب. ';
               }

               prompt += 'يرجى تقديم معلومات عملية مثل الأسماء، العناوين، الأسعار التقريبية، وأي نصائح مفيدة. قدم الإجابة باللغة العربية بشكل منظم ومفصل.';
           } else if (currentLang === 'de') {
               prompt = `Ich bin ein arabischer Tourist und werde ${selectedDestination} besuchen. Ich möchte detaillierte Empfehlungen zu ${categoryText}. `;

               if (selectedCategory === 'services' || selectedCategory === 'transport') {
                   prompt += 'Bitte konzentrieren Sie sich auf Dienstleistungen mit arabischsprachigem Personal oder Erfahrung mit arabischen Touristen. ';
               }

               prompt += 'Bitte geben Sie praktische Informationen wie Namen, Adressen, ungefähre Preise und hilfreiche Tipps. Antworten Sie auf Deutsch in einem organisierten und detaillierten Format.';
           } else {
               prompt = `I am an Arabic tourist visiting ${selectedDestination}. I need detailed recommendations for ${categoryText}. `;

               if (selectedCategory === 'services' || selectedCategory === 'transport') {
                   prompt += 'Please focus on services with Arabic-speaking staff or experience serving Arabic tourists. ';
               }

               prompt += 'Please provide practical information such as names, addresses, approximate prices, and helpful tips. Respond in English in an organized and detailed format.';
           }

           // Show initial loading
           const resultsSection = document.getElementById('resultsSection');
           resultsSection.innerHTML = `
               <div class="results-section">
                   <div class="loading">
                       <div class="spinner"></div>
                       <p>${translations[currentLang].loading}</p>
                   </div>
               </div>
           `;
           resultsSection.style.display = 'block';
           resultsSection.scrollIntoView({ behavior: 'smooth' });

           try {
               await window.Poe.sendUserMessage(`@GPT-5.1 ${prompt}`, {
                   handler: 'travel-handler',
                   stream: true,
                   openChat: false
               });
           } catch (err) {
               resultsSection.innerHTML = `
                   <div class="results-section">
                       <div class="error">
                           <strong>Error:</strong> ${err.message || 'Failed to get recommendations'}
                       </div>
                   </div>
               `;
           }
       }
   </script>
</body>
</html>
