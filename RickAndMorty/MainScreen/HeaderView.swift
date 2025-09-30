//
//  CustomHeaderView.swift
//  RickAndMorty
//
//  Created by Алексей on 29.09.2025.
//

import UIKit

final class HeaderView: UIView {
    private let headerLabel: UILabel = {
        let headerLabel = UILabel()
        headerLabel.textColor = .black
        headerLabel.font = UIFont(name: "Comic Sans MS", size: 32)
        headerLabel.text = "Characters"
        headerLabel.translatesAutoresizingMaskIntoConstraints = false
        return headerLabel
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubViews()
        makeConstraints()
    }

    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Setting FooterView
    private func addSubViews() {
        addSubview(headerLabel)
    }
    
    //MARK: - Constraints
    func makeConstraints() {
        NSLayoutConstraint.activate([
            headerLabel.centerXAnchor.constraint(equalTo: centerXAnchor),
            headerLabel.centerYAnchor.constraint(equalTo: centerYAnchor)
        ])
    }
}

