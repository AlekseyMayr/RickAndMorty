//
//  ApiManager.swift
//  RickAndMorty
//
//  Created by Алексей on 26.09.2025.
//

import Foundation

//MARK: - ApiManager
final class ApiManager {
    func getRequest(page: Int) async throws -> CharactersModel {
        guard let url = URL(string: "https://rickandmortyapi.com/api/character?page=\(page)") else {
            throw URLError(.badURL)
        }
        let (data, response) = try await URLSession.shared.data(from: url)
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        do {
            return try JSONDecoder().decode(CharactersModel.self, from: data)
        } catch {
            throw URLError(.cannotParseResponse)
        }
    }
}
