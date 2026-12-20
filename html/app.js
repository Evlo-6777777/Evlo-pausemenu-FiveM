const overlay = document.getElementById('overlay');
const srvName = document.getElementById('srv-name');
const srvSub = document.getElementById('srv-sub');
const metaId = document.getElementById('meta-id');
const metaOnline = document.getElementById('meta-online');
const btnDiscord = document.getElementById('btn-discord');

let discordUrl = '';

function post(endpoint) {
  fetch(`https://${GetParentResourceName()}/${endpoint}`, {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify({})
  });
}

window.addEventListener('message', ({ data: msg }) => {
  if (!msg) return;

  if (msg.action === 'open' && msg.data) {
    const d = msg.data;
    srvName.textContent = d.name || 'Server';
    srvSub.textContent = d.subtitle || '';
    metaId.textContent = d.id ?? 0;
    metaOnline.textContent = `${d.players ?? 0}`;
    discordUrl = d.discord || '';
    btnDiscord.style.display = discordUrl ? 'block' : 'none';
    overlay.classList.remove('hidden');
    return;
  }

  if (msg.action === 'stats') {
    metaOnline.textContent = `${msg.online ?? 0} / ${msg.max ?? 32}`;
    return;
  }

  if (msg.action === 'close') {
    overlay.classList.add('hidden');
  }
});

document.querySelectorAll('.nav-btn').forEach((btn) => {
  btn.addEventListener('click', () => {
    const action = btn.dataset.action;
    if (action === 'discord') {
      if (discordUrl && window.invokeNative) {
        window.invokeNative('openUrl', discordUrl);
      }
      return;
    }
    post(action);
  });
});

window.addEventListener('keydown', (e) => {
  if (e.key === 'Escape' && !overlay.classList.contains('hidden')) {
    post('resume');
  }
});
