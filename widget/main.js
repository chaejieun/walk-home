const { app, BrowserWindow, Tray, Menu, nativeImage, screen, ipcMain } = require('electron');
const fs = require('fs');
const path = require('path');

const ICON = nativeImage.createFromDataURL('data:image/png;base64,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');
const FILE = () => path.join(app.getPath('userData'), 'widget.json');
let win, tray, conf = { width: 340, height: 440, top: true };

const load = () => { try { conf = { ...conf, ...JSON.parse(fs.readFileSync(FILE(), 'utf8')) }; } catch {} };
const save = () => { try { fs.writeFileSync(FILE(), JSON.stringify(conf)); } catch {} };

// 모니터를 뺐을 때 위젯이 화면 밖에 남지 않게 한다
function visible(b) {
  return screen.getAllDisplays().some(({ workArea: a }) =>
    b.x < a.x + a.width - 40 && b.x + b.width > a.x + 40 && b.y >= a.y - 10 && b.y < a.y + a.height - 40);
}

function createWindow() {
  const a = screen.getPrimaryDisplay().workArea;
  if (conf.x === undefined || !visible(conf)) {
    conf.x = a.x + a.width - conf.width - 24;
    conf.y = a.y + a.height - conf.height - 24;
  }
  win = new BrowserWindow({
    x: conf.x, y: conf.y, width: conf.width, height: conf.height, minWidth: 160, minHeight: 170,
    frame: false, transparent: true, hasShadow: false, skipTaskbar: true, maximizable: false, fullscreenable: false,
    alwaysOnTop: conf.top, icon: ICON,
    webPreferences: { preload: path.join(__dirname, 'preload.js'), contextIsolation: true, nodeIntegration: false, sandbox: true },
  });
  win.loadFile(path.join(__dirname, 'app', 'index.html'));
  win.webContents.setWindowOpenHandler(() => ({ action: 'deny' }));
  win.webContents.on('will-navigate', (e) => e.preventDefault());
  win.webContents.on('did-finish-load', () => win.webContents.insertCSS('#install,#hgps{display:none!important}'));
  const remember = () => { Object.assign(conf, win.getBounds()); save(); };
  win.on('moved', remember);
  win.on('resized', remember);
  win.on('close', (e) => { if (!app.quitting) { e.preventDefault(); win.hide(); } });
}

// 화면이 크기를 바꿔 달라고 할 때 오른쪽 아래를 고정한 채 바꾼다
ipcMain.on('resize', (e, w, h) => {
  if (!win || e.sender !== win.webContents || !Number.isFinite(w) || !Number.isFinite(h)) return;
  const b = win.getBounds(), width = Math.round(Math.min(600, Math.max(160, w))), height = Math.round(Math.min(800, Math.max(170, h)));
  win.setBounds({ x: b.x + b.width - width, y: b.y + b.height - height, width, height });
  Object.assign(conf, win.getBounds()); save();
});

function menu() {
  tray.setContextMenu(Menu.buildFromTemplate([
    { label: '보이기 / 숨기기', click: toggle },
    { label: '항상 위에', type: 'checkbox', checked: conf.top, click: (i) => { conf.top = i.checked; win.setAlwaysOnTop(conf.top); save(); } },
    { label: '윈도우 켤 때 자동 실행', type: 'checkbox', enabled: app.isPackaged, checked: app.getLoginItemSettings().openAtLogin, click: (i) => app.setLoginItemSettings({ openAtLogin: i.checked }) },
    { type: 'separator' },
    { label: '종료', click: () => { app.quitting = true; app.quit(); } },
  ]));
}
const toggle = () => (win.isVisible() ? win.hide() : win.show());

if (!app.requestSingleInstanceLock()) app.quit();
else {
  app.on('second-instance', () => win && win.show());
  app.whenReady().then(() => {
    load(); createWindow();
    tray = new Tray(ICON.resize({ width: 16, height: 16 }));
    tray.setToolTip('걸어서 퇴근');
    tray.on('click', toggle);
    menu();
  });
  app.on('before-quit', () => { app.quitting = true; });
  app.on('window-all-closed', () => app.quit());
}
