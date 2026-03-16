import React, { useState, useEffect } from 'react';
import { 
  ArrowRight, ChevronLeft, Flame, Star, Volume2, CheckCircle2, Repeat, User,
  Mic, Car, Stethoscope, Landmark, Hotel, LogOut, Hash, ShoppingBasket, Utensils,
  Trophy, BookOpen, Heart, Zap, Rocket, Sparkles
} from 'lucide-react';

// === TYPES ===
type Screen = 'onboarding' | 'home' | 'mission' | 'vocabulary' | 'result' | 'scenarios_all';
type TargetLang = 'en' | 'de' | 'nl';
type UiLang = 'tr' | 'en';

const UI_TRANSLATIONS: any = {
  tr: {
    hub: "Konuşma Merkezi",
    scenarios: "Hayat Senaryoları",
    recommended: "GÜNLÜK 5 CÜMLE",
    vocabulary: "Kelime İstasyonları",
    startTrain: "KONUŞMAYA BAŞLA",
    intro: "Speak Faster, Not Study Longer.",
    tagline: "Günde 5 dakika, 300 kelimeyle hayatta kal.",
    selectLang: "Hangi dilde konuşmak istiyorsun?",
    uiLang: "UYGULAMA DİLİ",
    footerHub: "Konuş", footerReview: "Tekrar", footerProfile: "Profil",
    vocabHunt: "KELİME AVI", vocabCategories: "LİSTELER",
    tapMic: "Şimdi Söyle...",
    speaking: "Dinliyorum...",
    perfect: "Harika! Tam bir yerel gibi.",
    loading: "Yükleniyor...",
    numbers: "Sayılar ve Para",
    todayTitle: "BUGÜNÜN 5 CÜMLESİ"
  },
  en: {
    hub: "Speaking Hub",
    scenarios: "Life Scenarios",
    recommended: "TODAY'S 5 PHRASES",
    vocabulary: "Vocabulary Hub",
    startTrain: "START SPEAKING",
    intro: "Speak Faster, Not Study Longer.",
    tagline: "5 mins a day, 300 words for survival.",
    selectLang: "Which language do you want to speak?",
    uiLang: "APP LANGUAGE",
    footerHub: "Speak", footerReview: "Review", footerProfile: "Profile",
    vocabHunt: "WORD HUNT", vocabCategories: "CATEGORY",
    tapMic: "Speak Now...",
    speaking: "Listening...",
    perfect: "Perfect! Like a local.",
    loading: "Loading...",
    numbers: "Numbers & Money",
    todayTitle: "TODAY'S 5 PHRASES"
  }
};

const MISSIONS_MASTER: any = {
  "en": {
    "market": { "title": "Market", "icon": <ShoppingBasket size={24}/>, "color": "bg-emerald-500" },
    "taxi": { "title": "Taxi", "icon": <Car size={24}/>, "color": "bg-blue-500" },
    "doctor": { "title": "Health", "icon": <Stethoscope size={24}/>, "color": "bg-rose-500" },
    "restaurant": { "title": "Dining", "icon": <Utensils size={24}/>, "color": "bg-orange-500" },
    "hotel": { "title": "Hotel", "icon": <Hotel size={24}/>, "color": "bg-violet-500" },
    "bureaucracy": { "title": "Official", "icon": <Landmark size={24}/>, "color": "bg-slate-600" },
    "numbers": { "title": "Numbers", "icon": <Hash size={24}/>, "color": "bg-amber-500" }
  }
};

