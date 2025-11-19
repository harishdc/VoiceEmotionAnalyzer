VocalSenseEngine – Voice-to-Text & Emotion Analyzer (iOS + FastAPI)

VocalSenseEngine is an AI-powered speech analysis system that converts voice into text and detects emotion in real time.
It includes a SwiftUI iOS app, a FastAPI backend using Whisper for transcription, and a live confidence graph viewer built with Python + Matplotlib.

🚀 Features

🎤 Real-time voice recording (iOS)
🔊 Whisper-based transcription
🧠 Emotion detection using Transformer model
📈 Live graph viewer showing confidence levels
🔌 FastAPI backend for fast inference
🎨 Color-coded emotion confidence
📱 Native SwiftUI UI

🏗️ Architecture
 ┌───────────────────────────────────────────────────────────────┐
 │                           iOS App (SwiftUI)                   │
 │                                                               │
 │  - Records audio using AVAudioRecorder                        │
 │  - Sends .wav file → FastAPI backend over HTTP POST           │
 │  - Receives transcription, emotion, confidence, message       │
 │  - Displays UI with emotion emoji, text, and confidence       │
 └───────────────────────────────────────────────────────────────┘
                 │
                 ▼  (JSON Response)
 ┌───────────────────────────────────────────────────────────────┐
 │                         FastAPI Backend                       │
 │                                                               │
 │      Endpoint: POST /analyze/                                 │
 │      - Saves audio file temporarily                           │
 │      - Whisper: Speech-to-Text                                │
 │      - Transformer: Emotion Detection                         │
 │      - Returns emotion, confidence, human-readable message    │
 │      - Logs confidence to file                                │
 └───────────────────────────────────────────────────────────────┘
                 │
                 ▼  (confidence_log.txt)
 ┌───────────────────────────────────────────────────────────────┐
 │                     Live Graph Viewer (Python)                │
 │                                                               │
 │     - Reads confidence_log.txt continuously                   │
 │     - Live Matplotlib graph                                   │
 │     - Colors based on confidence level                        │
 └───────────────────────────────────────────────────────────────┘

 📂 Project Structure
 VocalSenseEngine/
│
├── backend/
│   ├── main.py                 # FastAPI server
│   ├── live_graph.py           # Real-time graph viewer
│   ├── confidence_log.txt      # Auto-generated
│   ├── requirements.txt        # Python dependencies
│
├── ios/
│   ├── VocalSenseApp/          # SwiftUI iOS project
│   ├── AudioRecorder.swift     # Handles recording
│   ├── NetworkManager.swift    # Uploads audio to backend
│   ├── Models/                 # Codable response models
│   ├── ContentView.swift       # Main UI
│
├── docs/
│   ├── architecture.png        # Optional architecture image
│   ├── screenshots/            # App screenshots
│
├── LICENSE
├── README.md
└── .gitignore

