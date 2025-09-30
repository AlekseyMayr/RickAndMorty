//
//  FooterView.swift
//  RickAndMorty
//
//  Created by Алексей on 27.09.2025.
//

import UIKit

//MARK: - FooterView
final class FooterView: UICollectionReusableView {
    
    //MARK: - Views
    private let activityIndicator: UIActivityIndicatorView = {
        let actIndicator = UIActivityIndicatorView()
        actIndicator.color = .black
        actIndicator.translatesAutoresizingMaskIntoConstraints = false
        return actIndicator
    }()
    
    //MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: .zero)
        addSubViews()
        makeConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Setting FooterView
    private func addSubViews() {
        addSubview(activityIndicator)
    }
    
    func configureFooter(show: Bool) {
        if show {
            activityIndicator.startAnimating()
        } else {
            activityIndicator.stopAnimating()
        }
    }
    
    //MARK: - Constraints
    func makeConstraints() {
        NSLayoutConstraint.activate([
            activityIndicator.centerXAnchor.constraint(equalTo: centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}