export default function App() {
  const [currentScreen, setCurrentScreen] = useState<Screen>('onboarding');
  const [uiLang, setUiLang] = useState<UiLang>('tr');
  const [targetLang, setTargetLang] = useState<TargetLang>('en');
  const [selectedScenario, setSelectedScenario] = useState<string>('market');
  const [allMissions, setAllMissions] = useState<any>(null);
  const [allWords, setAllWords] = useState<any>(null);

  useEffect(() => {
    const loadData = async () => {
      try {
        const mRes = await fetch('/assets/data/missions_db.json');
        const mData = await mRes.json();
        setAllMissions(mData);

        const wRes = await fetch('/assets/data/ultimate_words_db.json');
        const wData = await wRes.json();
        setAllWords(wData);
      } catch (e) {
        console.error("Data load error:", e);
      }
    };
    loadData();
  }, []);

  const t = UI_TRANSLATIONS[uiLang];

  return (
    <div className="min-h-screen bg-[#E2E8F0] flex items-center justify-center p-4 font-sans antialiased text-gray-900">
      <div className="w-full max-w-[375px] h-[812px] bg-white rounded-[40px] shadow-2xl overflow-hidden relative border-[8px] border-white ring-4 ring-black/5 flex flex-col">
        
        {currentScreen === 'onboarding' && (
          <div className="flex flex-col h-full bg-[#58CC02] text-white">
             <div className="p-6 flex justify-end gap-2">
                {['TR', 'EN'].map(l => (
                  <button key={l} onClick={() => setUiLang(l.toLowerCase() as UiLang)} className={`px-4 py-2 rounded-2xl text-[10px] font-black transition-all ${uiLang === l.toLowerCase() ? 'bg-white text-[#58CC02]' : 'bg-black/10 text-white'}`}>{l}</button>
                ))}
             </div>
             <div className="flex-1 flex flex-col items-center justify-center p-8 text-center -mt-12">
                <div className="w-32 h-32 bg-white rounded-[40px] flex items-center justify-center shadow-xl mb-8 animate-bounce"><Rocket size={64} className="text-[#58CC02]" /></div>
                <h1 className="text-6xl font-black mb-2 tracking-tighter italic">VOLO</h1>
                <p className="text-white/90 text-sm font-black italic tracking-tight">{t.intro}</p>
                <p className="text-white/60 text-[10px] font-black uppercase mt-2 tracking-widest">{t.tagline}</p>
             </div>
             <div className="bg-white text-gray-900 rounded-t-[48px] p-8 pb-10 shadow-2xl">
                <h2 className="text-xs font-black mb-6 tracking-widest text-center text-gray-400 uppercase">{t.selectLang}</h2>
                <div className="grid grid-cols-1 gap-3 mb-8">
                   {[
                     { id: 'en', label: 'ENGLISH', flag: '🇬🇧', color: 'border-blue-200 bg-blue-50' },
                     { id: 'de', label: 'GERMAN', flag: '🇩🇪', color: 'border-amber-200 bg-amber-50' },
                     { id: 'nl', label: 'DUTCH', flag: '🇳🇱', color: 'border-orange-200 bg-orange-50' }
                   ].map(lang => (
                     <button key={lang.id} onClick={() => setTargetLang(lang.id as TargetLang)} className={`flex items-center gap-4 p-4 rounded-2xl border-b-4 transition-all active:translate-y-1 ${targetLang === lang.id ? `${lang.color} border-current text-gray-900` : 'border-gray-100 bg-white text-gray-400'}`}>
                        <span className="text-2xl">{lang.flag}</span>
                        <span className="font-black tracking-widest text-sm">{lang.label}</span>
                     </button>
                   ))}
                </div>
                <button onClick={() => setCurrentScreen('home')} className="w-full py-4 bg-[#58CC02] border-b-[6px] border-[#46A302] text-white rounded-2xl font-black text-lg active:border-b-0 active:translate-y-1 transition-all shadow-lg uppercase tracking-tighter">
                   {t.startTrain}
                </button>
             </div>
          </div>
        )}

        {currentScreen === 'home' && (
          <HomeScreen 
            uiLang={uiLang} 
            onNavigate={(s: Screen, sc?: string) => { if(sc) setSelectedScenario(sc); setCurrentScreen(s); }}
          />
        )}

        {(currentScreen === 'mission' || currentScreen === 'vocabulary' || currentScreen === 'scenarios_all') && (
           <div className="flex-1 overflow-y-auto no-scrollbar relative flex flex-col h-full">
              {currentScreen === 'mission' && (
                 <MissionEngine
                   allMissions={allMissions}
                   targetLang={targetLang}
                   scenarioId={selectedScenario}
                   uiLang={uiLang}
                   onBack={() => setCurrentScreen('home')}
                   onComplete={() => setCurrentScreen('result')}
                 />
              )}
              {currentScreen === 'vocabulary' && (
                 <VocabularyScreen
                   allWords={allWords}
                   targetLang={targetLang}
                   uiLang={uiLang}
                   onBack={() => setCurrentScreen('home')}
                 />
              )}
              {currentScreen === 'scenarios_all' && (
                 <ScenariosCatalog
                   targetLang={targetLang}
                   uiLang={uiLang}
                   onBack={() => setCurrentScreen('home')}
                   onSelect={(sc: string) => { setSelectedScenario(sc); setCurrentScreen('mission'); }}
                 />
              )}
           </div>
        )}

        {currentScreen === 'result' && (
          <div className="flex-1 flex flex-col bg-[#58CC02] items-center justify-center p-8 text-center text-white">
             <div className="mb-10 w-40 h-40 bg-white rounded-full flex items-center justify-center animate-bounce shadow-2xl border-8 border-white/20"><Trophy size={80} className="text-amber-400" /></div>
             <h1 className="text-6xl font-black tracking-tighter mb-4 italic">GENIUS!</h1>
             <p className="mb-12 font-black text-white/80 tracking-tight text-lg uppercase">MISSION COMPLETE</p>
             <button onClick={() => setCurrentScreen('home')} className="w-full py-6 bg-white border-b-8 border-gray-200 text-[#58CC02] rounded-3xl font-black shadow-2xl active:border-b-0 active:translate-y-2 transition-all text-xl uppercase tracking-tighter">CONTINUE</button>
          </div>
        )}

      </div>
    </div>
  );
}

