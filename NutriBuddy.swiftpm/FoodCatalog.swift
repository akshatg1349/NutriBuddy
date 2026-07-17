enum FoodCatalog {
    
    static let items: [FoodTemplate] = [
        
        // Fruits
        FoodTemplate(name: "Apple", emoji: "🍎", category: .fruit, nutritionScore: 85,
                     funFact: "Apples are rich in fiber and antioxidants that support digestion, heart health, and overall wellness."),
        FoodTemplate(name: "Banana", emoji: "🍌", category: .fruit, nutritionScore: 78,
                     funFact: "Natural sugars give quick energy without a big crash."),
        FoodTemplate(name: "Orange", emoji: "🍊", category: .fruit, nutritionScore: 82,
                     funFact: "Vitamin C supports immunity and skin health."),
        FoodTemplate(name: "Grapes", emoji: "🍇", category: .fruit, nutritionScore: 76,
                     funFact: "Grapes are rich in antioxidants that support heart health, immunity, and overall well-being."),
        FoodTemplate(name: "Strawberry", emoji: "🍓", category: .fruit, nutritionScore: 84,
                     funFact: "Low in sugar and high in vitamin C and antioxidants."),
        FoodTemplate(name: "Blueberries", emoji: "🫐", category: .fruit, nutritionScore: 88,
                     funFact: "Often called a superfood for brain and heart health."),
        FoodTemplate(name: "Mango", emoji: "🥭", category: .fruit, nutritionScore: 74,
                     funFact: "Provides vitamin A and supports eye health."),
        
        // Vegetables
        FoodTemplate(name: "Broccoli", emoji: "🥦", category: .veggie, nutritionScore: 90,
                     funFact: "Low calories, packed with vitamins, fiber, and antioxidants that support immunity, digestion, and strong bones."),
        FoodTemplate(name: "Carrot", emoji: "🥕", category: .veggie, nutritionScore: 82,
                     funFact: "Vitamin A supports eyesight and immune function."),
        FoodTemplate(name: "Salad", emoji: "🥗", category: .veggie, nutritionScore: 86,
                     funFact: "More colors on your plate usually means more nutrients."),
        FoodTemplate(name: "Spinach", emoji: "🥬", category: .veggie, nutritionScore: 89,
                     funFact: "Rich in iron and vitamins that support energy and strength."),
        FoodTemplate(name: "Corn", emoji: "🌽", category: .veggie, nutritionScore: 70,
                     funFact: "Provides fiber and natural energy."),
        FoodTemplate(name: "Tomato", emoji: "🍅", category: .veggie, nutritionScore: 78,
                     funFact: "Contains lycopene, which supports heart health."),
        
        // Protein
        FoodTemplate(name: "Egg", emoji: "🥚", category: .protein, nutritionScore: 75,
                     funFact: "Protein keeps you full and supports muscle growth."),
        FoodTemplate(name: "Beans", emoji: "🫘", category: .protein, nutritionScore: 80,
                     funFact: "Protein + fiber is a strong combo for steady energy."),
        FoodTemplate(name: "Fish", emoji: "🐟", category: .protein, nutritionScore: 88,
                     funFact: "Omega-3 fats support brain and heart health."),
        FoodTemplate(name: "Chicken", emoji: "🍗", category: .protein, nutritionScore: 83,
                     funFact: "Lean protein that helps build and repair muscles."),
        FoodTemplate(name: "Tofu", emoji: "🍱", category: .protein, nutritionScore: 78,
                     funFact: "Plant-based protein that supports heart health."),
        FoodTemplate(name: "Nuts", emoji: "🥜", category: .protein, nutritionScore: 80,
                     funFact: "Healthy fats support brain function and keep you full."),
        
        // Grains
        FoodTemplate(name: "Oats", emoji: "🥣", category: .grain, nutritionScore: 72,
                     funFact: "Whole grains give steadier energy than sugary snacks."),
        FoodTemplate(name: "Brown Rice", emoji: "🍚", category: .grain, nutritionScore: 68,
                     funFact: "Whole grains help you stay full longer."),
        FoodTemplate(name: "Quinoa", emoji: "🌾", category: .grain, nutritionScore: 86,
                     funFact: "A complete protein grain with fiber and minerals."),
        FoodTemplate(name: "Pasta", emoji: "🍝", category: .grain, nutritionScore: 65,
                     funFact: "Best enjoyed in balanced portions with veggies."),
        
        // Treats
        FoodTemplate(name: "Chocolate", emoji: "🍫", category: .treat, nutritionScore: 35,
                     funFact: "High sugar - can harm health by increasing sugar intake, weight gain, and risk of cavities."),
        FoodTemplate(name: "Burger", emoji: "🍔", category: .treat, nutritionScore: 25,
                     funFact: "High fat and salt - frequent eating affects heart health."),
        FoodTemplate(name: "Soda", emoji: "🥤", category: .treat, nutritionScore: 15,
                     funFact: "High sugar with no nutrients - best kept rare."),
        FoodTemplate(name: "Pizza", emoji: "🍕", category: .treat, nutritionScore: 40,
                     funFact: "Tasty, but high in salt and saturated fat - balance it out."),
        FoodTemplate(name: "Ice Cream", emoji: "🍨", category: .treat, nutritionScore: 30,
                     funFact: "High sugar and fat - enjoy occasionally."),
        FoodTemplate(name: "Donut", emoji: "🍩", category: .treat, nutritionScore: 20,
                     funFact: "Sugar spike with little nutrition."),
        FoodTemplate(name: "Fries", emoji: "🍟", category: .treat, nutritionScore: 28,
                     funFact: "High in salt and oil - limit for better health.")
    ]
}

struct FoodTemplate {
    let name: String
    let emoji: String
    let category: FoodCategory
    let nutritionScore: Int
    let funFact: String
}
