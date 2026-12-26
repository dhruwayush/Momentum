// What the app needs from the browser. Called from browser_web.dart.
(() => {
  const app = (window.momentum = { onBack: null, installPlace: null });
  const standalone = navigator.standalone || matchMedia('(display-mode: standalone)').matches;

  // An iPad says it is a Mac, but no Mac has a touch screen.
  const agent = navigator.userAgent;
  const isIos = /iPhone|iPad|iPod/.test(agent) || (/Macintosh/.test(agent) && navigator.maxTouchPoints > 1);
  if (isIos && !standalone) {
    const insideApp = /Instagram|FBAN|FBAV|Barcelona|Line\/|Snapchat|TikTok|musical_ly|LinkedInApp/.test(agent);
    app.installPlace = insideApp ? 'insideAnotherApp' : 'browser';
  }

  // Loading screen
  let opened = false;
  addEventListener('flutter-first-frame', () => {
    opened = true;
    document.getElementById('loading')?.remove();
  });
  const failed = () => {
    if (!opened) document.getElementById('loading')?.classList.add('failed');
  };
  addEventListener('error', failed, true);
  addEventListener('unhandledrejection', failed);

  // Sound. Browsers only allow it after a tap, so each tap gets it ready.
  let audio = null;
  function prepareSound() {
    const Audio = window.AudioContext || window.webkitAudioContext;
    if (!Audio) return;
    audio ??= new Audio();
    if (audio.state !== 'running') audio.resume().catch(() => {});
  }
  addEventListener('keydown', prepareSound, true);
  function chime() {
    if (!audio || audio.state !== 'running') return;
    [659.25, 880].forEach((frequency, i) => {
      const at = audio.currentTime + 0.05 + i * 0.22;
      const tone = audio.createOscillator();
      const volume = audio.createGain();
      tone.frequency.value = frequency;
      volume.gain.setValueAtTime(0, at);
      volume.gain.linearRampToValueAtTime(0.35, at + 0.02);
      volume.gain.exponentialRampToValueAtTime(0.001, at + 0.9);
      tone.connect(volume).connect(audio.destination);
      tone.start(at);
      tone.stop(at + 1);
    });
  }

  // Keeps the screen on. The browser lets go when the page is hidden.
  let running = false;
  let lock = null;
  async function keepScreenOn() {
    if (!running || lock || document.hidden || !navigator.wakeLock) return;
    try {
      const next = await navigator.wakeLock.request('screen');
      if (!running) return next.release();
      lock = next;
      lock.addEventListener('release', () => { if (lock === next) lock = null; });
    } catch {
      // Low battery, for example. The timer still works.
    }
  }
  document.addEventListener('visibilitychange', () => {
    keepScreenOn();
    if (audio && !document.hidden) audio.resume().catch(() => {});
  });

  app.timerStarted = () => {
    running = true;
    keepScreenOn();
  };
  app.timerStopped = () => {
    running = false;
    lock?.release();
    lock = null;
  };
  app.timerFinished = () => {
    chime();
    navigator.vibrate?.([250, 150, 250]);
  };

  // Back button: one spare history entry, so that going back asks the app first.
  let spare = false;
  function addSpare() {
    if (spare || !app.onBack) return;
    history.pushState({ momentum: true }, '');
    spare = true;
  }
  spare = history.state?.momentum === true;
  addEventListener('popstate', async () => {
    if (!spare) return;
    spare = false;
    if (await app.onBack?.()) addSpare();
    else history.back();
  });

  let asked = false;
  addEventListener('pointerup', () => {
    prepareSound();
    addSpare();
    if (standalone && !asked) {
      asked = true;
      navigator.storage?.persist?.().catch(() => {});
    }
  }, true);

  // Works offline from the second visit (see sw.js).
  if ('serviceWorker' in navigator) {
    addEventListener('flutter-first-frame', () => {
      navigator.serviceWorker.register('sw.js').catch(() => {});
    });
  }
})();
