//
//  AudioRecoder.swift
//  VocalSenseApp
//
//  Created by Harish DC on 16/11/25.
//

import Foundation
import AVFoundation

class AudioRecorder: NSObject, ObservableObject {
    private var recorder: AVAudioRecorder?
    @Published var isRecording = false

    override init() {
        super.init()
        requestPermission()
    }

    private func requestPermission() {
        AVAudioSession.sharedInstance().requestRecordPermission { granted in
            if !granted {
                print("Microphone access denied.")
            }
        }
    }

    func startRecording() {
        let session = AVAudioSession.sharedInstance()
        do {
            try session.setCategory(.playAndRecord, mode: .default)
            try session.setActive(true)
        } catch {
            print("Audio session error: \(error.localizedDescription)")
        }

        let audioURL = FileManager.default.temporaryDirectory.appendingPathComponent("audio.m4a")
        let settings: [String : Any] = [
            AVFormatIDKey: kAudioFormatMPEG4AAC,
            AVSampleRateKey: 12000,
            AVNumberOfChannelsKey: 1,
            AVEncoderAudioQualityKey: AVAudioQuality.high.rawValue
        ]

        do {
            recorder = try AVAudioRecorder(url: audioURL, settings: settings)
            recorder?.record()
            isRecording = true
        } catch {
            print("Failed to start recording: \(error)")
        }
    }

    func stopRecording() -> URL? {
        recorder?.stop()
        isRecording = false
        return recorder?.url
    }
}