// === COMPONENTS ===

const HomeScreen = ({ uiLang, onNavigate }: { uiLang: string, onNavigate: (s: Screen, sc?: string) => void }) => {
  const t = UI_TRANSLATIONS[uiLang];
  return (
    <div className="flex flex-col h-full bg-white">
       <div className="p-6 pt-12 flex items-center justify-between sticky top-0 bg-white z-30">
          <button onClick={() => window.location.reload()} className="p-2 text-gray-300 hover:text-gray-900 transition-colors"><LogOut size={24} /></button>
          <div className="flex gap-4">
             <div className="flex items-center gap-1.5 px-3 py-1.5 rounded-full border-2 border-orange-100"><Flame size={18} className="text-orange-500" /><span className="font-black text-orange-500">14</span></div>
             <div className="flex items-center gap-1.5 px-3 py-1.5 rounded-full border-2 border-blue-100"><Star size={18} className="text-blue-500" /><span className="font-black text-blue-500">520</span></div>
          </div>
       </div>

       <div className="flex-1 overflow-y-auto no-scrollbar px-4 pb-24">
          <div className="bg-[#58CC02] rounded-[32px] p-5 text-white mb-6 border-b-8 border-[#46A302] relative overflow-hidden group">
             <div className="relative z-10">
                <div className="flex items-center gap-2 mb-2">
                   <Sparkles size={14} className="text-amber-200" />
                   <span className="text-[10px] font-black tracking-widest uppercase text-white/80">{t.todayTitle}</span>
                </div>
                <h2 className="text-xl font-black tracking-tighter italic leading-tight mb-4 uppercase">"I would like to order a coffee."</h2>
                <button onClick={() => onNavigate('mission', 'restaurant')} className="bg-white text-[#58CC02] px-5 py-2.5 rounded-xl font-black text-[10px] uppercase tracking-widest shadow-lg active:translate-y-1 transition-all">
                   START 5-MIN DRILL
                </button>
             </div>
             <Rocket size={100} className="absolute -right-6 -bottom-6 text-white/10 -rotate-12 group-hover:rotate-0 transition-all duration-700" />
          </div>

          <h1 className="text-[10px] font-black text-gray-400 tracking-widest mb-3 uppercase pl-1">{t.hub}</h1>

          <div className="grid grid-cols-2 gap-3 mb-4">
             <div onClick={() => onNavigate('scenarios_all')} className="bg-[#1CB0F6] border-b-8 border-[#1899D6] rounded-[28px] p-5 text-white group cursor-pointer active:border-b-0 active:translate-y-1 transition-all flex flex-col min-h-[145px]">
                <div className="w-10 h-10 bg-white/20 rounded-xl flex items-center justify-center mb-4"><BookOpen size={20} /></div>
                <h3 className="text-[13px] font-black tracking-tight uppercase italic leading-[1.1]">{t.scenarios}</h3>
             </div>
             <div onClick={() => onNavigate('vocabulary')} className="bg-[#FF9600] border-b-8 border-[#E68700] rounded-[28px] p-5 text-white group cursor-pointer active:border-b-0 active:translate-y-1 transition-all flex flex-col min-h-[145px]">
                <div className="w-10 h-10 bg-white/20 rounded-xl flex items-center justify-center mb-4"><Zap size={20} /></div>
                <h3 className="text-[13px] font-black tracking-tight uppercase italic leading-[1.1]">{t.vocabulary}</h3>
             </div>
          </div>

          <div onClick={() => onNavigate('mission', 'numbers')} className="bg-[#FFC800] border-b-8 border-[#CCA000] rounded-[28px] p-5 text-white group cursor-pointer active:border-b-0 active:translate-y-1 transition-all flex items-center gap-4">
             <div className="w-12 h-12 bg-white/20 rounded-xl flex items-center justify-center shrink-0"><Hash size={24} /></div>
             <div>
                <h3 className="text-[16px] font-black tracking-tight uppercase italic leading-none">{t.numbers}</h3>
                <p className="text-white/60 font-black text-[9px] tracking-widest uppercase mt-0.5">PRICES & COUNTING</p>
             </div>
          </div>
       </div>

       {/* Footer */}
       <div className="absolute bottom-0 left-0 right-0 bg-white border-t-2 border-gray-100 px-8 py-4 flex justify-between z-40">
          <div className="flex flex-col items-center gap-1 text-[#58CC02]"><BookOpen size={24} strokeWidth={3}/><span className="text-[10px] font-black uppercase">Learn</span></div>
          <div className="flex flex-col items-center gap-1 text-gray-200"><Repeat size={24}/><span className="text-[10px] font-black uppercase">Loop</span></div>
          <div className="flex flex-col items-center gap-1 text-gray-200"><User size={24}/><span className="text-[10px] font-black uppercase">Me</span></div>
       </div>
    </div>
  );
};

