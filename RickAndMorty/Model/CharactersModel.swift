//
//  ResponseModel.swift
//  RickAndMorty
//
//  Created by Алексей on 26.09.2025.
//

import Foundation

// MARK: - Characters
struct CharactersModel: Codable {
    let info: Info?
    let results: [CharacterResult]?
}

// MARK: - Info
struct Info: Codable {
    let count: Int?
    let pages: Int?
    let next: String?
    let prev: String?
}

// MARK: - CharacterResult
struct CharacterResult: Codable {
    let id: Int?
    let name: String?
    let status: String?
    let species: String?
    let type: String?
    let gender: String?
    let image: String?
    let url: String?
    let created: String?
}
