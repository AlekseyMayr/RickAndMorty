//
//  Coordinator.swift
//  RickAndMorty
//
//  Created by Алексей on 27.09.2025.
//

import SwiftUI

//MARK: - TransionionModel
struct TransionionModel {
    var transition: (_ context: UIViewController.Transition.ZoomSourceViewProviderContext) -> UIView?
}

//MARK: - Coordinator
final class Coordinator {
    
    // MARK: - Properties
    private let navigationController: UINavigationController
    
    //MARK: - Initializer
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    //MARK: - Methods
    func showMainScreen() {
        let mainViewController = MainViewController()
        let apiManager = ApiManager()
        let mainViewModel = MainViewModel(apiManager: apiManager,
                                          actions: MainActions(showDetailScreen: showDetailScreen))
        mainViewController.viewModel = mainViewModel
        navigationController.pushViewController(mainViewController, animated: true)
    }
    
    func showDetailScreen(character: CharacterResult, transitionModel: TransionionModel) {
        let viewModel = DetailViewModel(character: character)
        let detailViewController = UIHostingController(rootView: DetailView(viewModel: viewModel))
        detailViewController.preferredTransition = .zoom(sourceViewProvider: transitionModel.transition)
        detailViewController.navigationItem.hidesBackButton = true
        navigationController.pushViewController(detailViewController, animated: true)
    }
}