const ScenariosCatalog = ({ uiLang, targetLang, onBack, onSelect }: any) => {
  const t = UI_TRANSLATIONS[uiLang];
  const list = Object.entries(MISSIONS_MASTER['en']); // Use master list icons
  return (
    <div className="flex flex-col h-full bg-white">
      <div className="p-6 pt-12 flex items-center justify-between sticky top-0 bg-white z-10 border-b-2 border-gray-50">
         <button onClick={onBack} className="p-2 text-gray-300 hover:text-[#58CC02] transition-colors"><ChevronLeft size={28}/></button>
         <h1 className="text-xl font-black uppercase italic tracking-tighter">{t.scenarios}</h1>
         <div className="w-10"></div>
      </div>
      <div className="flex-1 overflow-y-auto no-scrollbar p-6 space-y-4">
         {list.map(([id, data]: any) => (
            <div key={id} onClick={() => onSelect(id)} className={`${data.color} border-b-8 border-black/10 rounded-[32px] p-6 text-white flex items-center justify-between cursor-pointer active:border-b-0 active:translate-y-1 transition-all`}>
               <div className="flex items-center gap-6">
                  <div className="w-16 h-16 bg-black/10 rounded-2xl flex items-center justify-center">{data.icon}</div>
                  <div>
                    <h4 className="font-black text-xl tracking-tight uppercase italic">{data.title}</h4>
                    <p className="text-[10px] font-black text-white/60 tracking-widest uppercase italic">10 STEPS • A2 LEVEL</p>
                  </div>
               </div>
               <ArrowRight size={24} className="text-white/40" />
            </div>
         ))}
      </div>
    </div>
  );
};

