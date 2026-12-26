/* 洋葱学园 OnionAcademy · 网页预览版
 * 纯 HTML/CSS/JS，无需构建。路由使用 location.hash：
 *   #/home  #/courses  #/practice  #/profile  #/course/:id  #/video/:courseId/:chapterIndex
 */
(function () {
  'use strict';

  const D = window.ONION_DATA;
  const view = document.getElementById('view');
  const tabbar = document.getElementById('tabbar');
  const toastEl = document.getElementById('toast');

  const TAB_ROUTES = ['home', 'courses', 'practice', 'profile'];
  const subjectById = new Map(D.subjects.map((s) => [s.id, s]));
  const courseById = new Map(D.courses.map((c) => [c.id, c]));

  const state = {
    route: { name: 'home' },
    searchQuery: '',
    courseFilter: '全部',
    detailTab: 0,
    detailCourseId: null,
    quiz: { index: 0, selected: -1, showResult: false, score: 0, finished: false },
    video: {
      playing: false,
      current: 0,
      total: 0,
      favorite: false,
      showControls: true,
      courseId: 1,
      chapterIndex: 0,
      timer: null
    }
  };

  let toastTimer = null;

  /* ------------------------------ 工具函数 ------------------------------ */

  const HTML_ESCAPES = { '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' };

  function esc(value) {
    return String(value == null ? '' : value).replace(/[&<>"']/g, (ch) => HTML_ESCAPES[ch]);
  }

  function parseDuration(text) {
    const parts = String(text || '0:00').split(':').map(Number);
    if (parts.every(Number.isFinite) && parts.length === 2) return parts[0] * 60 + parts[1];
    if (parts.every(Number.isFinite) && parts.length === 3) return parts[0] * 3600 + parts[1] * 60 + parts[2];
    return 0;
  }

  function formatTime(seconds) {
    const total = Math.max(0, Math.round(seconds || 0));
    const mins = Math.floor(total / 60);
    const secs = total % 60;
    return `${String(mins).padStart(2, '0')}:${String(secs).padStart(2, '0')}`;
  }

  function subjectOf(course) {
    return subjectById.get(course.subjectId) || { icon: '📘', color: '#004E89' };
  }

  function showToast(message) {
    if (!toastEl) return;
    toastEl.textContent = message;
    toastEl.classList.add('is-show');
    clearTimeout(toastTimer);
    toastTimer = setTimeout(() => toastEl.classList.remove('is-show'), 2200);
  }

  /* ------------------------------ 数据视图 ------------------------------ */

  function getHomeCourses() {
    const query = state.searchQuery.trim().toLowerCase();
    if (!query) return D.courses;
    return D.courses.filter((course) => {
      const haystack = `${course.title} ${course.subject} ${course.description}`.toLowerCase();
      return haystack.includes(query);
    });
  }

  function emptyHtml(title, description) {
    return `
      <div class="empty">
        <div class="empty-icon" aria-hidden="true">🧅</div>
        <div class="empty-title">${esc(title)}</div>
        <div class="empty-desc">${esc(description)}</div>
      </div>`;
  }

  function courseCardHtml(course) {
    const subject = subjectOf(course);
    const progress = course.progress > 0
      ? `
        <div class="course-progress" aria-label="学习进度 ${course.progress}%">
          <div class="course-progress-num">${course.progress}%</div>
          <div class="bar"><span style="width:${course.progress}%"></span></div>
        </div>`
      : '';

    return `
      <a class="course-card" href="#/course/${course.id}">
        <span class="course-thumb" style="--sc:${esc(subject.color)}" aria-hidden="true">${esc(subject.icon)}</span>
        <span class="course-body">
          <span class="course-title">${esc(course.title)}</span>
          <span class="course-desc">${esc(course.description)}</span>
          <span class="course-meta">
            <span>${course.videoCount}节视频课</span>
            <span class="dot">·</span>
            <span>${esc(course.duration)}</span>
          </span>
        </span>
        ${progress}
      </a>`;
  }

  function continueCardHtml(course) {
    return `
      <a class="continue-card" href="#/course/${course.id}">
        <span class="continue-thumb" aria-hidden="true">▶</span>
        <span class="continue-body">
          <span class="course-title">${esc(course.title)}</span>
          <span class="continue-row">
            <span class="continue-last">上次学到: 1.3 节</span>
            <span class="continue-link">继续学习</span>
          </span>
          <span class="bar bar-lg"><span style="width:${course.progress}%"></span></span>
        </span>
      </a>`;
  }

  /* ------------------------------ 首页 ------------------------------ */

  function homeHtml() {
    const subjects = D.subjects.map((subject) => `
      <a class="subject" href="#/courses" data-action="subject" data-subject="${esc(subject.name)}">
        <span class="subject-icon" style="--sc:${esc(subject.color)}" aria-hidden="true">${esc(subject.icon)}</span>
        <span class="subject-name">${esc(subject.name)}</span>
      </a>`).join('');

    const firstCourse = D.courses[0];
    const continueSection = firstCourse && firstCourse.progress > 0
      ? `
        <section class="section">
          <div class="section-head"><h2>继续学习</h2></div>
          ${continueCardHtml(firstCourse)}
        </section>`
      : '';

    const courses = getHomeCourses();
    const list = courses.length
      ? courses.map(courseCardHtml).join('')
      : emptyHtml('没有找到相关课程', '换个关键词试试，或者清空搜索查看全部课程。');

    return `
      <div class="page">
        <header class="app-header">
          <img class="brand-logo" src="assets/logo.svg" alt="">
          <h1>洋葱学园</h1>
          <span class="preview-badge">Web 预览</span>
        </header>
        <div class="page-scroll" id="pageScroll">
          <div class="search-wrap">
            <div class="search-bar">
              <span class="search-icon" aria-hidden="true">🔍</span>
              <input id="searchInput" type="search" placeholder="搜索你想学的课程..."
                value="${esc(state.searchQuery)}" autocomplete="off" aria-label="搜索课程">
              <button class="search-clear" id="searchClear" type="button"
                data-action="clear-search" aria-label="清空搜索" ${state.searchQuery ? '' : 'hidden'}>✕</button>
            </div>
          </div>
          <section class="section">
            <div class="section-head"><h2>热门学科</h2></div>
            <div class="subject-grid">${subjects}</div>
          </section>
          ${continueSection}
          <section class="section">
            <div class="section-head"><h2>推荐课程</h2></div>
            <div class="course-list" id="homeCourses">${list}</div>
          </section>
        </div>
      </div>`;
  }

  function updateHomeCourses() {
    const list = document.getElementById('homeCourses');
    if (!list) return;
    const courses = getHomeCourses();
    list.innerHTML = courses.length
      ? courses.map(courseCardHtml).join('')
      : emptyHtml('没有找到相关课程', '换个关键词试试，或者清空搜索查看全部课程。');
    const clear = document.getElementById('searchClear');
    if (clear) clear.hidden = state.searchQuery.length === 0;
  }

  /* ------------------------------ 课程列表 ------------------------------ */

  function coursesHtml() {
    const filters = ['全部', ...D.subjects.map((subject) => subject.name)];
    const chips = filters.map((name) => `
      <button class="chip ${state.courseFilter === name ? 'is-active' : ''}" type="button"
        data-action="filter" data-filter="${esc(name)}"
        aria-pressed="${state.courseFilter === name}">${esc(name)}</button>`).join('');

    const courses = state.courseFilter === '全部'
      ? D.courses
      : D.courses.filter((course) => course.subject === state.courseFilter);
    const list = courses.length
      ? courses.map(courseCardHtml).join('')
      : emptyHtml('这个学科暂时没有课程', '先看看其他学科吧，后续可以在 data.js 里补充课程。');

    return `
      <div class="page">
        <header class="list-header"><h1>课程</h1></header>
        <div class="chips-wrap"><div class="chips">${chips}</div></div>
        <div class="page-scroll" id="pageScroll">
          <div class="course-list">${list}</div>
        </div>
      </div>`;
  }

  /* ------------------------------ 章节练习 ------------------------------ */

  function practiceHtml() {
    const quiz = state.quiz;
    const total = D.questions.length;

    if (quiz.finished) {
      const rate = total > 0 ? Math.round((quiz.score / total) * 100) : 0;
      return `
        <div class="page quiz-page">
          <div class="page-scroll" id="pageScroll">
            <div class="result-wrap">
              <div class="result-card">
                <div class="result-emoji" aria-hidden="true">🎉</div>
                <div class="result-score">${quiz.score}<span> / ${total}</span></div>
                <div class="result-msg">${quiz.score >= total * 0.8 ? '太棒了！' : '继续加油！'}</div>
                <div class="result-rate">正确率 ${rate}%</div>
              </div>
              <button class="btn-primary result-btn" type="button" data-action="restart-quiz">重新练习</button>
            </div>
          </div>
        </div>`;
    }

    const question = D.questions[quiz.index];
    const bubbles = D.questions.map((_, index) => `
      <span class="quiz-bubble ${index <= quiz.index ? 'is-done' : ''}">${index + 1}</span>`).join('');

    const options = question.options.map((option, index) => {
      let className = 'option';
      if (quiz.showResult) {
        if (index === question.correctIndex) className += ' is-correct';
        else if (index === quiz.selected) className += ' is-wrong';
      } else if (index === quiz.selected) {
        className += ' is-selected';
      }
      return `
        <button class="${className}" type="button" data-action="select-option"
          data-index="${index}" ${quiz.showResult ? 'disabled' : ''}>
          <span class="option-letter">${String.fromCharCode(65 + index)}</span>
          <span class="option-text">${esc(option)}</span>
        </button>`;
    }).join('');

    const isRight = quiz.selected === question.correctIndex;
    const feedback = quiz.showResult
      ? `
        <div class="feedback" id="quizFeedback">
          <div class="feedback-title ${isRight ? 'ok' : 'bad'}">${isRight ? '回答正确！' : '回答错误'}</div>
          <div class="feedback-explanation">${esc(question.explanation)}</div>
        </div>`
      : '';

    const action = quiz.showResult
      ? `<button class="btn-primary" type="button" data-action="next-question">
           ${quiz.index < total - 1 ? '下一题' : '查看结果'}
         </button>`
      : `<button class="btn-primary" type="button" data-action="submit-quiz"
           ${quiz.selected < 0 ? 'disabled' : ''}>提交答案</button>`;

    return `
      <div class="page quiz-page">
        <header class="quiz-header">
          <div class="quiz-title-row">
            <h1>章节练习</h1>
            <span class="quiz-counter">第 ${quiz.index + 1}/${total} 题</span>
          </div>
          <div class="quiz-bubbles">${bubbles}</div>
        </header>
        <div class="page-scroll" id="pageScroll">
          <div class="quiz-card">
            <p class="question">${esc(question.content)}</p>
            ${options}
            ${feedback}
            ${action}
          </div>
        </div>
      </div>`;
  }

  /* ------------------------------ 我的 ------------------------------ */

  function statItem(icon, value, label) {
    return `
      <div class="stat">
        <div class="stat-icon" aria-hidden="true">${icon}</div>
        <div class="stat-value">${esc(value)}</div>
        <div class="stat-label">${esc(label)}</div>
      </div>`;
  }

  function profileHtml() {
    const stats = D.userStats;
    const progressCourses = D.courses.filter((course) => course.progress > 0);
    const progressCards = progressCourses.map((course) => `
      <div class="progress-card">
        <div class="progress-head">
          <span>${esc(course.title)}</span>
          <span class="progress-num">${course.progress}%</span>
        </div>
        <div class="bar bar-lg"><span style="width:${course.progress}%"></span></div>
      </div>`).join('');

    const settings = [
      ['📖', '我的收藏'],
      ['📊', '学习报告'],
      ['🔔', '消息通知'],
      ['⚙️', '设置'],
      ['❓', '帮助与反馈']
    ].map(([icon, label]) => `
      <button class="setting-item" type="button" data-action="toast"
        data-message="演示版暂未接入「${label}」">
        <span class="setting-icon" aria-hidden="true">${icon}</span>
        <span class="setting-label">${label}</span>
        <span class="setting-arrow" aria-hidden="true">›</span>
      </button>`).join('');

    return `
      <div class="page profile-page">
        <div class="page-scroll" id="pageScroll">
          <header class="profile-header">
            <div class="profile-avatar"><img src="assets/logo.svg" alt=""></div>
            <div class="profile-name">${esc(stats.name)}</div>
            <div class="profile-streak">
              <span aria-hidden="true">🏆</span>
              <span>已连续学习 ${stats.streakDays} 天</span>
            </div>
          </header>
          <div class="stats-card">
            ${statItem('📚', stats.completedCourses, '已完成课程')}
            ${statItem('✏️', stats.completedLessons, '完成课时')}
            ${statItem('⏱️', stats.totalStudyTime, '学习时长')}
          </div>
          <section class="profile-section">
            <div class="section-head"><h2>学习进度</h2></div>
            <div class="progress-list">${progressCards}</div>
          </section>
          <section class="profile-section">
            <div class="settings-card">${settings}</div>
          </section>
          <footer class="profile-footer">
            <p>Web 预览版 · 由 HarmonyOS 原型转换</p>
            <p><a href="https://github.com/zongsi-student07/onion-academy" target="_blank" rel="noreferrer">查看源码 / 参与改版</a></p>
          </footer>
        </div>
      </div>`;
  }

  /* ------------------------------ 课程详情 ------------------------------ */

  function courseDetailHtml(route) {
    const course = courseById.get(route.id) || D.courses[0];
    const chapters = D.chapters[course.id] || [];
    const isChapters = state.detailTab === 0;

    const chapterRows = chapters.map((chapter, index) => `
      <a class="chapter-row" href="#/video/${course.id}/${index}">
        <span class="chapter-check ${chapter.completed ? 'is-done' : ''}">${chapter.completed ? '✓' : index + 1}</span>
        <span class="chapter-body">
          <span class="chapter-title">${esc(chapter.title)}</span>
          <span class="chapter-duration">${esc(chapter.duration)}</span>
        </span>
        <span class="chapter-cta">开始学习</span>
      </a>`).join('');

    const tab = (label, index) => `
      <button class="segment ${state.detailTab === index ? 'is-active' : ''}" type="button"
        data-action="detail-tab" data-tab-index="${index}">${label}</button>`;

    const content = isChapters
      ? (chapters.length
          ? `<div class="chapter-list">${chapterRows}</div>`
          : emptyHtml('章节整理中', '这门课程还没有章节内容，可以在 data.js 里补充。'))
      : `
        <div class="info-card">
          <h3>课程简介</h3>
          <p>${esc(course.description)}</p>
          <div class="info-divider"></div>
          <h3>适合人群</h3>
          <p>${esc(course.audience || '初高中学生、备考学生')}</p>
        </div>`;

    return `
      <div class="page detail-page">
        <header class="course-hero">
          <div class="hero-row">
            <a class="icon-btn" href="#/courses" aria-label="返回课程列表">‹</a>
            <button class="icon-btn" type="button" data-action="copy-link" aria-label="复制页面链接">⋯</button>
          </div>
          <h1>${esc(course.title)}</h1>
          <p class="hero-desc">${esc(course.description)}</p>
          <div class="hero-meta">
            <span>${course.videoCount}节课</span>
            <span class="hero-sep">|</span>
            <span>${esc(course.duration)}</span>
          </div>
        </header>
        <div class="detail-tabs">${tab('章节', 0)}${tab('详情', 1)}</div>
        <div class="page-scroll" id="pageScroll">${content}</div>
      </div>`;
  }

  /* ------------------------------ 视频播放 ------------------------------ */

  function resolveVideo(route) {
    const course = courseById.get(Number(route.courseId)) || D.courses[0];
    const chapters = D.chapters[course.id] || [];
    const rawIndex = Number(route.chapterIndex);
    const index = Math.min(
      Math.max(Number.isFinite(rawIndex) ? Math.trunc(rawIndex) : 0, 0),
      Math.max(chapters.length - 1, 0)
    );
    const chapter = chapters[index] || { title: '章节', duration: '00:00', completed: false };
    return { course, chapters, index, chapter };
  }

  function videoHtml(route) {
    const { course, chapters, index, chapter } = resolveVideo(route);
    const totalSeconds = parseDuration(chapter.duration);

    // 进入播放页时重置播放器状态
    state.video.courseId = course.id;
    state.video.chapterIndex = index;
    state.video.total = totalSeconds;
    state.video.current = 0;
    state.video.playing = false;
    state.video.favorite = false;
    state.video.showControls = true;

    const prev = index > 0
      ? `<a class="chapter-nav" href="#/video/${course.id}/${index - 1}">上一节</a>`
      : '<span class="chapter-nav is-disabled" aria-disabled="true">上一节</span>';
    const next = index < chapters.length - 1
      ? `<a class="chapter-nav is-primary" href="#/video/${course.id}/${index + 1}">下一节</a>`
      : '<span class="chapter-nav is-primary is-disabled" aria-disabled="true">下一节</span>';

    return `
      <div class="page video-page">
        <div class="video-stage" id="videoStage" data-action="video-toggle-controls">
          <a class="video-back" href="#/course/${course.id}" aria-label="返回课程详情">‹</a>
          <span class="video-demo-badge">演示播放器</span>
          <span class="video-watermark" aria-hidden="true">${esc(subjectOf(course).icon)}</span>
          <button class="big-play" id="bigPlay" type="button" data-action="video-play" aria-label="播放">▶</button>
          <div class="video-controls">
            <input class="seek" id="videoSeek" type="range" min="0" max="100" step="0.1"
              value="0" data-action="video-seek" aria-label="播放进度">
            <div class="video-time">
              <span id="videoCurrent">00:00</span>
              <span id="videoTotal">${formatTime(totalSeconds)}</span>
            </div>
          </div>
        </div>
        <div class="video-info">
          <div class="video-head">
            <div class="video-head-text">
              <div class="video-title">${esc(chapter.title)}</div>
              <div class="video-sub">${esc(course.subject)} · 基础篇</div>
            </div>
            <button class="heart" id="videoFavorite" type="button" data-action="video-favorite"
              aria-label="收藏本章节" aria-pressed="false">🤍</button>
          </div>
          <div class="video-actions">
            <button class="video-action" type="button" data-action="video-back10">
              <span class="va-icon" aria-hidden="true">⏪</span><span class="va-label">后退10秒</span>
            </button>
            <button class="video-action" id="playAction" type="button" data-action="video-play">
              <span class="va-icon" aria-hidden="true">▶</span><span class="va-label">播放</span>
            </button>
            <button class="video-action" type="button" data-action="video-forward10">
              <span class="va-icon" aria-hidden="true">⏩</span><span class="va-label">快进10秒</span>
            </button>
            <button class="video-action" type="button" data-action="toast" data-message="笔记功能暂未接入">
              <span class="va-icon" aria-hidden="true">📝</span><span class="va-label">笔记</span>
            </button>
          </div>
          <div class="video-nav-row">${prev}${next}</div>
        </div>
      </div>`;
  }

  function updateVideoUI() {
    const stage = document.getElementById('videoStage');
    if (!stage) return;

    const v = state.video;
    stage.classList.toggle('controls-hidden', !v.showControls);

    const percent = v.total > 0 ? Math.min(100, Math.max(0, (v.current / v.total) * 100)) : 0;
    const seek = document.getElementById('videoSeek');
    if (seek) {
      seek.value = String(percent);
      seek.style.setProperty('--seek', `${percent.toFixed(1)}%`);
    }

    const currentEl = document.getElementById('videoCurrent');
    if (currentEl) currentEl.textContent = formatTime(v.current);
    const totalEl = document.getElementById('videoTotal');
    if (totalEl) totalEl.textContent = formatTime(v.total);

    const bigPlay = document.getElementById('bigPlay');
    if (bigPlay) {
      bigPlay.textContent = v.playing ? '⏸' : '▶';
      bigPlay.setAttribute('aria-label', v.playing ? '暂停' : '播放');
    }

    const playAction = document.getElementById('playAction');
    if (playAction) {
      const icon = playAction.querySelector('.va-icon');
      const label = playAction.querySelector('.va-label');
      if (icon) icon.textContent = v.playing ? '⏸' : '▶';
      if (label) label.textContent = v.playing ? '暂停' : '播放';
    }

    const favorite = document.getElementById('videoFavorite');
    if (favorite) {
      favorite.textContent = v.favorite ? '❤️' : '🤍';
      favorite.setAttribute('aria-pressed', String(v.favorite));
      favorite.setAttribute('aria-label', v.favorite ? '取消收藏本章节' : '收藏本章节');
    }
  }

  function stopVideoTimer() {
    if (state.video.timer) {
      clearInterval(state.video.timer);
      state.video.timer = null;
    }
  }

  function startVideoTimer() {
    stopVideoTimer();
    state.video.timer = setInterval(() => {
      const v = state.video;
      v.current = Math.min(v.total, v.current + 1);
      if (v.current >= v.total) {
        v.playing = false;
        stopVideoTimer();
      }
      updateVideoUI();
    }, 1000);
  }

  function toggleVideoPlay() {
    const v = state.video;
    if (v.total <= 0) {
      showToast('当前章节缺少时长信息');
      return;
    }
    if (v.playing) {
      v.playing = false;
      stopVideoTimer();
    } else {
      if (v.current >= v.total) v.current = 0;
      v.playing = true;
      startVideoTimer();
    }
    updateVideoUI();
  }

  function seekVideo(seconds) {
    const v = state.video;
    v.current = Math.max(0, Math.min(v.total, seconds));
    if (v.current >= v.total && v.total > 0 && v.playing) {
      v.playing = false;
      stopVideoTimer();
    }
    updateVideoUI();
  }

  /* ------------------------------ 路由渲染 ------------------------------ */

  function parseRoute() {
    const raw = location.hash.replace(/^#\/?/, '').split('?')[0];
    const parts = raw.split('/').filter(Boolean);
    const name = parts[0] || 'home';
    if (TAB_ROUTES.includes(name)) return { name };
    if (name === 'course') return { name: 'course', id: Number(parts[1]) || 1 };
    if (name === 'video') {
      return {
        name: 'video',
        courseId: Number(parts[1]) || 1,
        chapterIndex: Number(parts[2]) || 0
      };
    }
    return { name: 'home' };
  }

  function titleFor(route) {
    const brand = '洋葱学园';
    if (route.name === 'course') {
      const course = courseById.get(route.id);
      return course ? `${course.title} · ${brand}` : brand;
    }
    if (route.name === 'video') {
      const { course, chapter } = resolveVideo(route);
      return `${chapter.title} · ${course.title} · ${brand}`;
    }
    const titles = {
      home: `${brand} · Web 预览`,
      courses: `课程 · ${brand}`,
      practice: `章节练习 · ${brand}`,
      profile: `我的 · ${brand}`
    };
    return titles[route.name] || brand;
  }

  function render(options = {}) {
    const keepScroll = Boolean(options.keepScroll);
    const previousScroll = keepScroll ? (document.getElementById('pageScroll')?.scrollTop || 0) : 0;

    stopVideoTimer();
    const route = parseRoute();
    if (route.name !== 'video') state.video.playing = false;
    state.route = route;
    document.title = titleFor(route);

    const showTabs = TAB_ROUTES.includes(route.name);
    tabbar.classList.toggle('is-hidden', !showTabs);
    tabbar.querySelectorAll('a[data-tab]').forEach((link) => {
      const active = link.dataset.tab === route.name;
      link.classList.toggle('is-active', active);
      if (active) link.setAttribute('aria-current', 'page');
      else link.removeAttribute('aria-current');
    });

    let html = '';
    if (route.name === 'home') {
      html = homeHtml();
    } else if (route.name === 'courses') {
      html = coursesHtml();
    } else if (route.name === 'practice') {
      html = practiceHtml();
    } else if (route.name === 'profile') {
      html = profileHtml();
    } else if (route.name === 'course') {
      if (state.detailCourseId !== route.id) {
        state.detailCourseId = route.id;
        state.detailTab = 0;
      }
      html = courseDetailHtml(route);
    } else if (route.name === 'video') {
      html = videoHtml(route);
    }
    view.innerHTML = html;

    if (route.name === 'video') updateVideoUI();

    const scroller = document.getElementById('pageScroll');
    if (scroller && keepScroll) scroller.scrollTop = previousScroll;
  }

  /* ------------------------------ 事件处理 ------------------------------ */

  view.addEventListener('click', (event) => {
    const target = event.target instanceof Element ? event.target : null;
    if (!target) return;
    const el = target.closest('[data-action]');
    if (!el) return;
    const action = el.dataset.action;

    switch (action) {
      case 'subject':
        state.courseFilter = el.dataset.subject || '全部';
        return;
      case 'filter':
        event.preventDefault();
        state.courseFilter = el.dataset.filter || '全部';
        render();
        return;
      case 'clear-search': {
        event.preventDefault();
        state.searchQuery = '';
        const input = document.getElementById('searchInput');
        if (input) {
          input.value = '';
          input.focus();
        }
        updateHomeCourses();
        return;
      }
      case 'select-option':
        state.quiz.selected = Number(el.dataset.index);
        render({ keepScroll: true });
        return;
      case 'submit-quiz': {
        event.preventDefault();
        if (state.quiz.selected < 0 || state.quiz.showResult) return;
        const question = D.questions[state.quiz.index];
        state.quiz.showResult = true;
        if (state.quiz.selected === question.correctIndex) state.quiz.score += 1;
        render({ keepScroll: true });
        const feedback = document.getElementById('quizFeedback');
        if (feedback) feedback.scrollIntoView({ block: 'center', behavior: 'smooth' });
        return;
      }
      case 'next-question':
        event.preventDefault();
        if (state.quiz.index < D.questions.length - 1) {
          state.quiz.index += 1;
          state.quiz.selected = -1;
          state.quiz.showResult = false;
        } else {
          state.quiz.finished = true;
        }
        render();
        return;
      case 'restart-quiz':
        event.preventDefault();
        state.quiz = { index: 0, selected: -1, showResult: false, score: 0, finished: false };
        render();
        return;
      case 'detail-tab':
        state.detailTab = Number(el.dataset.tabIndex) || 0;
        render();
        return;
      case 'copy-link': {
        event.preventDefault();
        const url = location.href;
        if (navigator.clipboard && navigator.clipboard.writeText) {
          navigator.clipboard.writeText(url)
            .then(() => showToast('页面链接已复制'))
            .catch(() => showToast('复制失败，请手动复制地址栏链接'));
        } else {
          showToast('复制失败，请手动复制地址栏链接');
        }
        return;
      }
      case 'toast':
        event.preventDefault();
        showToast(el.dataset.message || '演示版暂未接入该功能');
        return;
      case 'video-play':
        event.preventDefault();
        toggleVideoPlay();
        return;
      case 'video-toggle-controls':
        if (target.closest('a, button, input')) return;
        state.video.showControls = !state.video.showControls;
        updateVideoUI();
        return;
      case 'video-favorite':
        event.preventDefault();
        state.video.favorite = !state.video.favorite;
        updateVideoUI();
        return;
      case 'video-back10':
        event.preventDefault();
        seekVideo(state.video.current - 10);
        return;
      case 'video-forward10':
        event.preventDefault();
        seekVideo(state.video.current + 10);
        return;
      case 'video-seek':
        return;
      default:
        return;
    }
  });

  view.addEventListener('input', (event) => {
    const target = event.target;
    if (!(target instanceof HTMLInputElement)) return;

    if (target.id === 'searchInput') {
      state.searchQuery = target.value;
      updateHomeCourses();
      return;
    }

    if (target.id === 'videoSeek') {
      const percent = Number(target.value);
      state.video.current = state.video.total * percent / 100;
      if (state.video.total > 0 && percent >= 100 && state.video.playing) {
        state.video.playing = false;
        stopVideoTimer();
      }
      updateVideoUI();
    }
  });

  /* ------------------------------ 启动 ------------------------------ */

  function start() {
    const valid = /^#\/(home|courses|practice|profile|course|video)(\/|$)/.test(location.hash);
    if (!valid) history.replaceState(null, '', '#/home');
    render();
    window.addEventListener('hashchange', () => render());
  }

  start();
})();
