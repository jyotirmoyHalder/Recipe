//
//  RecipeView.swift
//  Recipe
//
//  Created by jyotirmoy_halder on 11/8/26.
//

import SwiftUI

struct RecipeView: View {
    @State private var recipeViewModel: RecipeViewModel = RecipeViewModel()
    
    var body: some View {
        NavigationStack {
            List(recipeViewModel.recipeModels) { item in
                NavigationLink {
                    Text("Destination: Show Recipe")
                } label: {
                    ListItemView(
                        name: item.name,
                        caloriesPer100Grams: item.caloriesPer100Grams,
                        recipeImage: item.recipeImage
                    )
                }
            }
            .navigationTitle("Recipes")
        }
    }
}

#Preview {
    RecipeView()
}