const VocabularyScreen = ({ allWords, targetLang, uiLang, onBack }: any) => {
  const t = UI_TRANSLATIONS[uiLang];
  const [activeTab, setActiveTab] = useState<'hunt' | 'categories'>('categories');
  const [activeCat, setActiveCat] = useState<string>('Social');

  if (!allWords) return <div className="p-20 text-center font-black animate-pulse text-[#FF9600]">{t.loading}</div>;

  const words = allWords[targetLang]?.core || [];
  const categories = Array.from(new Set(words.map((w: any) => w.ctx)));

  const displayedWords = activeTab === 'hunt'
    ? [...words].sort(() => 0.5 - Math.random()).slice(0, 20)
    : words.filter((w: any) => w.ctx === activeCat);

  return (
    <div className="flex flex-col h-full bg-[#F7F7F7]">
       <div className="p-6 pt-12 flex items-center justify-between sticky top-0 bg-white border-b-2 border-gray-100 z-50">
          <button onClick={onBack} className="p-1 text-gray-300 hover:text-[#FF9600] transition-colors"><ChevronLeft size={28}/></button>
          <h1 className="text-xl font-black uppercase italic tracking-tighter">{t.vocabulary}</h1>
          <div className="w-10"></div>
       </div>

       <div className="p-4 flex gap-4 bg-white shadow-sm sticky top-[4.5rem] z-40">
          <button onClick={() => setActiveTab('categories')} className={`flex-1 py-4 rounded-2xl font-black text-xs transition-all border-b-4 ${activeTab === 'categories' ? 'bg-[#FF9600] border-[#E68700] text-white' : 'bg-gray-100 border-gray-200 text-gray-400'}`}>{t.vocabCategories}</button>
          <button onClick={() => setActiveTab('hunt')} className={`flex-1 py-4 rounded-2xl font-black text-xs transition-all border-b-4 ${activeTab === 'hunt' ? 'bg-[#58CC02] border-[#46A302] text-white' : 'bg-gray-100 border-gray-200 text-gray-400'}`}>{t.vocabHunt}</button>
       </div>

       {activeTab === 'categories' && (
         <div className="px-4 py-3 flex gap-2 overflow-x-auto no-scrollbar bg-white sticky top-[9rem] z-30 border-b border-gray-50">
            {categories.map((c: any) => (
              <button key={c} onClick={() => setActiveCat(c)} className={`px-5 py-2 rounded-full font-black text-[10px] uppercase whitespace-nowrap transition-all border-2 ${activeCat === c ? 'bg-[#FF9600]/10 text-[#FF9600] border-[#FF9600]' : 'bg-gray-50 text-gray-400 border-gray-200'}`}>{c}</button>
            ))}
         </div>
       )}

       <div className="flex-1 overflow-y-auto no-scrollbar p-6 space-y-4">
          {displayedWords.map((w: any, i: number) => (
            <div key={i} className="bg-white p-6 rounded-[32px] border-b-8 border-gray-100 flex flex-col gap-4 animate-in slide-in-from-bottom-2 duration-300">
               <div className="flex items-center justify-between">
                  <h3 className="text-3xl font-black text-gray-900 tracking-tighter uppercase italic">{w.w}</h3>
                  <button className="p-3 bg-blue-50 text-blue-500 rounded-2xl active:scale-90 transition-all shadow-md" onClick={() => {
                    const ut = new SpeechSynthesisUtterance(w.w);
                    ut.lang = targetLang === 'de' ? 'de-DE' : targetLang === 'nl' ? 'nl-NL' : 'en-US';
                    window.speechSynthesis.speak(ut);
                  }}><Volume2 size={24} strokeWidth={3}/></button>
               </div>
               <p className="text-lg font-black text-[#FF9600] uppercase tracking-tight italic">{w.tr}</p>
               <div className="p-4 bg-gray-50 rounded-2xl border-2 border-gray-100">
                  <p className="text-sm font-black text-gray-700 italic">"{w.s}"</p>
                  <p className="text-[10px] text-gray-400 mt-2 font-black uppercase">({w.str})</p>
               </div>
            </div>
          ))}
       </div>
    </div>
  );
};

