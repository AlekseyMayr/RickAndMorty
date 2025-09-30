//
//  DetailViewModel.swift
//  RickAndMorty
//
//  Created by Алексей on 27.09.2025.
//

import Foundation

//MARK: - DetailViewModel
final class DetailViewModel {
    var character: CharacterResult
    
    //MARK: - Initializer
    init(character: CharacterResult) {
        self.character = character
    }
}
