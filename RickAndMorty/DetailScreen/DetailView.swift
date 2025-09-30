//
//  DetailViewController.swift
//  RickAndMorty
//
//  Created by Алексей on 27.09.2025.
//

import SwiftUI

//MARK: - DetailView
struct DetailView: View {
    
    //MARK: - Properties
    @Environment(\.dismiss) var dismiss
    var viewModel: DetailViewModel?
    
    //MARK: - Body
    var body: some View {
        VStack(alignment: .leading) {
            AsyncImage(url: URL(string: viewModel?.character.image ?? "")) { image in
                image
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .padding(.horizontal, 15)
                    .padding(.vertical, 10)
            } placeholder: {
                Image("Placeholder")
                    .resizable()
                    .scaledToFit()
                    .clipShape(RoundedRectangle(cornerRadius: 15))
                    .padding(.horizontal, 15)
                    .padding(.vertical, 10)
            }
            Text(viewModel?.character.name ?? "")
                .foregroundStyle(.black)
                .font(.system(size: 21, weight: .regular, design: .default))
                .padding(.horizontal, 15)
                .padding(.vertical, 5)
            Text(viewModel?.character.gender ?? "")
                .foregroundStyle(.black)
                .font(.system(size: 21, weight: .regular, design: .default))
                .padding(.horizontal, 15)
                .padding(.vertical, 5)
            Text(viewModel?.character.species ?? "")
                .foregroundStyle(.black)
                .font(.system(size: 21, weight: .regular, design: .default))
                .padding(.horizontal, 15)
            Spacer()
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Button(action: {
                    dismiss()
                }) {
                    HStack {
                        Image(systemName: "chevron.left")
                            .foregroundStyle(Color.blue)
                            .font(.title2)
                        Text("Назад")
                            .foregroundStyle(Color.blue)
                    }
                }
            }
        }
    }
}

#Preview {
    DetailView()
}