const MissionEngine = ({ allMissions, targetLang, scenarioId, uiLang, onBack, onComplete }: any) => {
  const [currentStepIdx, setCurrentStepIdx] = useState(0);
  const [feedbackSuccess, setFeedbackSuccess] = useState(false);
  const [selectedOption, setSelectedOption] = useState("");
  const [isListening, setIsListening] = useState(false);
  const [transcript, setTranscript] = useState("");
  const t = UI_TRANSLATIONS[uiLang];

  const m = allMissions?.[targetLang]?.[scenarioId] || allMissions?.['en']?.[scenarioId];
  if (!m) return <div className="p-20 text-center font-black animate-pulse">{t.loading}</div>;
  const steps = m.steps || [];
  const currentStep = steps[currentStepIdx] || {};

  const startListening = () => {
    const SpeechRecognition = (window as any).SpeechRecognition || (window as any).webkitSpeechRecognition;
    if (!SpeechRecognition) return alert("Speech recognition not supported.");
    const rec = new SpeechRecognition();
    rec.lang = targetLang === 'de' ? 'de-DE' : targetLang === 'nl' ? 'nl-NL' : 'en-US';
    rec.onstart = () => { setIsListening(true); setTranscript(""); };
    rec.onresult = (event: any) => {
      const text = event.results[event.results.length - 1][0].transcript.toLowerCase();
      setTranscript(text);
      const target = currentStep.target.toLowerCase().replace(/[^\w\s]/g,"");
      const said = text.replace(/[^\w\s]/g,"");
      const targetWords = target.split(' ');
      const matchCount = targetWords.filter((w: string) => said.includes(w)).length;
      if (matchCount >= Math.ceil(targetWords.length * 0.6)) { setFeedbackSuccess(true); rec.stop(); }
    };
    rec.onerror = () => setIsListening(false);
    rec.onend = () => setIsListening(false);
    rec.start();
  };

  const handleNext = () => {
    if (currentStepIdx < steps.length - 1) {
      setCurrentStepIdx(v => v + 1);
      setFeedbackSuccess(false);
      setSelectedOption("");
      setTranscript("");
    } else onComplete();
  };

  return (
    <div className="flex flex-col h-full bg-[#1CB0F6]">
       <div className="flex items-center gap-4 p-6 pt-12">
          <button onClick={onBack} className="p-2 text-white/60 hover:text-white transition-colors"><ChevronLeft size={28} /></button>
          <div className="flex-1 h-4 bg-black/20 rounded-full overflow-hidden border-2 border-black/5">
             <div className="h-full bg-[#58CC02] transition-all duration-500" style={{ width: `${((currentStepIdx + 1) / steps.length) * 100}%` }} />
          </div>
          <Heart size={24} className="text-rose-400 fill-rose-400" />
       </div>

       <div className="flex-1 flex flex-col p-8 items-center pt-12 bg-white rounded-t-[48px] shadow-2xl overflow-y-auto no-scrollbar">
          <div className="w-full">
             <p className="text-[10px] font-black text-blue-500 uppercase tracking-widest mb-2 italic">STEP {currentStepIdx + 1} OF {steps.length}</p>
             <h4 className="text-xs font-black text-gray-400 uppercase tracking-widest mb-10">{currentStep.instruct || "Action"}</h4>
             
             {currentStep.type === 'listen' ? (
                <div className="w-full">
                  <div className="w-24 h-24 bg-blue-500 border-b-8 border-blue-700 rounded-[32px] flex items-center justify-center text-white mx-auto mb-10 cursor-pointer active:border-b-0 active:translate-y-2 transition-all shadow-xl" onClick={() => {
                     const ut = new SpeechSynthesisUtterance(currentStep.phrase);
                     ut.lang = targetLang === 'de' ? 'de-DE' : targetLang === 'nl' ? 'nl-NL' : 'en-US';
                     window.speechSynthesis.speak(ut);
                  }}><Volume2 size={40} strokeWidth={3}/></div>
                  <h3 className="text-2xl font-black text-gray-900 mb-10 tracking-tight leading-tight italic">"{currentStep.phrase}"</h3>
                  <div className="space-y-3">
                     {currentStep.options.map((o: any) => (
                       <button key={o} onClick={() => { setSelectedOption(o); if(o === currentStep.options[0]) setFeedbackSuccess(true); }} 
                        className={`w-full py-5 px-6 rounded-2xl font-black text-sm transition-all border-b-4 ${selectedOption === o ? (feedbackSuccess ? 'bg-[#D7FFB8] border-[#58CC02] text-[#58CC02]' : 'bg-[#FFDFE0] border-[#FF4B4B] text-[#FF4B4B]') : 'bg-white border-gray-200 text-gray-500'}`}>{o}</button>
                     ))}
                  </div>
                </div>
             ) : (
                <div className="w-full">
                   <div className="bg-gray-50 border-2 border-gray-100 rounded-[40px] p-8 mb-12 shadow-inner relative overflow-hidden">
                      <div className="absolute top-0 left-0 w-2 h-full bg-blue-500" />
                      <h3 className="text-2xl font-black text-gray-900 leading-tight tracking-tight italic">"{currentStep.target}"</h3>
                      <div className="mt-4 p-4 bg-white rounded-2xl shadow-sm border border-gray-100"><p className="text-xs text-gray-400 font-bold italic uppercase tracking-wider">({currentStep.targetTr})</p></div>
                      {transcript && (
                        <div className="mt-8 pt-6 border-t border-gray-100 animate-in fade-in zoom-in duration-500">
                          <p className="text-[10px] font-black text-blue-400 uppercase tracking-widest mb-1">DUYULAN:</p>
                          <p className="text-lg font-black text-blue-600 italic tracking-tight">"{transcript}"</p>
                        </div>
                      )}
                   </div>
                   <button onClick={startListening} className={`w-32 h-32 rounded-full flex items-center justify-center mx-auto shadow-2xl transition-all active:scale-95 ${feedbackSuccess ? 'bg-[#58CC02] border-b-8 border-[#46A302]' : isListening ? 'bg-orange-500 animate-pulse border-b-8 border-orange-700' : 'bg-blue-500 border-b-8 border-blue-700'}`}>
                      {feedbackSuccess ? <CheckCircle2 size={56} className="text-white" /> : <Mic size={56} className="text-white" />}
                   </button>
                   <p className="mt-8 font-black text-gray-300 text-[10px] tracking-widest uppercase italic">{feedbackSuccess ? t.perfect : isListening ? t.speaking : t.tapMic}</p>
                </div>
             )}
          </div>
       </div>

       <div className="p-8 pb-10 bg-white">
          {feedbackSuccess && (
            <button onClick={handleNext} className="w-full py-6 bg-[#58CC02] border-b-8 border-[#46A302] text-white rounded-[24px] font-black shadow-xl animate-in slide-in-from-bottom-5 duration-500 uppercase tracking-tighter text-lg italic active:border-b-0 active:translate-y-2">
              {currentStepIdx < steps.length - 1 ? 'Next Challenge' : 'Finish Mission'}
            </button>
          )}
       </div>
    </div>
  );
};
