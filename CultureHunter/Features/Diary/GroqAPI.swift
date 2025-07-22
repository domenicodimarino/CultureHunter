//
//  GroqAPI.swift
//  CultureHunter
//
//  Created by Domenico Di Marino on 22/07/25.
//

import Foundation

// Helper per chiamare Groq e ottenere la storia
func fetchHistoryForPOI(poi: MappedPOI, completion: @escaping (String?) -> Void) {
    let systemPrompt = "Scrivi una breve storia sull'origine di questo luogo e sull'utilizzo che ne è stato fatto nel tempo, fino ai giorni nostri, senza aggiungere informazioni non fornite né fare riferimento alla città in cui si trova."
    let userPrompt = """
    Luogo: \(poi.diaryPlaceName)
    Città: \(poi.city)
    Provincia: \(poi.province)
    Anno di costruzione: \(poi.yearBuilt ?? "dato non disponibile")
    Indirizzo: \(poi.address)
    """
    let messagesPayload = [
        ["role": "system", "content": systemPrompt],
        ["role": "user", "content": userPrompt]
    ]
    guard let url = URL(string: "https://api.groq.com/openai/v1/chat/completions") else { completion(nil); return }
    var request = URLRequest(url: url)
    request.httpMethod = "POST"
    request.addValue("Bearer YOUR_GROQ_API_KEY", forHTTPHeaderField: "Authorization")
    request.addValue("application/json", forHTTPHeaderField: "Content-Type")
    let body: [String: Any] = [
        "model": "llama3-70b-8192",
        "messages": messagesPayload,
        "temperature": 0.7
    ]
    guard let httpBody = try? JSONSerialization.data(withJSONObject: body) else { completion(nil); return }
    request.httpBody = httpBody
    URLSession.shared.dataTask(with: request) { data, _, error in
        guard let data = data,
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any],
              let choices = json["choices"] as? [[String: Any]],
              let message = choices.first?["message"] as? [String: Any],
              let content = message["content"] as? String else {
            completion(nil)
            return
        }
        completion(content.trimmingCharacters(in: .whitespacesAndNewlines))
    }.resume()
}
