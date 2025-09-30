//
//  ExtensionUIImageView.swift
//  RickAndMorty
//
//  Created by Алексей on 27.09.2025.
//

import UIKit

extension UIImageView {
    func loadImage(by imageURL: String?) async throws {
        guard let imageURL else {
            self.image = UIImage(named: "Placeholder")
            throw URLError(.badURL)
        }
        guard let url = URL(string: imageURL) else {
            self.image = UIImage(named: "Placeholder")
            throw URLError(.badURL)
        }
        do {
            let (data, response) = try await URLSession.shared.data(from: url)
            guard let image = UIImage(data: data),
                  let httpResponse = response as? HTTPURLResponse,
                  (200...299).contains(httpResponse.statusCode) else { throw URLError(.badServerResponse) }
            self.image = image
        } catch {
            throw URLError(.badServerResponse)
        }
    }
}
