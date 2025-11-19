//
//  Networking
//  VocalSenseApp
//
//  Created by Harish DC on 16/11/25.
//


import Foundation

func uploadAudio(_ audioURL: URL, completion: @escaping (String, String, Double) -> Void) {
    
    let url = URL(string: "http://192.168.1.55:8000/analyze/")!
    var request = URLRequest(url: url)
    request.httpMethod = "POST"

    let boundary = UUID().uuidString
    request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")

    var data = Data()
    data.append("--\(boundary)\r\n".data(using: .utf8)!)
    data.append("Content-Disposition: form-data; name=\"file\"; filename=\"audio.m4a\"\r\n".data(using: .utf8)!)
    data.append("Content-Type: audio/m4a\r\n\r\n".data(using: .utf8)!)
    data.append(try! Data(contentsOf: audioURL))
    data.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)

    URLSession.shared.uploadTask(with: request, from: data) { data, _, _ in
        if let data = data,
           let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
           let text = json["transcription"] as? String,
           let emotion = json["emotion"] as? String,
           let confidence = json["confidence"] as? Double {
            completion(text, emotion, confidence)
        }
    }.resume()
}

