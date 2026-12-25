// The demo: the app's own suggestion engine (engine.js) and a two-minute timer.
(() => {
  const TOTAL = 120;
  const $ = (selector) => document.querySelector(selector);
  const views = ['ask', 'step', 'run', 'finish'].map((id) => document.getElementById(id));
  const pageTitle = document.title;

  let task = '';
  let seen = [];
  let endsAt = 0; // While running
  let left = TOTAL * 1000; // While paused
  let ticker = 0;

  const format = (ms) => {
    const seconds = Math.max(0, Math.ceil(ms / 1000));
    return `${Math.floor(seconds / 60)}:${String(seconds % 60).padStart(2, '0')}`;
  };

  function show(id) {
    for (const view of views) view.hidden = view.id !== id;
    const target = id === 'ask' ? $('#task') : document.querySelector(`#${id} h2`);
    target.focus({ preventScroll: true });
    if ($('#stage').getBoundingClientRect().top < 0) window.scrollTo({ top: 0 });
  }

  function setStep(step) {
    seen.push(step);
    for (const element of document.querySelectorAll('[data-step]')) element.textContent = step;
    $('#smaller').disabled = momentum.isSmallest(step);
  }

  async function choose(name) {
    task = name.trim();
    if (!task) return;
    seen = [];
    $('[data-task]').textContent = task;
    setStep(await momentum.first(task));
    show('step');
  }

  async function change(next) {
    setStep(await next);
    $('#step h2').focus({ preventScroll: true });
  }

  function draw() {
    const now = ticker ? endsAt - Date.now() : left;
    $('#clock').textContent = format(now);
    $('#arc').style.strokeDashoffset = 1 - Math.max(0, now) / (TOTAL * 1000);
    document.title = `${format(now)} ${seen.at(-1)}`;
    if (now <= 0) finish();
  }

  function run() {
    endsAt = Date.now() + left;
    ticker = setInterval(draw, 200);
    $('#pause').textContent = 'Pause';
    draw();
  }

  function stop() {
    left = Math.max(0, endsAt - Date.now());
    clearInterval(ticker);
    ticker = 0;
  }

  function finish() {
    if (ticker) stop();
    document.title = 'You started. Momentum';
    show('finish');
  }

  $('#ask').addEventListener('submit', (event) => {
    event.preventDefault();
    choose($('#task').value);
  });
  for (const example of document.querySelectorAll('.examples button')) {
    example.addEventListener('click', () => choose(example.textContent));
  }
  $('#smaller').addEventListener('click', () => change(momentum.smaller(task, seen.at(-1))));
  $('#other').addEventListener('click', () => change(momentum.another(task, seen)));
  $('#start').addEventListener('click', () => {
    left = TOTAL * 1000;
    show('run');
    run();
  });
  $('#pause').addEventListener('click', () => {
    if (!ticker) return run();
    stop();
    draw();
    $('#pause').textContent = 'Resume';
  });
  $('#done').addEventListener('click', finish);
  for (const button of document.querySelectorAll('[data-restart]')) {
    button.addEventListener('click', () => {
      document.title = pageTitle;
      $('#task').value = '';
      show('ask');
    });
  }

  // The last heading says how long this page has been read, next to two minutes.
  let read = 0;
  setInterval(() => {
    if (document.hidden) return;
    read += 1;
    $('#elapsed').textContent = read < TOTAL
      ? `You’ve been here for ${format(read * 1000)}. Starting takes 2:00.`
      : `You’ve been here for ${format(read * 1000)}. That’s long enough to start.`;
  }, 1000);
})();
