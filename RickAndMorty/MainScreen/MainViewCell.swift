//
//  MainViewCell.swift
//  RickAndMorty
//
//  Created by Алексей on 26.09.2025.
//

import UIKit

//MARK: - MainCell
final class MainViewCell: UICollectionViewCell {
    
    //MARK: - Views
    private let backView: UIView = {
        let backView = UIView()
        backView.backgroundColor = .white
        backView.layer.cornerRadius = 16
        backView.translatesAutoresizingMaskIntoConstraints = false
        return backView
    }()
    
    private let imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.contentMode = .scaleAspectFill
        imageView.clipsToBounds = true
        imageView.layer.cornerRadius = 10
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
    private let nameLabel: UILabel = {
        let nameLabel = UILabel()
        nameLabel.textColor = .black
        nameLabel.numberOfLines = 0
        nameLabel.font = .systemFont(ofSize: 14, weight: .regular)
        nameLabel.translatesAutoresizingMaskIntoConstraints = false
        return nameLabel
    }()
    
    private let statusLabel: UILabel = {
        let statusLabel = UILabel()
        statusLabel.textColor = .black
        statusLabel.font = .systemFont(ofSize: 12, weight: .regular)
        statusLabel.translatesAutoresizingMaskIntoConstraints = false
        return statusLabel
    }()
    
    private let statusView: UIImageView = {
        let statusView = UIImageView()
        statusView.layer.cornerRadius = 10
        statusView.translatesAutoresizingMaskIntoConstraints = false
        return statusView
    }()
    
    private let activityIndicator: UIActivityIndicatorView = {
        let activityIndicator = UIActivityIndicatorView()
        activityIndicator.style = .large
        activityIndicator.color = .black
        activityIndicator.translatesAutoresizingMaskIntoConstraints = false
        return activityIndicator
    }()
    
    private let verticalStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = 10
        stack.translatesAutoresizingMaskIntoConstraints = false
        return stack
    }()
    
    //MARK: - Initializer
    override init(frame: CGRect) {
        super.init(frame: frame)
        addSubviews()
        makeConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    //MARK: - Setting Cell
    func configureCell(with character: CharacterResult) {
        configureImage(with: character.image)
        nameLabel.text = character.name
        statusLabel.text = character.status
        statusLabel.textColor = character.status == "Alive" ? BaseColor.hex_08D430 : BaseColor.hex_FDCDC3
        statusView.backgroundColor = character.status == "Alive" ? BaseColor.hex_CFFFD4 : BaseColor.hex_FF644A
    }
    
    private func configureImage(with url: String?) {
        Task {
            activityIndicator.startAnimating()
            do {
                try await imageView.loadImage(by: url)
            } catch {
                imageView.image = UIImage(named: "Placeholder")
            }
            activityIndicator.stopAnimating()
        }
    }
    
    func addSubviews() {
        contentView.addSubview(backView)
        backView.addSubview(verticalStack)
        verticalStack.addArrangedSubview(imageView)
        verticalStack.addArrangedSubview(nameLabel)
        imageView.addSubview(activityIndicator)
        imageView.addSubview(statusView)
        statusView.addSubview(statusLabel)
    }
    
    //MARK: - Constraints
    func makeConstraints() {
        NSLayoutConstraint.activate([
            backView.topAnchor.constraint(equalTo: contentView.topAnchor),
            backView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor),
            backView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor),
            backView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor),
            
            verticalStack.topAnchor.constraint(equalTo: backView.topAnchor, constant: 10),
            verticalStack.leadingAnchor.constraint(equalTo: backView.leadingAnchor, constant: 10),
            verticalStack.trailingAnchor.constraint(equalTo: backView.trailingAnchor, constant: -10),
            
            imageView.widthAnchor.constraint(equalToConstant: 143),
            imageView.heightAnchor.constraint(equalToConstant: 143),
            
            activityIndicator.centerXAnchor.constraint(equalTo: imageView.centerXAnchor),
            activityIndicator.centerYAnchor.constraint(equalTo: imageView.centerYAnchor),
            
            statusView.topAnchor.constraint(equalTo: verticalStack.topAnchor),
            statusView.leadingAnchor.constraint(equalTo: verticalStack.leadingAnchor),
            statusView.heightAnchor.constraint(equalToConstant: 24),
            statusView.widthAnchor.constraint(equalTo: statusLabel.widthAnchor, constant: 32),
        
            statusLabel.centerXAnchor.constraint(equalTo: statusView.centerXAnchor),
            statusLabel.centerYAnchor.constraint(equalTo: statusView.centerYAnchor)
        ])
    }
}
