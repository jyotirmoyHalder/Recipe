//
//  RecipeModel.swift
//  Recipe
//
//  Created by jyotirmoy_halder on 11/8/26.
//

import Foundation

struct RecipeModel: Identifiable {
    let id = UUID()
    let name: String
    let caloriesPer100Grams: Int
    let recipe: String
    let recipeImage: String
    let recipeURL: String
}
