#!/usr/bin/env python3
"""SETHIA desktop chat for KDE Plasma; talks only to a loopback llama.cpp server."""
from __future__ import annotations

import json
import os
import sys
import urllib.error
import urllib.request

from PySide6.QtCore import QThread, Signal
from PySide6.QtWidgets import (
    QApplication, QHBoxLayout, QLabel, QLineEdit, QMainWindow, QMessageBox,
    QPushButton, QScrollArea, QSizePolicy, QTextBrowser, QVBoxLayout, QWidget,
)

BASE_URL = os.environ.get("SETHIA_BASE_URL", "http://127.0.0.1:9931/v1").rstrip("/")
MODEL = os.environ.get("SETHIA_MODEL", "qwen3-1.7b")
SYSTEM_PROMPT = (
    "Tu es SETHIA, l'assistant de SETH-OS. Réponds en français par défaut. "
    "Aide à comprendre Linux, apprendre et développer. Tu n'exécutes aucune "
    "commande, ne lis aucun fichier et ne prétends jamais avoir modifié le système. "
    "Explique les risques avant de proposer une commande."
)


class ReplyWorker(QThread):
    completed = Signal(str)
    failed = Signal(str)

    def __init__(self, messages: list[dict[str, str]]) -> None:
        super().__init__()
        self.messages = messages

    def run(self) -> None:
        payload = json.dumps({
            "model": MODEL, "messages": self.messages,
            "temperature": 0.6, "max_tokens": 700, "stream": False,
        }).encode("utf-8")
        request = urllib.request.Request(
            f"{BASE_URL}/chat/completions", data=payload,
            headers={"Content-Type": "application/json"}, method="POST",
        )
        try:
            with urllib.request.urlopen(request, timeout=240) as response:
                data = json.loads(response.read().decode("utf-8"))
            self.completed.emit(data["choices"][0]["message"]["content"].strip())
        except (urllib.error.URLError, TimeoutError, KeyError, IndexError,
                json.JSONDecodeError, UnicodeDecodeError) as exc:
            self.failed.emit(str(exc))


class SETHIAWindow(QMainWindow):
    def __init__(self) -> None:
        super().__init__()
        self.setWindowTitle("SETHIA — Assistant de SETH-OS")
        self.resize(900, 680)
        self.messages: list[dict[str, str]] = [{"role": "system", "content": SYSTEM_PROMPT}]
        self.worker: ReplyWorker | None = None

        root = QWidget()
        layout = QVBoxLayout(root)
        layout.setContentsMargins(24, 20, 24, 20)
        layout.setSpacing(14)

        header = QHBoxLayout()
        brand = QVBoxLayout()
        title = QLabel("SETHIA")
        title.setObjectName("brandTitle")
        subtitle = QLabel("Votre assistant local")
        subtitle.setObjectName("muted")
        brand.addWidget(title)
        brand.addWidget(subtitle)
        header.addLayout(brand)
        header.addStretch(1)
        self.status = QLabel("IA locale · 127.0.0.1:9931")
        self.status.setObjectName("status")
        header.addWidget(self.status)
        layout.addLayout(header)

        self.chat = QTextBrowser()
        self.chat.setOpenExternalLinks(False)
        self.chat.setObjectName("conversation")
        self.chat.setSizePolicy(QSizePolicy.Policy.Expanding, QSizePolicy.Policy.Expanding)
        self.chat.setHtml(
            "<div class='welcome'><h2>Bienvenue dans SETHIA</h2>"
            "<p>Posez une question sur Linux, le développement ou votre système.</p>"
            "<p class='hint'>Les échanges sont envoyés au moteur local sur cet ordinateur.</p></div>"
        )
        layout.addWidget(self.chat)

        composer = QHBoxLayout()
        self.entry = QLineEdit()
        self.entry.setPlaceholderText("Écrivez votre message…")
        self.entry.returnPressed.connect(self.send_message)
        self.send = QPushButton("Envoyer")
        self.send.setObjectName("sendButton")
        self.send.clicked.connect(self.send_message)
        composer.addWidget(self.entry, 1)
        composer.addWidget(self.send)
        layout.addLayout(composer)

        footer = QLabel("SETH-OS · SETHIA ne lance pas de commandes et n'accède pas à vos fichiers.")
        footer.setObjectName("muted")
        layout.addWidget(footer)
        self.setCentralWidget(root)
        self.setStyleSheet("""
            QMainWindow, QWidget { background: #101722; color: #edf3fa; font-family: 'Noto Sans'; }
            QLabel#brandTitle { color: #8fc7ff; font-size: 27px; font-weight: 700; letter-spacing: 2px; }
            QLabel#muted { color: #93a4b8; font-size: 11px; }
            QLabel#status { color: #a9d7ff; background: #1b2b3c; border: 1px solid #29445d; border-radius: 12px; padding: 8px 12px; }
            QTextBrowser#conversation { background: #151f2c; border: 1px solid #2b3a4b; border-radius: 16px; padding: 18px; font-size: 14px; }
            QLineEdit { background: #1a2634; color: #f4f7fb; border: 1px solid #35495f; border-radius: 12px; padding: 13px; font-size: 14px; }
            QPushButton#sendButton { background: #2779bd; color: white; border: 0; border-radius: 12px; padding: 12px 22px; font-weight: 600; }
            QPushButton#sendButton:disabled { background: #34485b; color: #a5b3c2; }
        """)
        self.append_message("SETHIA", "Je suis prête. Le moteur local doit être démarré pour discuter.")

    def append_message(self, speaker: str, body: str) -> None:
        safe = (body.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;")
                .replace("\n", "<br>"))
        color = "#8fc7ff" if speaker == "SETHIA" else "#b7d7a8"
        self.chat.append(f"<p><b style='color:{color}'>{speaker}</b><br>{safe}</p>")

    def send_message(self) -> None:
        prompt = self.entry.text().strip()
        if not prompt or (self.worker and self.worker.isRunning()):
            return
        self.entry.clear()
        self.messages.append({"role": "user", "content": prompt})
        self.append_message("Vous", prompt)
        self.entry.setEnabled(False)
        self.send.setEnabled(False)
        self.status.setText("SETHIA réfléchit…")
        self.worker = ReplyWorker(self.messages.copy())
        self.worker.completed.connect(self.on_reply)
        self.worker.failed.connect(self.on_error)
        self.worker.start()

    def on_reply(self, answer: str) -> None:
        self.messages.append({"role": "assistant", "content": answer})
        self.append_message("SETHIA", answer)
        self.finish_request()

    def on_error(self, error: str) -> None:
        if self.messages and self.messages[-1]["role"] == "user":
            self.messages.pop()
        self.append_message("SETHIA", "Impossible de joindre le moteur local. Lancez SETHIA depuis le menu après installation du moteur. Détail : " + error)
        self.finish_request()

    def finish_request(self) -> None:
        self.entry.setEnabled(True)
        self.send.setEnabled(True)
        self.status.setText("IA locale · 127.0.0.1:9931")
        self.entry.setFocus()


def main() -> int:
    app = QApplication(sys.argv)
    app.setApplicationName("SETHIA")
    window = SETHIAWindow()
    window.show()
    return app.exec()


if __name__ == "__main__":
    raise SystemExit(main())
