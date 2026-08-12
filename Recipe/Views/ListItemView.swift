//
//  ListItemView.swift
//  Recipe
//
//  Created by jyotirmoy_halder on 12/8/26.
//

import SwiftUI

struct ListItemView: View {
    let name: String
    let caloriesPer100Grams: Int
    let recipeImage: String
    
    let imageDim: CGFloat = 70
    
    var body: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text(name)
                    .foregroundStyle(.orange)
                Text("\(caloriesPer100Grams) calories per 100 grams")
                    .font(.caption)
                    .foregroundStyle(.white)
                    .fontWeight(.semibold)
            }
            .padding()
            
            Spacer()
            Image(recipeImage)
                .resizable()
                .frame(width: imageDim, height: imageDim)
                .clipShape(RoundedRectangle(cornerRadius: 10))
                .overlay {
                    RoundedRectangle(cornerRadius: 10)
                        .stroke(Color.white, lineWidth: 3)
                }
                .shadow(color: .white.opacity(0.7), radius: 7, x: 0, y: 0)
        }
        .padding()
        .background(Color.black.clipShape(RoundedRectangle(cornerRadius: 10)))
        .padding()
    }
}

#Preview {
    ListItemView(name: "Hummus", caloriesPer100Grams: 322, recipeImage: "IMGhummus")
}
