const { contextBridge, ipcRenderer } = require('electron');
contextBridge.exposeInMainWorld('walkWidget', { resize: (w, h) => ipcRenderer.send('resize', w, h) });
