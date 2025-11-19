//
//  ContentView.swift
//  VocalSenseApp
//
//  Created by Harish DC on 16/11/25.
//

import SwiftUI

struct ContentView: View {

    @StateObject var recorder = AudioRecorder()
    @State private var transcription = ""
    @State private var emotion = ""
    @State private var confidence = 0.0
    @State private var loading = false

    var body: some View {
        VStack(spacing: 20) {

            Text("Voice Emotion Analyzer")
                .font(.largeTitle)
                .bold()

            // Emotion Emoji
            Text(emojiForEmotion(emotion))
                .font(.system(size: 80))

            // Transcribed text
            ScrollView {
                Text(transcription)
                    .padding()
            }
            .frame(height: 150)

            // Confidence bar
            VStack {
                Text("Confidence: \(Int(confidence * 100))%")
                ProgressView(value: confidence)
                    .padding(.horizontal)
            }

            // Record / Stop button
            Button(action: {
                if recorder.isRecording {
                    if let url = recorder.stopRecording() {
                        loading = true
                        uploadAudio(url) { text, emo, conf in
                            transcription = text
                            emotion = emo
                            confidence = conf
                            loading = false
                        }
                    }
                } else {
                    recorder.startRecording()
                }
            }) {
                Text(recorder.isRecording ? "Stop Recording" : "Start Recording")
                    .frame(width: 220, height: 50)
                    .background(recorder.isRecording ? Color.red : Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(10)
            }

            if loading {
                ProgressView("Analyzing…")
            }

            Spacer()
        }
        .padding()
    }

    // MARK: - Helper Function (Fix for Your Error)
    func emojiForEmotion(_ emotion: String) -> String {
        switch emotion.lowercased() {
        case "joy": return "😄"
        case "anger": return "😡"
        case "sadness": return "😢"
        case "fear": return "😨"
        case "disgust": return "🤢"
        case "surprise": return "😮"
        default: return "🎤"
        }
    }
}



#Preview {
    ContentView()
}
