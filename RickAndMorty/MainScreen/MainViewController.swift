//
//  ViewController.swift
//  RickAndMorty
//
//  Created by Алексей on 25.09.2025.
//

import UIKit
import Combine

final class MainViewController: UIViewController {
    
    //MARK: - Properties
    var viewModel: MainViewModelProtocol!
    private var cancellables = Set<AnyCancellable>()
    
    //MARK: - Views
    private lazy var searchController: UISearchController = {
        let searchController = UISearchController(searchResultsController: nil)
        searchController.searchBar.delegate = self
        searchController.searchBar.searchTextField.attributedPlaceholder = NSAttributedString(string: "Search", attributes: [NSAttributedString.Key.foregroundColor: BaseColor.hex_08D430])
        searchController.searchBar.searchTextField.leftView?.tintColor = BaseColor.hex_08D430
        searchController.searchBar.searchTextField.backgroundColor = BaseColor.hex_CFFFD4
        return searchController
    }()
    
    private lazy var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .vertical
        layout.minimumLineSpacing = 10
        
        let collectionView = UICollectionView(frame: .zero, collectionViewLayout: layout)
        collectionView.register(MainViewCell.self)
        collectionView.register(FooterView.self, kind: .footer)
        collectionView.dataSource = self
        collectionView.delegate = self
        collectionView.backgroundColor = BaseColor.hex_F1F6ED
        collectionView.contentInset = UIEdgeInsets(top: 16, left: 16, bottom: 16, right: 16)
        collectionView.translatesAutoresizingMaskIntoConstraints = false
        
        return collectionView
    }()
    
    //MARK: - Combine
    private func bind() {
        viewModel.charactersPublisher.sink { [weak self] data in
            DispatchQueue.main.async {
                self?.collectionView.reloadData()
            }
        }.store(in: &cancellables)
    }
    
    //MARK: - ViewController Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        addSubviews()
        makeConstraints()
        viewModel.getCharacters()
        bind()
    }
    
    // MARK: - Setting
    private func addSubviews() {
        view.addSubview(collectionView)
        navigationItem.searchController = searchController
        navigationItem.titleView = HeaderView()
    }
    
    // MARK: - Constraints
    private func makeConstraints() {
        NSLayoutConstraint.activate([
            collectionView.topAnchor.constraint(equalTo: view.topAnchor),
            collectionView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            collectionView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            collectionView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
}

// MARK: - UICollectionView Delegates, UICollectionView DataSource
extension MainViewController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
    func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
        return viewModel.visibleCharacters.count
    }
    
    func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
        let cell = collectionView.dequeueCollectionReusableCell(withType: MainViewCell.self, for: indexPath)
        let character = viewModel.visibleCharacters[indexPath.item]
        cell.configureCell(with: character)
        return cell
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
        let width = (collectionView.frame.width - 48) / 2
        return CGSize(width: width , height: 210)
    }
    
    func collectionView(_ collectionView: UICollectionView, didSelectItemAt indexPath: IndexPath) {
        let transitionModel = TransionionModel { context in
            guard let cell = collectionView.cellForItem(at: indexPath) else { return nil }
            return cell.contentView
        }
        viewModel?.showDetailScreen(character: viewModel.visibleCharacters[indexPath.item],
                                    transitionModel: transitionModel)
    }
    
    func collectionView(_ collectionView: UICollectionView, viewForSupplementaryElementOfKind kind: String, at indexPath: IndexPath) -> UICollectionReusableView {
        switch kind {
        case UICollectionView.elementKindSectionFooter:
            guard let footer = collectionView.dequeueCollectionView(withType: FooterView.self, for: indexPath, kind: UICollectionReusableViewKind.footer.getValue()) as? FooterView else {
                return UICollectionReusableView()
            }
            
            if viewModel.currentPage < viewModel.countOfPages + 1,
               !viewModel.isSearching {
                
                footer.configureFooter(show: true)
                viewModel.nextPage()
            } else {
                footer.configureFooter(show: false)
            }
            return footer
            
        default:
            return UICollectionReusableView()
        }
    }
    
    func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, referenceSizeForFooterInSection section: Int) -> CGSize {
        viewModel.currentPage < viewModel.countOfPages ? CGSize(width: 50.0, height: 50.0) : CGSize(width: 0, height: 0)
    }
}

//MARK: - UISearchBarDelegate
extension MainViewController: UISearchBarDelegate {
    
    func searchBarTextDidBeginEditing(_ searchBar: UISearchBar) {
        viewModel.isSearching = true
    }
    
    func searchBarTextDidEndEditing(_ searchBar: UISearchBar) {
        viewModel.isSearching = false
    }
    
    func searchBarResultsListButtonClicked(_ searchBar: UISearchBar) {
        viewModel.isSearching = false
    }
    
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        
        UIView.transition(with: collectionView,
                          duration: 0.3,
                          options: .transitionCrossDissolve,
                          animations: {
            self.viewModel.filterCharacters(with: searchText)
            self.collectionView.reloadData()
        })
    }
    
    func searchBarCancelButtonClicked(_ searchBar: UISearchBar) {
        
        UIView.transition(with: collectionView,
                          duration: 0.3,
                          options: .transitionCrossDissolve,
                          animations: {
            self.viewModel.filterCharacters()
            self.collectionView.reloadData()
        })
    }
}
