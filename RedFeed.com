<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>BloodyFeed • Anime Bloodbath</title>
  <link rel="preconnect" href="https://fonts.googleapis.com">
  <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
  <link href="https://fonts.googleapis.com/css2?family=Creepster&family=Orbitron:wght@500;700&family=Roboto+Mono:wght@400;700&display=swap" rel="stylesheet">
  
  <style>
    * {
      margin: 0;
      padding: 0;
      box-sizing: border-box;
    }

    body {
      background: #0a0005;
      color: #e0e0ff;
      font-family: 'Roboto Mono', monospace;
      min-height: 100vh;
      overflow-x: hidden;
      background-image: 
        radial-gradient(circle at 15% 50%, rgba(180,0,30,0.08) 0%, transparent 25%),
        radial-gradient(circle at 85% 30%, rgba(120,0,180,0.06) 0%, transparent 30%);
      position: relative;
    }

    /* Animated blood/glitch background effect */
    body::before {
      content: "";
      position: fixed;
      inset: 0;
      background: linear-gradient(
        to bottom,
        transparent 0%,
        rgba(40,0,0,0.4) 40%,
        rgba(80,0,0,0.6) 70%,
        #0a0005 100%
      );
      pointer-events: none;
      z-index: -2;
      animation: bloodFlow 18s linear infinite;
    }

    @keyframes bloodFlow {
      0% { transform: translateY(-15%); opacity: 0.7; }
      50% { transform: translateY(0); opacity: 1; }
      100% { transform: translateY(15%); opacity: 0.7; }
    }

    /* Floating particles / blood drops effect */
    .particles {
      position: fixed;
      inset: 0;
      pointer-events: none;
      z-index: -1;
    }

    .particle {
      position: absolute;
      background: rgba(180, 20, 20, 0.7);
      border-radius: 50%;
      box-shadow: 0 0 12px rgba(220, 40, 40, 0.6);
      animation: float linear infinite;
    }

    @keyframes float {
      0%   { transform: translateY(100vh) scale(0.4); opacity: 0.3; }
      100% { transform: translateY(-20vh) scale(1.1); opacity: 0; }
    }

    header {
      text-align: center;
      padding: 60px 20px 40px;
      background: linear-gradient(to bottom, rgba(30,0,0,0.9), transparent);
    }

    h1 {
      font-family: 'Creepster', cursive;
      font-size: 5.8rem;
      color: #c00;
      text-shadow: 
        0 0 10px #900, 
        0 0 30px #600, 
        4px 4px 0 #000,
        -4px -4px 0 #000;
      letter-spacing: 6px;
      animation: glitch 4s infinite;
    }

    @keyframes glitch {
      0%, 100% { text-shadow: 0 0 10px #c00, 0 0 30px #900; }
      2%  { text-shadow: 2px 2px #0f0, -2px -2px #00f; }
      4%  { text-shadow: -3px 1px #f0f, 3px -1px #0ff; }
    }

    .tagline {
      font-family: 'Orbitron', sans-serif;
      font-size: 1.5rem;
      color: #a040ff;
      margin: 12px 0 40px;
      letter-spacing: 3px;
      text-shadow: 0 0 15px #8020c0;
    }

    .post-form {
      max-width: 680px;
      margin: 0 auto 60px;
      padding: 30px;
      background: rgba(15, 5, 20, 0.75);
      border: 1px solid #400;
      border-radius: 12px;
      box-shadow: 0 0 40px rgba(100,0,0,0.5);
      backdrop-filter: blur(6px);
    }

    input, textarea {
      width: 100%;
      padding: 14px;
      margin: 12px 0;
      background: #0f000f;
      border: 1px solid #600;
      color: #e8c0ff;
      font-family: inherit;
      font-size: 1.1rem;
      border-radius: 6px;
      transition: all 0.25s;
    }

    input:focus, textarea:focus {
      outline: none;
      border-color: #c00;
      box-shadow: 0 0 16px #800;
    }

    button {
      background: linear-gradient(135deg, #c00, #800);
      color: white;
      border: none;
      padding: 16px 40px;
      font-size: 1.3rem;
      font-family: 'Orbitron', sans-serif;
      border-radius: 8px;
      cursor: pointer;
      margin: 12px auto 0;
      display: block;
      box-shadow: 0 0 20px rgba(200,0,0,0.7);
      transition: all 0.3s;
    }

    button:hover {
      transform: scale(1.06);
      box-shadow: 0 0 35px #f00;
    }

    .feed {
      max-width: 720px;
      margin: 0 auto 80px;
      padding: 0 20px;
    }

    .post {
      background: rgba(20, 5, 30, 0.8);
      border-left: 5px solid #a00;
      padding: 22px;
      margin: 30px 0;
      border-radius: 8px;
      box-shadow: 0 4px 20px rgba(0,0,0,0.6);
      transition: transform 0.3s;
    }

    .post:hover {
      transform: translateX(10px);
      border-left-color: #f00;
    }

    .post h3 {
      color: #ff4060;
      margin-bottom: 10px;
      font-family: 'Orbitron', sans-serif;
    }

    .post .date {
      color: #666;
      font-size: 0.85rem;
      margin-bottom: 10px;
    }

    .post p {
      line-height: 1.6;
      white-space: pre-wrap;
    }
  </style>
</head>
<body>

  <div class="particles" id="particles"></div>

  <header>
    <h1>BLOODYFEED</h1>
    <div class="tagline">your anime → blood → thoughts feed</div>
  </header>

  <section class="post-form">
    <form id="animePostForm">
      <input type="text" id="title" placeholder="Anime / Episode / Character..." required>
      <textarea id="content" rows="6" placeholder="Dump your cursed thoughts here... spoilers, gore, ships, whatever." required></textarea>
      <button type="submit">BLEED IT OUT →</button>
    </form>
  </section>

  <section class="feed" id="feed">
    <h2 style="text-align:center; color:#c00; margin:40px 0; font-family:'Creepster'; letter-spacing:4px;">Recent Blood Spills</h2>
    <!-- Posts appear here -->
  </section>

  <script>
    // Random floating blood particles
    function createParticle() {
      const p = document.createElement('div');
      p.className = 'particle';
      const size = Math.random() * 14 + 6;
      p.style.width = size + 'px';
      p.style.height = size + 'px';
      p.style.left = Math.random() * 100 + 'vw';
      p.style.animationDuration = Math.random() * 12 + 10 + 's';
      p.style.animationDelay = Math.random() * 5 + 's';
      document.getElementById('particles').appendChild(p);
      
      setTimeout(() => p.remove(), 20000);
    }

    setInterval(createParticle, 400);

    // Fake persistence with localStorage (posts stay until you clear browser data)
    const form = document.getElementById('animePostForm');
    const feed = document.getElementById('feed');

    let posts = JSON.parse(localStorage.getItem('bloodyfeed_posts')) || [];

    function renderPosts() {
      feed.innerHTML = '<h2 style="text-align:center; color:#c00; margin:40px 0; font-family:\'Creepster\'; letter-spacing:4px;">Recent Blood Spills</h2>';
      posts.forEach(post => {
        const div = document.createElement('div');
        div.className = 'post';
        div.innerHTML = `
          <h3>${post.title}</h3>
          <div class="date">${new Date(post.date).toLocaleString()}</div>
          <p>${post.content.replace(/\n/g, '<br>')}</p>
        `;
        feed.appendChild(div);
      });
    }

    renderPosts();

    form.addEventListener('submit', e => {
      e.preventDefault();
      const title = document.getElementById('title').value.trim();
      const content = document.getElementById('content').value.trim();
      
      if (!title || !content) return;

      posts.unshift({ title, content, date: Date.now() });
      localStorage.setItem('bloodyfeed_posts', JSON.stringify(posts));
      
      renderPosts();
      form.reset();
    });
  </script>
</body>
</html>
