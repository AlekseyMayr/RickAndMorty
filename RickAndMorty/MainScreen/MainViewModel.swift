//
//  MainViewModel.swift
//  RickAndMorty
//
//  Created by Алексей on 27.09.2025.
//

import Combine

//MARK: - MainActions
struct MainActions {
    var showDetailScreen: (_ character: CharacterResult, _ transitionModel: TransionionModel) -> Void
}

//MARK: - Protocol
protocol MainViewModelProtocol: AnyObject {
    
    var visibleCharacters: [CharacterResult] { get }
    var countOfPages: Int { get }
    var currentPage: Int { get }
    var charactersPublisher: PassthroughSubject<CharactersModel, Never> { get }
    var isSearching: Bool { get set }
    
    func getCharacters(page: Int)
    func nextPage()
    func filterCharacters(with text: String)
    func showDetailScreen(character: CharacterResult,
                          transitionModel: TransionionModel)
}

extension MainViewModelProtocol {
    
    func filterCharacters(with text: String = "") {
        filterCharacters(with: text)
    }

    func getCharacters(page: Int = 1) {
        self.getCharacters(page: page)
    }
}

//MARK: - MainViewModel
final class MainViewModel: MainViewModelProtocol {
    
    //MARK: - Properties
    let charactersPublisher = PassthroughSubject<CharactersModel, Never>()
    var visibleCharacters = [CharacterResult]()
    var countOfPages = 1
    var currentPage = 1
    var isSearching = false
    
    private let apiManager: ApiManager
    private var actions: MainActions
    private var characters = [CharacterResult]()

    
    //MARK: - Initializer
    init(apiManager: ApiManager,
         actions: MainActions) {
        self.apiManager = apiManager
        self.actions = actions
    }
    
    //MARK: - Methods
    func getCharacters(page: Int) {
        Task {
            do {
                let result = try await apiManager.getRequest(page: page)
                countOfPages = result.info?.pages ?? 1
                characters.append(contentsOf: result.results ?? [])
                visibleCharacters = characters
                charactersPublisher.send(result)
                
            } catch {
                print("Ошибка сети: \(error.localizedDescription)")
            }
        }
    }
    
    func nextPage() {
        guard !isSearching else { return }

        currentPage += 1
        getCharacters(page: currentPage)
    }
    
    func filterCharacters(with text: String = "") {
        guard !text.isEmpty else {
            visibleCharacters = characters
            return
        }
        visibleCharacters = characters.filter { $0.name?.lowercased().contains(text.lowercased()) == true }
    }
    
    func showDetailScreen(character: CharacterResult,
                          transitionModel: TransionionModel) {
        actions.showDetailScreen(character, transitionModel)
    }
}
