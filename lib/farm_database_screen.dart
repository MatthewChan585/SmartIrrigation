import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; 

// --- MAIN APPLICATION ENTRY POINT ---

void main() {
  runApp(const GardenApp());
}

/// The root widget of the application, setting up the theme.
class GardenApp extends StatelessWidget {
  const GardenApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Applying the new font theme globally
    final textTheme = Theme.of(context).textTheme;

    return MaterialApp(
      title: 'Garden Companion',
      theme: ThemeData(
        // Using Google Fonts for a more professional typography
        textTheme: GoogleFonts.latoTextTheme(textTheme).copyWith(
          bodyMedium: GoogleFonts.lato(textStyle: textTheme.bodyMedium),
        ),
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF7F6F2), // Off-white background
        appBarTheme: AppBarTheme(
          backgroundColor: const Color(0xFF4A7C59), // Deep forest green
          foregroundColor: Colors.white,
          elevation: 2,
          titleTextStyle: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        cardTheme: CardThemeData(
          elevation: 1.5,
          margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 12.0),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16.0)),
          shadowColor: Colors.black.withOpacity(0.08),
          clipBehavior: Clip.antiAlias, // Ensures content respects rounded corners
        ),
        tabBarTheme: TabBarThemeData(
          labelStyle: GoogleFonts.lato(fontWeight: FontWeight.bold),
          unselectedLabelStyle: GoogleFonts.lato(),
          labelColor: Colors.white,
          unselectedLabelColor: Colors.green.shade100,
          indicator: const UnderlineTabIndicator(
            borderSide: BorderSide(color: Colors.white, width: 3.0),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          contentPadding: const EdgeInsets.symmetric(vertical: 15.0, horizontal: 20.0),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: BorderSide.none,
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12.0),
            borderSide: const BorderSide(color: Color(0xFF4A7C59), width: 2),
          ),
          labelStyle: const TextStyle(color: Colors.grey),
        ),
        // Customizing the icon theme for the dropdowns
        iconTheme: const IconThemeData(color: Color(0xFF4A7C59)),
        dividerColor: Colors.transparent, // Hides the default divider in ExpansionTile
      ),
      home: const FarmDatabaseScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// --- DATA DEFINITIONS ---

// --- 1. PLANT DATA ---
class PlantGuide {
  final String name;
  final String plantingGuide;
  final String rotationInfo;
  final String moistureInfo;
  final List<String> goodCompanions;
  final List<String> badCompanions;
  final List<String> nextCycleRecommendations;
  final String soilEnrichmentEffect;
  final int growthDurationDays;
  final String yieldOptimizationTips;

  PlantGuide({ required this.name, required this.plantingGuide, required this.rotationInfo, required this.moistureInfo, required this.goodCompanions, required this.badCompanions, required this.nextCycleRecommendations, required this.soilEnrichmentEffect, required this.growthDurationDays, required this.yieldOptimizationTips });
}
final List<PlantGuide> plantGuides = [
  PlantGuide( name: "Alfalfa Sprouts", plantingGuide: "Sow in early spring in cool weather (45°F-75°F). Ideal water: keep soil consistently moist.", rotationInfo: "Rotate with non-leguminous crops to reduce root disease buildup.", moistureInfo: "Moist, well-draining soil is recommended. Do not overwater to avoid root rot.", goodCompanions: ["Corn", "Cotton", "Potatoes"], badCompanions: ["Onions", "Garlic"], nextCycleRecommendations: ["Corn", "Wheat", "Kale"], soilEnrichmentEffect: "Nitrogen-fixing, improves soil fertility and structure", growthDurationDays: 60, yieldOptimizationTips: "Plant after root vegetables to take advantage of deep-tilled soil. Inoculate seeds with rhizobium bacteria to maximize nitrogen fixation." ),
  PlantGuide( name: "Almonds", plantingGuide: "Plant in late winter/early spring. Ideal soil temperature around 60°F-70°F.", rotationInfo: "Almond orchards benefit from rotation with cover crops to improve soil structure.", moistureInfo: "Requires moderate watering; avoid soggy conditions for optimal growth.", goodCompanions: ["Lavender", "Rosemary"], badCompanions: ["Walnuts"], nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"], soilEnrichmentEffect: "Deep roots help prevent erosion and improve soil structure", growthDurationDays: 240, yieldOptimizationTips: "Introduce beneficial insects by planting flowering plants nearby. Use composted manure in fall to boost next season's yield." ),
  PlantGuide( name: "Aloe Vera", plantingGuide: "Best grown in warm climates; plant in well-drained, sandy soil.", rotationInfo: "Being a succulent, it is usually not rotated with high-water-demand crops.", moistureInfo: "Low water needs; water sparingly to avoid root rot.", goodCompanions: ["Cacti", "Succulents"], badCompanions: ["High-moisture plants"], nextCycleRecommendations: ["Ornamental grasses", "Drought-tolerant herbs"], soilEnrichmentEffect: "Minimal impact on soil nutrients", growthDurationDays: 365, yieldOptimizationTips: "Add sand to improve drainage. Apply cactus/succulent fertilizer at 1/4 strength twice yearly for optimal growth." ),
  PlantGuide( name: "Apples", plantingGuide: "Plant in early spring or fall. Soil should be well-drained; ideal temperature 40°F-75°F.", rotationInfo: "Orchard rotation involves leaving trees in place; inter-cropping with cover crops can improve soil.", moistureInfo: "Soil should be kept evenly moist; avoid waterlogged conditions.", goodCompanions: ["Chives", "Garlic", "Nasturtiums"], badCompanions: ["Potatoes", "Walnut"], nextCycleRecommendations: ["Legume cover crops", "Comfrey", "White clover"], soilEnrichmentEffect: "Can deplete soil of certain nutrients over time if not managed", growthDurationDays: 180, yieldOptimizationTips: "Plant pollinator-attracting flowers nearby. Apply compost tea during fruit set to increase fruit size and quality." ),
  PlantGuide( name: "Apricots", plantingGuide: "Plant in early spring. Soil temperature around 55°F-70°F is ideal.", rotationInfo: "Rotate with nitrogen-fixing cover crops to help maintain soil fertility.", moistureInfo: "Requires moderate moisture with good drainage.", goodCompanions: ["Basil", "Marigolds"], badCompanions: ["Tomatoes", "Potatoes"], nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"], soilEnrichmentEffect: "Moderate nutrient depletion, especially potassium", growthDurationDays: 150, yieldOptimizationTips: "Apply potassium-rich compost before flowering. Thin fruits early to improve size and quality." ),
  PlantGuide( name: "Arugula", plantingGuide: "Sow in early spring or fall. Ideal soil temp: 45°F-70°F.", rotationInfo: "Part of the leafy greens family; rotate with root crops or legumes.", moistureInfo: "Keep soil evenly moist but not waterlogged.", goodCompanions: ["Carrots", "Lettuce", "Cucumbers"], badCompanions: ["Strawberries"], nextCycleRecommendations: ["Root vegetables", "Beans", "Peas"], soilEnrichmentEffect: "Light feeder with minimal soil impact", growthDurationDays: 40, yieldOptimizationTips: "Succession plant every 2-3 weeks for continuous harvest. Apply liquid seaweed fertilizer for better leaf production." ),
  PlantGuide( name: "Horseradish", plantingGuide: "Plant in early spring in deep, fertile, well-drained soil.", rotationInfo: "Rotate with other root crops to reduce disease risks.", moistureInfo: "Ensure consistent moisture during the growing season.", goodCompanions: ["Potatoes", "Sweet Potatoes"], badCompanions: ["Mustard", "Broccoli"], nextCycleRecommendations: ["Leafy greens", "Corn", "Squash"], soilEnrichmentEffect: "Loosens soil through deep root growth", growthDurationDays: 150, yieldOptimizationTips: "Plant after legumes to benefit from residual nitrogen. Harvest after first frost for strongest flavor." ),
  PlantGuide( name: "Kale", plantingGuide: "Sow in early spring or late summer in cool weather with rich soil.", rotationInfo: "Rotate with legumes or root crops to prevent nutrient depletion.", moistureInfo: "Maintain even moisture for optimal growth.", goodCompanions: ["Beets", "Celery", "Herbs"], badCompanions: ["Strawberries", "Tomatoes"], nextCycleRecommendations: ["Root vegetables", "Legumes", "Cucurbits"], soilEnrichmentEffect: "Heavy feeder that depletes nitrogen", growthDurationDays: 60, yieldOptimizationTips: "Plant after legumes to benefit from nitrogen fixation. Side-dress with compost mid-season for extended harvests." ),
  PlantGuide( name: "Lavender", plantingGuide: "Plant in full sun in well-drained, slightly alkaline soil. Best in mild climates.", rotationInfo: "Typically not rotated with food crops; maintain as part of herb gardens.", moistureInfo: "Low water needs – allow soil to dry out between waterings.", goodCompanions: ["Rosemary", "Sage", "Thyme"], badCompanions: ["High-moisture plants"], nextCycleRecommendations: ["Other Mediterranean herbs", "Drought-tolerant flowering plants"], soilEnrichmentEffect: "Minimal soil impact, adds organic matter when pruned", growthDurationDays: 200, yieldOptimizationTips: "Add crushed eggshells or lime to increase soil pH. Prune after flowering to promote bushier growth." ),
  PlantGuide( name: "Tomato", plantingGuide: "Plant after frost in warm soil with full sun; stake or cage for support.", rotationInfo: "Rotate with legumes to reduce soil-borne diseases.", moistureInfo: "Consistent moisture is essential, especially during fruiting.", goodCompanions: ["Basil", "Carrots", "Onions", "Marigolds"], badCompanions: ["Potatoes", "Corn", "Fennel"], nextCycleRecommendations: ["Legumes", "Leafy greens", "Root vegetables"], soilEnrichmentEffect: "Heavy feeder that depletes soil nutrients", growthDurationDays: 80, yieldOptimizationTips: "Plant in soil where legumes grew previously. Apply calcium at planting time to prevent blossom end rot." ),
  PlantGuide( name: "Asparagus", plantingGuide: "Plant in early spring as soon as soil can be worked. Ideal soil temperature around 50°F-65°F.", rotationInfo: "Long-lived perennial, often grown separately from annual rotations.", moistureInfo: "Moderate water needs; well-draining soil is essential.", goodCompanions: ["Tomatoes", "Basil", "Parsley"], badCompanions: ["Onions", "Garlic", "Potatoes"], nextCycleRecommendations: ["Beans", "Peas", "Cover crops"], soilEnrichmentEffect: "Deep roots help break up compacted soil", growthDurationDays: 730, yieldOptimizationTips: "Add composted manure before planting. Mulch heavily to suppress weeds and retain moisture." ),
  PlantGuide( name: "Avocados", plantingGuide: "Plant in spring after danger of frost in warm, sunny locations. Ideal temperature 60°F-85°F.", rotationInfo: "Permanent tree crop, no rotation necessary.", moistureInfo: "Regular deep watering, allowing soil to dry slightly between waterings.", goodCompanions: ["Mint", "Lemon Balm", "Nasturtiums"], badCompanions: ["Laurel"], nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"], soilEnrichmentEffect: "Leaf drop adds organic matter to soil", growthDurationDays: 1825, yieldOptimizationTips: "Plant two different varieties for better pollination. Mulch heavily with wood chips to retain moisture." ),
  PlantGuide( name: "Bananas", plantingGuide: "Plant in spring in warm climates. Soil temperature should be at least 67°F.", rotationInfo: "Perennial that produces for multiple years before replanting.", moistureInfo: "High water needs, especially during fruiting. Keep soil consistently moist.", goodCompanions: ["Sweet Potatoes", "Ginger", "Turmeric"], badCompanions: ["Tall plants that compete for sunlight"], nextCycleRecommendations: ["Legume cover crops", "Root vegetables"], soilEnrichmentEffect: "High nutrient user, especially potassium", growthDurationDays: 365, yieldOptimizationTips: "Add potassium-rich amendments like wood ash or banana peels. Remove suckers to maintain 3-4 pseudostems per mat." ),
  PlantGuide( name: "Basil", plantingGuide: "Sow after last frost when soil is warm. Ideal soil temperature 70°F+.", rotationInfo: "Annual herb, rotate with non-aromatic plants.", moistureInfo: "Regular watering, but allow soil to dry slightly between waterings.", goodCompanions: ["Tomatoes", "Peppers", "Oregano"], badCompanions: ["Rue", "Sage"], nextCycleRecommendations: ["Root vegetables", "Leaf vegetables"], soilEnrichmentEffect: "Minimal impact on soil nutrients", growthDurationDays: 60, yieldOptimizationTips: "Pinch flower buds early to promote leafy growth. Harvest regularly to encourage bushiness." ),
  PlantGuide( name: "Beans", plantingGuide: "Plant in spring after soil warms to at least 60°F. Direct sow 1 inch deep.", rotationInfo: "Excellent crop for rotation due to nitrogen-fixing ability.", moistureInfo: "Moderate water needs; avoid overwatering to prevent disease.", goodCompanions: ["Carrots", "Corn", "Cucumbers"], badCompanions: ["Beets", "Garlic", "Onions"], nextCycleRecommendations: ["Corn", "Tomatoes", "Cabbage"], soilEnrichmentEffect: "Nitrogen-fixing, improves soil fertility", growthDurationDays: 60, yieldOptimizationTips: "Inoculate seeds with appropriate rhizobium bacteria. Succession plant every 2-3 weeks for continuous harvests." ),
  PlantGuide( name: "Beets", plantingGuide: "Plant early spring or fall. Ideal soil temperature 50°F-85°F.", rotationInfo: "Rotate with legumes or leafy greens, avoid following chard or spinach.", moistureInfo: "Consistent moisture for best root development.", goodCompanions: ["Onions", "Lettuce", "Cabbage"], badCompanions: ["Pole Beans", "Mustard"], nextCycleRecommendations: ["Legumes", "Alliums"], soilEnrichmentEffect: "Loosens soil through root growth", growthDurationDays: 55, yieldOptimizationTips: "Add boron to prevent black heart. Thin seedlings to ensure proper root development." ),
  PlantGuide( name: "Blackberries", plantingGuide: "Plant in early spring. Ideal soil temperature 60°F-70°F.", rotationInfo: "Perennial crop, typically kept in same location for 5-10 years.", moistureInfo: "Regular watering, especially during fruit development.", goodCompanions: ["Bee balm", "Tansy", "Oregano"], badCompanions: ["Nightshades", "Potatoes"], nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"], soilEnrichmentEffect: "Deep roots help improve soil structure", growthDurationDays: 365, yieldOptimizationTips: "Prune annually to improve air circulation and light penetration. Trellis for better space management." ),
  PlantGuide( name: "Blueberries", plantingGuide: "Plant in early spring. Requires acidic soil (pH 4.5-5.5).", rotationInfo: "Perennial bush, typically kept for 10+ years.", moistureInfo: "Regular watering; maintain consistent moisture with mulch.", goodCompanions: ["Azaleas", "Rhododendrons", "Pine trees"], badCompanions: ["Alkaline-loving plants"], nextCycleRecommendations: ["Acid-loving plants", "Cover crops"], soilEnrichmentEffect: "Minimal impact, prefers acidic soil", growthDurationDays: 730, yieldOptimizationTips: "Mulch with pine needles or acidic compost. Plant at least two varieties for cross-pollination." ),
  PlantGuide( name: "Bok Choy", plantingGuide: "Plant in early spring or fall. Ideal soil temperature 50°F-75°F.", rotationInfo: "Rotate with non-brassica crops to prevent disease buildup.", moistureInfo: "Regular watering to maintain consistent moisture.", goodCompanions: ["Beets", "Carrots", "Onions"], badCompanions: ["Strawberries", "Pole Beans"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Light to moderate soil nutrient usage", growthDurationDays: 45, yieldOptimizationTips: "Use row covers to protect from pests. Harvest outer leaves to extend production time." ),
  PlantGuide( name: "Broccoli", plantingGuide: "Plant in early spring or fall. Ideal soil temperature 65°F-75°F.", rotationInfo: "Rotate with non-brassica crops to reduce disease and pest issues.", moistureInfo: "Consistent moisture throughout growing period.", goodCompanions: ["Onions", "Garlic", "Celery"], badCompanions: ["Tomatoes", "Peppers", "Strawberries"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients", growthDurationDays: 70, yieldOptimizationTips: "Side-dress with compost when heads begin to form. Harvest main head to encourage side shoot production." ),
  PlantGuide( name: "Brussels Sprouts", plantingGuide: "Start seeds 4 months before first fall frost. Ideal soil temperature 60°F-65°F.", rotationInfo: "Rotate with non-brassica crops to reduce disease issues.", moistureInfo: "Consistent moisture for sprout development.", goodCompanions: ["Dill", "Mint", "Rosemary"], badCompanions: ["Strawberries", "Pole Beans"], nextCycleRecommendations: ["Legumes", "Alliums"], soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients", growthDurationDays: 110, yieldOptimizationTips: "Remove lower leaves as sprouts develop. Top plants in late summer to focus energy on sprout formation." ),
  PlantGuide( name: "Burdock", plantingGuide: "Sow seeds directly in early spring. Prefers deep, loose soil.", rotationInfo: "Biennial plant, typically harvested in the first year.", moistureInfo: "Moderate water needs once established.", goodCompanions: ["Root vegetables"], badCompanions: ["Shallow-rooted plants"], nextCycleRecommendations: ["Legumes", "Green manures"], soilEnrichmentEffect: "Deep taproot breaks up compacted soil", growthDurationDays: 120, yieldOptimizationTips: "Prepare deep, loose soil before planting. Harvest roots before ground freezes in first year." ),
  PlantGuide( name: "Cabbage", plantingGuide: "Plant in early spring or late summer. Ideal soil temperature 60°F-65°F.", rotationInfo: "Rotate with non-brassica crops to reduce club root and other issues.", moistureInfo: "Regular, consistent moisture throughout growth.", goodCompanions: ["Celery", "Dill", "Mint"], badCompanions: ["Strawberries", "Tomatoes"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients", growthDurationDays: 80, yieldOptimizationTips: "Apply calcium to prevent tipburn. Use floating row covers to protect from cabbage butterflies." ),
  PlantGuide( name: "Cacti", plantingGuide: "Plant in warm weather in well-draining, sandy soil.", rotationInfo: "Permanent plantings, no rotation necessary.", moistureInfo: "Minimal water; allow soil to completely dry between waterings.", goodCompanions: ["Succulents", "Desert-adapted plants"], badCompanions: ["High-moisture plants"], nextCycleRecommendations: ["Drought-tolerant plants"], soilEnrichmentEffect: "Minimal impact on soil nutrients", growthDurationDays: 730, yieldOptimizationTips: "Add coarse sand or perlite for drainage. Protect from frost and excessive rain in non-desert climates." ),
  PlantGuide( name: "Carrots", plantingGuide: "Direct sow 2-3 weeks before last frost. Ideal soil temperature 45°F-85°F.", rotationInfo: "Rotate with legumes to balance soil nutrients.", moistureInfo: "Regular watering; critical during germination and root development.", goodCompanions: ["Onions", "Leeks", "Rosemary"], badCompanions: ["Dill", "Parsnips", "Queen Anne's Lace"], nextCycleRecommendations: ["Legumes", "Leafy greens"], soilEnrichmentEffect: "Loosen soil structure with root growth", growthDurationDays: 70, yieldOptimizationTips: "Prepare deep, loose soil free of stones. Thin seedlings to proper spacing for larger roots." ),
  PlantGuide( name: "Cauliflower", plantingGuide: "Plant in early spring or late summer. Ideal soil temperature 65°F-70°F.", rotationInfo: "Rotate with non-brassica crops to reduce disease pressure.", moistureInfo: "Consistent moisture throughout growth cycle.", goodCompanions: ["Celery", "Beans", "Peas"], badCompanions: ["Strawberries", "Tomatoes"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients", growthDurationDays: 85, yieldOptimizationTips: "Blanch heads by tying outer leaves over curd when it's the size of an egg. Maintain steady growth rate to prevent buttoning." ),
  PlantGuide( name: "Celery", plantingGuide: "Start seeds 10-12 weeks before last frost. Transplant after danger of frost.", rotationInfo: "Rotate with legumes or cucurbits.", moistureInfo: "High water needs; maintain consistent moisture.", goodCompanions: ["Cabbage", "Tomatoes", "Bush Beans"], badCompanions: ["Corn", "Potatoes", "Carrots"], nextCycleRecommendations: ["Legumes", "Brassicas"], soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients", growthDurationDays: 120, yieldOptimizationTips: "Mulch to maintain soil moisture. Blanch stalks for milder flavor by mounding soil or using cardboard collars." ),
  PlantGuide( name: "Chamomile", plantingGuide: "Sow seeds in early spring. Can be direct seeded after frost.", rotationInfo: "Annual herb, can be included in regular crop rotations.", moistureInfo: "Moderate water during establishment; drought-tolerant once established.", goodCompanions: ["Cabbage", "Onions", "Cucumbers"], badCompanions: ["Mint"], nextCycleRecommendations: ["Root vegetables", "Leafy greens"], soilEnrichmentEffect: "Accumulates calcium, potassium and sulfur", growthDurationDays: 60, yieldOptimizationTips: "Harvest flowers when petals are horizontal. Allow some plants to self-seed for continuous growth." ),
  PlantGuide( name: "Cherries", plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular watering during fruit development; moderate otherwise.", goodCompanions: ["Dandelion", "Yarrow", "Clover"], badCompanions: ["Potatoes", "Tomatoes"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1460, yieldOptimizationTips: "Plant appropriate pollinizer varieties. Apply compost annually and mulch to retain moisture." ),
  PlantGuide( name: "Chives", plantingGuide: "Plant in early spring. Can be started indoors 8-10 weeks before last frost.", rotationInfo: "Perennial herb that can remain in place for years.", moistureInfo: "Moderate water needs; drought-tolerant once established.", goodCompanions: ["Carrots", "Tomatoes", "Apples"], badCompanions: ["Beans", "Peas"], nextCycleRecommendations: ["Root vegetables", "Fruiting plants"], soilEnrichmentEffect: "Pest-repelling properties benefit soil ecosystem", growthDurationDays: 90, yieldOptimizationTips: "Divide clumps every 3-4 years to maintain vigor. Harvest frequently to encourage new growth." ),
  PlantGuide( name: "Cilantro", plantingGuide: "Direct sow in early spring or fall. Ideal soil temperature 50°F-85°F.", rotationInfo: "Short-lived annual, fits easily into rotation schedules.", moistureInfo: "Regular watering; avoid letting soil dry out completely.", goodCompanions: ["Anise", "Carrots", "Spinach"], badCompanions: ["Fennel"], nextCycleRecommendations: ["Root vegetables", "Legumes"], soilEnrichmentEffect: "Minimal soil impact", growthDurationDays: 45, yieldOptimizationTips: "Succession plant every 2-3 weeks for continuous harvest. Grow in partial shade in hot climates to delay bolting." ),
  PlantGuide( name: "Collards", plantingGuide: "Plant in early spring or late summer. Tolerates light frost.", rotationInfo: "Rotate with non-brassica crops to reduce disease pressure.", moistureInfo: "Consistent moisture for best leaf development.", goodCompanions: ["Thyme", "Mint", "Rosemary"], badCompanions: ["Strawberries", "Tomatoes"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Moderate feeder, some nutrient depletion", growthDurationDays: 60, yieldOptimizationTips: "Harvest outer leaves continually to encourage new growth. Side-dress with compost mid-season for extended harvests." ),
  PlantGuide( name: "Corn", plantingGuide: "Plant after soil warms to 60°F. Plant in blocks for better pollination.", rotationInfo: "Heavy feeder, rotate with legumes to replenish soil nitrogen.", moistureInfo: "Regular, deep watering especially during silking and ear development.", goodCompanions: ["Beans", "Squash", "Cucumbers"], badCompanions: ["Tomatoes", "Celery"], nextCycleRecommendations: ["Legumes", "Cover crops"], soilEnrichmentEffect: "Heavy nitrogen user, depletes soil", growthDurationDays: 90, yieldOptimizationTips: "Plant in blocks of at least 4 rows for proper pollination. Side-dress with nitrogen when plants are knee-high." ),
  PlantGuide( name: "Cucumber", plantingGuide: "Plant after all danger of frost. Soil temperature should be at least 60°F.", rotationInfo: "Rotate with non-cucurbit crops to reduce disease issues.", moistureInfo: "Regular watering; critical during flowering and fruiting.", goodCompanions: ["Corn", "Beans", "Sunflowers"], badCompanions: ["Potatoes", "Aromatic herbs"], nextCycleRecommendations: ["Legumes", "Alliums"], soilEnrichmentEffect: "Moderate feeder, benefits from rich soil", growthDurationDays: 60, yieldOptimizationTips: "Provide vertical support for straight fruits and space efficiency. Harvest frequently to encourage production." ),
  PlantGuide( name: "Dandelion", plantingGuide: "Direct sow in spring or fall. Seeds need light to germinate.", rotationInfo: "Perennial that can be included in permanent plantings.", moistureInfo: "Low water needs once established.", goodCompanions: ["Fruit trees", "Blueberries"], badCompanions: ["None significant"], nextCycleRecommendations: ["Root vegetables", "Leafy greens"], soilEnrichmentEffect: "Deep taproot brings up nutrients from subsoil", growthDurationDays: 80, yieldOptimizationTips: "Blanch leaves for milder flavor by covering plants with pots. Harvest young leaves before flowering for best taste." ),
  PlantGuide( name: "Dill", plantingGuide: "Direct sow after danger of frost. Does not transplant well.", rotationInfo: "Annual herb, rotate with non-umbelliferous crops.", moistureInfo: "Moderate water needs; do not overwater.", goodCompanions: ["Cabbage", "Cucumbers", "Lettuce"], badCompanions: ["Carrots", "Tomatoes"], nextCycleRecommendations: ["Root vegetables", "Legumes"], soilEnrichmentEffect: "Attracts beneficial insects that improve soil ecology", growthDurationDays: 70, yieldOptimizationTips: "Allow some plants to self-seed for continuous growth. Succession plant every 3 weeks for fresh supply." ),
  PlantGuide( name: "Eggplant", plantingGuide: "Plant after soil has warmed and all danger of frost has passed. Ideal soil temperature 70°F+.", rotationInfo: "Rotate with non-solanaceous crops to reduce disease issues.", moistureInfo: "Consistent moisture, especially during fruit development.", goodCompanions: ["Beans", "Marigolds", "Peppers"], badCompanions: ["Fennel", "Corn"], nextCycleRecommendations: ["Legumes", "Alliums"], soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients", growthDurationDays: 100, yieldOptimizationTips: "Provide support for heavy-fruiting varieties. Apply calcium at planting time to prevent blossom end rot." ),
  PlantGuide( name: "Endive", plantingGuide: "Plant in early spring or late summer for fall harvest. Ideal soil temperature 60°F-75°F.", rotationInfo: "Rotate with non-leafy greens to reduce disease pressure.", moistureInfo: "Regular watering; keep soil consistently moist.", goodCompanions: ["Beans", "Carrots", "Cucumbers"], badCompanions: ["None significant"], nextCycleRecommendations: ["Root vegetables", "Legumes"], soilEnrichmentEffect: "Light feeder, minimal soil impact", growthDurationDays: 90, yieldOptimizationTips: "Blanch inner leaves by tying outer leaves together for 1-3 weeks before harvest. Plant in partial shade in hot climates." ),
  PlantGuide( name: "Fennel", plantingGuide: "Direct sow after danger of frost. Ideal soil temperature 50°F-75°F.", rotationInfo: "Rotate with non-umbelliferous crops.", moistureInfo: "Regular watering, especially during bulb formation for Florence fennel.", goodCompanions: ["Dill", "Cosmos", "Coriander"], badCompanions: ["Beans", "Tomatoes", "Caraway"], nextCycleRecommendations: ["Legumes", "Leafy greens"], soilEnrichmentEffect: "Attracts beneficial insects that support soil health", growthDurationDays: 90, yieldOptimizationTips: "Earth up bulbs as they develop similar to celery. Plant away from most vegetables as it inhibits growth of many plants." ),
  PlantGuide( name: "Figs", plantingGuide: "Plant in early spring or fall. Needs warm, sunny location.", rotationInfo: "Perennial tree, no rotation necessary.", moistureInfo: "Moderate water needs; drought-tolerant once established.", goodCompanions: ["Comfrey", "Lavender", "Rue"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots help prevent erosion", growthDurationDays: 730, yieldOptimizationTips: "Prune to maintain size and improve air circulation. Apply mulch to suppress weeds and retain moisture." ),
  PlantGuide( name: "Garlic", plantingGuide: "Plant in fall for harvest next summer. Plant cloves 2 inches deep.", rotationInfo: "Rotate with non-allium crops to reduce disease issues.", moistureInfo: "Regular watering during active growth; reduce before harvest.", goodCompanions: ["Beets", "Chamomile", "Roses"], badCompanions: ["Beans", "Peas", "Sage"], nextCycleRecommendations: ["Legumes", "Cucurbits"], soilEnrichmentEffect: "Pest-repelling properties improve soil ecology", growthDurationDays: 240, yieldOptimizationTips: "Remove scapes when they appear to direct energy to bulb formation. Stop watering 2 weeks before harvest for better curing." ),
  PlantGuide( name: "Ginger", plantingGuide: "Plant in early spring in warm areas. Soil temperature should be at least 75°F.", rotationInfo: "Can be grown in same location for several years.", moistureInfo: "Regular watering; likes humidity and moisture.", goodCompanions: ["Turmeric", "Basil", "Pigeon Peas"], badCompanions: ["None significant"], nextCycleRecommendations: ["Legumes", "Leafy greens"], soilEnrichmentEffect: "Shallow root system, minimal soil impact", growthDurationDays: 300, yieldOptimizationTips: "Mulch heavily to maintain moisture and suppress weeds. Harvest by carefully digging up pieces while allowing plant to continue growing." ),
  PlantGuide( name: "Globe Artichokes", plantingGuide: "Plant in early spring. In cold areas, start indoors 8 weeks before last frost.", rotationInfo: "Perennial that can produce for 5+ years.", moistureInfo: "Regular deep watering, especially during bud development.", goodCompanions: ["Tarragon", "Sunflowers", "Cardoon"], badCompanions: ["None significant"], nextCycleRecommendations: ["Root vegetables", "Legumes"], soilEnrichmentEffect: "Deep roots help break up compacted soil", growthDurationDays: 180, yieldOptimizationTips: "Mulch heavily for winter protection in cold climates. Cut back to ground in fall and apply compost." ),
  PlantGuide( name: "Grapefruit", plantingGuide: "Plant in early spring in warm climates. Needs full sun and protection from frost.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Deep watering when dry; established trees are somewhat drought-tolerant.", goodCompanions: ["Legumes", "Comfrey", "Marigolds"], badCompanions: ["Walnut"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Long-term beneficial impact on soil structure", growthDurationDays: 1825, yieldOptimizationTips: "Apply compost annually. Maintain proper pruning for air circulation and sunlight penetration." ),
  PlantGuide( name: "Grapes", plantingGuide: "Plant bare-root vines in early spring. Established vines in early spring or fall.", rotationInfo: "Perennial vine, no rotation necessary.", moistureInfo: "Regular deep watering during first few years; reduced once established.", goodCompanions: ["Hyssop", "Tansy", "Clover"], badCompanions: ["Radishes", "Cabbage"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1095, yieldOptimizationTips: "Proper pruning is essential for good yields. Train on appropriate trellis system for variety." ),
  PlantGuide( name: "Guava", plantingGuide: "Plant in spring in warm climates. Protect from frost.", rotationInfo: "Perennial tree, no rotation necessary.", moistureInfo: "Regular watering for establishment; moderate once established.", goodCompanions: ["Legumes", "Herbs"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Adds organic matter through leaf drop", growthDurationDays: 1095, yieldOptimizationTips: "Prune to maintain size and encourage branching. Thin fruits for larger size and better quality." ),
  PlantGuide( name: "Kiwi", plantingGuide: "Plant in early spring. Needs strong support structure for vines.", rotationInfo: "Perennial vine, no rotation necessary.", moistureInfo: "Regular watering, especially during fruit development.", goodCompanions: ["Comfrey", "Yarrow"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Minimal soil impact", growthDurationDays: 1825, yieldOptimizationTips: "Plant male and female vines for pollination (unless self-fertile variety). Proper pruning is essential for fruit production." ),
  PlantGuide( name: "Lemon Grass", plantingGuide: "Plant after danger of frost. Prefers warm temperatures above 60°F.", rotationInfo: "Perennial in warm climates; annual or container plant in colder regions.", moistureInfo: "Regular watering; prefers consistently moist soil.", goodCompanions: ["Basil", "Cilantro", "Mint"], badCompanions: ["None significant"], nextCycleRecommendations: ["Root vegetables", "Leafy greens"], soilEnrichmentEffect: "Minimal soil impact", growthDurationDays: 100, yieldOptimizationTips: "Divide clumps every 2-3 years to maintain vigor. In cold climates, grow in containers and bring indoors for winter." ),
  PlantGuide( name: "Lemons & Limes", plantingGuide: "Plant in early spring in warm climates. Needs protection from frost.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular deep watering during establishment; moderate once established.", goodCompanions: ["Marigolds", "Nasturtiums", "Comfrey"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1095, yieldOptimizationTips: "Apply compost annually. Provide micronutrients like iron if leaves show yellowing." ),
  PlantGuide( name: "Lettuce", plantingGuide: "Direct sow in early spring or fall. Germinates best in soil temperatures 45°F-65°F.", rotationInfo: "Quick-growing crop, rotate with root vegetables or legumes.", moistureInfo: "Regular watering; keep soil consistently moist.", goodCompanions: ["Carrots", "Radishes", "Strawberries"], badCompanions: ["Broccoli", "Cabbage"], nextCycleRecommendations: ["Root vegetables", "Legumes"], soilEnrichmentEffect: "Light feeder, minimal soil impact", growthDurationDays: 45, yieldOptimizationTips: "Succession plant every 2-3 weeks for continuous harvest. Use shade cloth in hot weather to prevent bolting." ),
  PlantGuide( name: "Licorice", plantingGuide: "Plant root cuttings or seeds in spring. Prefers well-draining soil.", rotationInfo: "Perennial herb, typically kept in place for many years.", moistureInfo: "Moderate water needs; established plants have deep roots.", goodCompanions: ["Chamomile", "Comfrey"], badCompanions: ["None significant"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Nitrogen-fixing, improves soil fertility", growthDurationDays: 1095, yieldOptimizationTips: "Provide deep soil for root development. Roots are typically harvested after 3-4 years of growth." ),
  PlantGuide( name: "Loquat", plantingGuide: "Plant in spring or fall in warm climates. Needs protection from hard freezes.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular watering during establishment; moderate once established.", goodCompanions: ["Comfrey", "Nasturtiums", "Beneficial insectary plants"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1095, yieldOptimizationTips: "Thin fruit clusters for larger fruit size. Prune after fruiting to maintain size and shape." ),
  PlantGuide( name: "Majoram", plantingGuide: "Plant after danger of frost. Can be started indoors 6-8 weeks before last frost.", rotationInfo: "Annual herb in most climates; perennial in zones 9-10.", moistureInfo: "Moderate water needs; avoid overwatering.", goodCompanions: ["Beets", "Tomatoes", "Other herbs"], badCompanions: ["None significant"], nextCycleRecommendations: ["Root vegetables", "Leafy greens"], soilEnrichmentEffect: "Minimal soil impact", growthDurationDays: 70, yieldOptimizationTips: "Pinch tips regularly to encourage bushiness. Harvest before flowering for best flavor." ),
  PlantGuide( name: "Mango", plantingGuide: "Plant in spring in tropical climates. Cannot tolerate frost.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular deep watering during establishment; moderate once established.", goodCompanions: ["Cover crops", "Beneficial insectary plants"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1825, yieldOptimizationTips: "Protect young trees from cold. Apply balanced fertilizer at beginning of growing season." ),
  PlantGuide( name: "Melons (Cantaloupe & Honeydew)", plantingGuide: "Plant after all danger of frost. Soil temperature should be at least 65°F.", rotationInfo: "Rotate with non-cucurbit crops to reduce disease issues.", moistureInfo: "Regular deep watering, especially during flowering and fruit development.", goodCompanions: ["Corn", "Sunflowers", "Nasturtiums"], badCompanions: ["Potatoes"], nextCycleRecommendations: ["Legumes", "Alliums"], soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients", growthDurationDays: 85, yieldOptimizationTips: "Use black plastic mulch to warm soil and prevent fruit contact with soil. Place fruits on boards or mulch to prevent rot." ),
  PlantGuide( name: "Mint (peppermint)", plantingGuide: "Plant in spring after danger of frost. Best grown in containers to prevent spreading.", rotationInfo: "Aggressive perennial, best kept in dedicated area.", moistureInfo: "Regular watering; prefers consistently moist soil.", goodCompanions: ["Tomatoes", "Cabbage", "Peas"], badCompanions: ["Chamomile", "Parsley"], nextCycleRecommendations: ["Root vegetables", "Fruiting plants"], soilEnrichmentEffect: "Aggressive spreader, can dominate growing area", growthDurationDays: 90, yieldOptimizationTips: "Grow in containers to prevent invasive spreading. Harvest regularly to encourage new growth." ),
  PlantGuide( name: "Mustard", plantingGuide: "Direct sow in early spring or fall. Tolerates light frost.", rotationInfo: "Rotate with non-brassica crops to reduce disease pressure.", moistureInfo: "Regular watering; keep soil consistently moist.", goodCompanions: ["Beans", "Onions", "Fruit trees"], badCompanions: ["Strawberries", "Tomatoes"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Good cover crop, adds organic matter when tilled in", growthDurationDays: 45, yieldOptimizationTips: "Harvest young leaves for milder flavor. Use as trap crop for flea beetles to protect other brassicas." ),
  PlantGuide( name: "Nectarines", plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular watering, especially during fruit development.", goodCompanions: ["Marigolds", "Tansy", "Comfrey"], badCompanions: ["Other stone fruits nearby may increase disease pressure"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1095, yieldOptimizationTips: "Thin fruits to 6-8 inches apart for larger size. Prune to open center to improve air circulation." ),
  PlantGuide( name: "Okra", plantingGuide: "Plant after soil has warmed to at least 65°F. Soak seeds overnight before planting.", rotationInfo: "Rotate with legumes or root crops.", moistureInfo: "Regular watering, especially during pod development.", goodCompanions: ["Peppers", "Eggplant", "Black-eyed peas"], badCompanions: ["None significant"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Moderate feeder, some soil depletion", growthDurationDays: 60, yieldOptimizationTips: "Harvest pods when young (2-4 inches) for tenderness. Harvest frequently to encourage production." ),
  PlantGuide( name: "Olives", plantingGuide: "Plant in spring in Mediterranean climates. Needs full sun and protection from hard freezes.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Low water needs; drought-tolerant once established.", goodCompanions: ["Lavender", "Rosemary", "Thyme"], badCompanions: ["High-water plants"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1825, yieldOptimizationTips: "Prune to maintain open center for light penetration. Most varieties require another olive variety nearby for pollination." ),
  PlantGuide( name: "Onions", plantingGuide: "Plant sets or seedlings in early spring. Can be direct seeded in fall in mild climates.", rotationInfo: "Rotate with non-allium crops to reduce disease issues.", moistureInfo: "Regular watering during bulb formation; reduce before harvest.", goodCompanions: ["Carrots", "Beets", "Lettuce"], badCompanions: ["Beans", "Peas", "Sage"], nextCycleRecommendations: ["Legumes", "Leafy greens"], soilEnrichmentEffect: "Light feeder, minimal soil impact", growthDurationDays: 100, yieldOptimizationTips: "Plant long-day varieties in northern regions, short-day in southern regions. Stop watering when tops begin to fall over." ),
  PlantGuide( name: "Oranges & Tangerines", plantingGuide: "Plant in early spring in warm climates. Cannot tolerate hard freezes.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular deep watering during establishment; moderate once established.", goodCompanions: ["Comfrey", "Legumes", "Nasturtiums"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1095, yieldOptimizationTips: "Apply compost annually. Provide micronutrients like iron and zinc if deficiency symptoms appear." ),
  PlantGuide( name: "Oregano", plantingGuide: "Plant after danger of frost. Can be started indoors 6-8 weeks before last frost.", rotationInfo: "Perennial herb, typically kept in place for several years.", moistureInfo: "Low water needs; drought-tolerant once established.", goodCompanions: ["Peppers", "Tomatoes", "Grapes"], badCompanions: ["None significant"], nextCycleRecommendations: ["Root vegetables", "Fruiting plants"], soilEnrichmentEffect: "Minimal soil impact", growthDurationDays: 90, yieldOptimizationTips: "Harvest just before flowering for strongest flavor. Cut back hard after flowering to encourage fresh growth." ),
  PlantGuide( name: "Parsley", plantingGuide: "Direct sow in early spring. Slow to germinate, can soak seeds before planting.", rotationInfo: "Biennial herb, typically grown as an annual.", moistureInfo: "Regular watering; prefers consistently moist soil.", goodCompanions: ["Tomatoes", "Asparagus", "Roses"], badCompanions: ["Lettuce", "Mint"], nextCycleRecommendations: ["Root vegetables", "Fruiting plants"], soilEnrichmentEffect: "Attracts beneficial insects that support soil ecology", growthDurationDays: 75, yieldOptimizationTips: "Harvest outer leaves first to allow center to continue growing. Provide light shade in hot climates." ),
  PlantGuide( name: "Parsnips", plantingGuide: "Direct sow in early spring. Seeds can be slow to germinate.", rotationInfo: "Rotate with legumes or leafy greens.", moistureInfo: "Regular watering, especially during root development.", goodCompanions: ["Peas", "Beans", "Radishes"], badCompanions: ["Carrots", "Celery", "Other umbellifers"], nextCycleRecommendations: ["Legumes", "Leafy greens"], soilEnrichmentEffect: "Deep roots help break up compacted soil", growthDurationDays: 120, yieldOptimizationTips: "Prepare deep, loose soil before planting. Flavor improves after exposure to frost." ),
  PlantGuide( name: "Peaches", plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular watering, especially during fruit development.", goodCompanions: ["Tansy", "Borage", "Comfrey"], badCompanions: ["Other stone fruits nearby may increase disease pressure"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1095, yieldOptimizationTips: "Thin fruits to 6-8 inches apart for larger size. Prune to open center to improve air circulation." ),
  PlantGuide( name: "Pears", plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular watering during establishment; moderate once established.", goodCompanions: ["Comfrey", "Nasturtiums", "Yarrow"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1460, yieldOptimizationTips: "Plant at least two compatible varieties for cross-pollination. Prune to central leader system." ),
  PlantGuide( name: "Peas", plantingGuide: "Plant in early spring as soon as soil can be worked. Fall planting in mild climates.", rotationInfo: "Excellent crop for rotation due to nitrogen-fixing ability.", moistureInfo: "Regular watering, especially during flowering and pod development.", goodCompanions: ["Carrots", "Radishes", "Cucumbers"], badCompanions: ["Onions", "Garlic", "Potatoes"], nextCycleRecommendations: ["Root vegetables", "Brassicas"], soilEnrichmentEffect: "Nitrogen-fixing, improves soil fertility", growthDurationDays: 60, yieldOptimizationTips: "Provide trellis for climbing varieties. Harvest regularly to encourage continued production." ),
  PlantGuide( name: "Peppers", plantingGuide: "Plant after soil has warmed and all danger of frost has passed. Ideal soil temperature 65°F+.", rotationInfo: "Rotate with non-solanaceous crops to reduce disease issues.", moistureInfo: "Regular watering, especially during fruit development.", goodCompanions: ["Basil", "Onions", "Carrots"], badCompanions: ["Fennel", "Kohlrabi"], nextCycleRecommendations: ["Legumes", "Root vegetables"], soilEnrichmentEffect: "Moderate feeder, some soil depletion", growthDurationDays: 70, yieldOptimizationTips: "Apply calcium at planting time to prevent blossom end rot. Use row covers or plastic mulch for earlier production." ),
  PlantGuide( name: "Persimmons", plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular watering during establishment; moderate once established.", goodCompanions: ["Comfrey", "Yarrow", "White clover"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1460, yieldOptimizationTips: "Some varieties require male and female trees for pollination. Apply compost annually and mulch to retain moisture." ),
  PlantGuide( name: "Pistachio Nut", plantingGuide: "Plant in early spring in hot, dry climates. Needs long, hot summers and cold winters.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Moderate water needs; drought-tolerant once established.", goodCompanions: ["Cover crops", "Drought-tolerant herbs"], badCompanions: ["High-water plants"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 2555, yieldOptimizationTips: "Plant both male and female trees for pollination. Prune to maintain open center for good air circulation." ),
  PlantGuide( name: "Plums", plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular watering, especially during fruit development.", goodCompanions: ["Comfrey", "Nasturtiums", "Marigolds"], badCompanions: ["Other stone fruits nearby may increase disease pressure"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1095, yieldOptimizationTips: "Most varieties need another compatible plum for cross-pollination. Thin fruits to prevent branch breakage." ),
  PlantGuide( name: "Pomegranate", plantingGuide: "Plant in spring in warm, sunny locations. Prefers hot, dry summers.", rotationInfo: "Permanent shrub/tree planting, no rotation.", moistureInfo: "Moderate water needs; drought-tolerant once established.", goodCompanions: ["Drought-tolerant herbs", "Comfrey"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Minimal soil impact", growthDurationDays: 1095, yieldOptimizationTips: "Prune to maintain open structure for better air circulation. Protect ripening fruits from birds with netting." ),
  PlantGuide( name: "Potatoes", plantingGuide: "Plant seed potatoes 2-4 weeks before last frost. Soil temperature should be at least 45°F.", rotationInfo: "Rotate with non-solanaceous crops to reduce disease issues.", moistureInfo: "Regular watering, especially during tuber formation.", goodCompanions: ["Horseradish", "Marigolds", "Beans"], badCompanions: ["Tomatoes", "Peppers", "Eggplant"], nextCycleRecommendations: ["Legumes", "Alliums"], soilEnrichmentEffect: "Helps break up soil through cultivation", growthDurationDays: 90, yieldOptimizationTips: "Hill soil around plants as they grow. Stop watering when plants flower for better storage quality." ),
  PlantGuide( name: "Pumpkin", plantingGuide: "Plant after all danger of frost when soil has warmed. Soil temperature should be at least 60°F.", rotationInfo: "Rotate with non-cucurbit crops to reduce disease issues.", moistureInfo: "Regular deep watering, especially during fruit development.", goodCompanions: ["Corn", "Beans", "Radishes"], badCompanions: ["Potatoes"], nextCycleRecommendations: ["Legumes", "Alliums"], soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients", growthDurationDays: 100, yieldOptimizationTips: "Provide ample space for vines to spread or train up trellises for smaller varieties. Remove first 2-3 female flowers to encourage stronger vine growth." ),
  PlantGuide( name: "Quince", plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.", rotationInfo: "Permanent tree planting, no rotation.", moistureInfo: "Regular watering during establishment; moderate once established.", goodCompanions: ["Comfrey", "White clover", "Nasturtiums"], badCompanions: ["None significant"], nextCycleRecommendations: ["Cover crops"], soilEnrichmentEffect: "Deep roots improve soil structure", growthDurationDays: 1095, yieldOptimizationTips: "Prune to maintain open center for better air circulation. Apply compost annually and mulch to conserve moisture." ),
];

// --- 2. FERTILIZER DATA ---
class FertilizerInfo {
  final String name; final String type; final String npkRatio; final String description; final String application;
  FertilizerInfo({ required this.name, required this.type, required this.npkRatio, required this.description, required this.application });
}
final List<FertilizerInfo> fertilizers = [
  FertilizerInfo( name: "Compost", type: "Organic Soil Amendment", npkRatio: "Variable (e.g., 2-1-1)", description: "Decomposed organic matter. Improves soil structure, microbial life, and provides a slow release of nutrients.", application: "Incorporate into soil before planting. Use as a top dressing or for making compost tea." ),
  FertilizerInfo( name: "Worm Castings (Vermicompost)", type: "Organic", npkRatio: "Variable (e.g., 1-0-0)", description: "Excrement from earthworms. Rich in micronutrients and beneficial microbes. Improves soil aeration and water retention.", application: "Mix into potting soil or top-dress around plants. A little goes a long way." ),
  FertilizerInfo( name: "Bone Meal", type: "Organic", npkRatio: "High P (e.g., 3-15-0)", description: "Steamed and ground animal bones. Excellent source of phosphorus and calcium for strong root and flower development.", application: "Work into the soil at the time of planting, especially for bulbs, root vegetables, and flowering plants." ),
  FertilizerInfo( name: "Blood Meal", type: "Organic", npkRatio: "High N (e.g., 12-0-0)", description: "Dried and powdered animal blood. Provides a quick boost of nitrogen for leafy green growth.", application: "Use sparingly as a side-dressing for heavy feeders like corn and lettuce. Can burn plants if over-applied." ),
  FertilizerInfo( name: "Fish Emulsion / Hydrolysate", type: "Organic", npkRatio: "Variable (e.g., 5-1-1)", description: "Liquid fertilizer from decomposed fish. Provides a good source of nitrogen and trace minerals.", application: "Dilute with water according to package directions. Apply as a foliar spray or soil drench. Has a strong odor." ),
  FertilizerInfo( name: "Kelp Meal / Liquid Seaweed", type: "Organic", npkRatio: "Low (e.g., 1-0-2)", description: "Made from dried seaweed. Rich in trace minerals and growth hormones that stimulate plant development and reduce stress.", application: "Mix meal into soil or apply liquid as a foliar spray or soil drench." ),
  FertilizerInfo( name: "Alfalfa Meal", type: "Organic", npkRatio: "Approx. 2-1-2", description: "Ground alfalfa plants. Contains trace elements and a natural growth stimulant (triacontanol). Conditions soil.", application: "Work into the soil, especially beneficial for roses and other flowering shrubs." ),
  FertilizerInfo( name: "Cottonseed Meal", type: "Organic", npkRatio: "Approx. 6-2-1", description: "A slow-release, acidic fertilizer. Good for acid-loving plants like azaleas, rhododendrons, and blueberries.", application: "Incorporate into the soil around acid-loving plants. Note: Often comes from conventionally grown cotton." ),
  FertilizerInfo( name: "Bat Guano", type: "Organic", npkRatio: "Variable (e.g., 10-3-1)", description: "A potent, fast-acting fertilizer from bat manure. High in nitrogen and beneficial microbes.", application: "Use as a soil drench or side-dressing. Can be used to make a nutrient-rich tea." ),
  FertilizerInfo( name: "Chicken Manure (Composted)", type: "Organic", npkRatio: "Variable (e.g., 3-2-2)", description: "A balanced source of NPK and micronutrients. Must be well-composted to avoid burning plants.", application: "Work into garden beds in the fall or a few weeks before spring planting." ),
  FertilizerInfo( name: "Greensand", type: "Organic Mineral", npkRatio: "0-0-3", description: "Mined from ancient sea beds. A slow-release source of potassium and trace minerals. Helps loosen clay soils.", application: "Incorporate into the soil at any time to improve structure and provide potassium." ),
  FertilizerInfo( name: "Rock Phosphate", type: "Organic Mineral", npkRatio: "0-3-0", description: "A natural mineral source of phosphorus that is released slowly over years. Best in acidic soils.", application: "Work into the soil before planting. Its effectiveness is enhanced by microbial activity." ),
  FertilizerInfo( name: "Epsom Salts (Magnesium Sulfate)", type: "Mineral Supplement", npkRatio: "0-0-0", description: "Provides magnesium and sulfur, essential for chlorophyll production and nutrient uptake.", application: "Use for plants showing signs of magnesium deficiency (yellowing leaves with green veins), such as tomatoes and peppers." ),
  FertilizerInfo( name: "Azomite", type: "Mineral Supplement", npkRatio: "0-0-0.2", description: "A natural volcanic mineral dust containing a broad spectrum of trace elements (over 70).", application: "Lightly dust soil surface or mix into soil to remineralize and improve plant health." ),
  FertilizerInfo( name: "Feather Meal", type: "Organic", npkRatio: "High N (e.g., 12-0-0)", description: "A slow-release source of nitrogen from hydrolyzed feathers.", application: "Incorporate into soil for a long-lasting nitrogen supply throughout the season." ),
  FertilizerInfo( name: "All-Purpose Granular (10-10-10)", type: "Synthetic", npkRatio: "10-10-10", description: "A balanced, fast-acting fertilizer providing equal amounts of N, P, and K for general plant growth.", application: "Broadcast over the soil surface and water in. Avoid direct contact with plant stems." ),
  FertilizerInfo( name: "Water-Soluble All-Purpose (Miracle-Gro)", type: "Synthetic", npkRatio: "24-8-16", description: "Dissolves in water for quick nutrient delivery to roots and leaves. Promotes lush growth.", application: "Mix with water in a watering can and apply every 1-2 weeks during the growing season." ),
  FertilizerInfo( name: "Slow-Release Granules (Osmocote)", type: "Synthetic (Coated)", npkRatio: "Variable (e.g., 14-14-14)", description: "Resin-coated granules that release nutrients slowly over several months, activated by temperature and moisture.", application: "Mix into potting soil or top-dress at the beginning of the season for continuous feeding." ),
  FertilizerInfo( name: "Tomato & Vegetable Fertilizer", type: "Synthetic or Organic", npkRatio: "Variable (e.g., 4-6-3)", description: "Formulated with specific nutrient ratios to support fruiting and vegetable production, often with extra calcium.", application: "Apply according to package directions, typically as a side-dressing after plants are established." ),
  FertilizerInfo( name: "Acid-Loving Plant Food (Holly-tone)", type: "Organic or Synthetic", npkRatio: "Variable (e.g., 4-3-4)", description: "Formulated to lower soil pH for plants like blueberries, azaleas, rhododendrons, and hydrangeas.", application: "Work into the soil around the base of plants in spring and/or fall." ),
  FertilizerInfo( name: "Rose & Flower Food", type: "Synthetic or Organic", npkRatio: "Variable (e.g., 3-4-2)", description: "Higher in phosphorus to promote abundant blooms and strong flower development.", application: "Apply monthly during the growing season for continuous flowering." ),
  FertilizerInfo( name: "Starter Fertilizer / Transplant Solution", type: "Synthetic or Organic", npkRatio: "High P (e.g., 10-52-10)", description: "High in phosphorus to stimulate root growth and reduce transplant shock when moving seedlings.", application: "Mix with water and apply to new transplants and seedlings." ),
  FertilizerInfo( name: "Urea", type: "Synthetic", npkRatio: "46-0-0", description: "A highly concentrated source of nitrogen. Can easily burn plants if not used correctly.", application: "Used in agricultural settings; generally too strong for home gardens unless heavily diluted." ),
  FertilizerInfo( name: "Potassium Sulfate", type: "Synthetic Mineral", npkRatio: "0-0-50", description: "Provides a concentrated dose of potassium for overall plant vigor, disease resistance, and fruit quality.", application: "Use when a soil test indicates a potassium deficiency. Apply according to recommendations." ),
  FertilizerInfo( name: "Ammonium Sulfate", type: "Synthetic", npkRatio: "21-0-0", description: "A source of nitrogen that also has an acidifying effect on the soil. Good for blueberries on a budget.", application: "Use with care to provide nitrogen and lower soil pH." ),
  FertilizerInfo( name: "Calcium Nitrate", type: "Synthetic", npkRatio: "15.5-0-0 + 19% Ca", description: "Provides readily available nitrogen and calcium. Helps prevent blossom end rot in tomatoes and peppers.", application: "Apply as a side-dressing or dissolve in water for a soil drench." ),
  FertilizerInfo( name: "Lawn Starter Fertilizer", type: "Synthetic", npkRatio: "e.g., 24-25-4", description: "High in phosphorus to encourage strong root development in new grass seedlings.", application: "Apply before or after seeding a new lawn." ),
  FertilizerInfo( name: "Winterizer Lawn Fertilizer", type: "Synthetic", npkRatio: "e.g., 22-0-10", description: "Applied in fall, high in potassium to promote root growth and winter hardiness.", application: "Apply to established lawns in late fall." ),
  FertilizerInfo( name: "Palm Tree Fertilizer", type: "Synthetic or Organic", npkRatio: "e.g., 8-2-12", description: "Specifically formulated with magnesium, iron, and other micronutrients needed by palms.", application: "Broadcast around the base of palms 3-4 times per year." ),
  FertilizerInfo( name: "Citrus & Avocado Food", type: "Synthetic or Organic", npkRatio: "e.g., 6-4-6", description: "Formulated with extra iron, zinc, and manganese to support healthy growth and fruit production in citrus trees.", application: "Apply several times throughout the growing season, from spring to late summer." ),
  FertilizerInfo( name: "Cow Manure (Composted)", type: "Organic", npkRatio: "Variable (e.g., 0.5-0.5-0.5)", description: "Less nutrient-dense than chicken manure but an excellent soil conditioner. Improves soil structure and water retention.", application: "Work generously into garden beds in fall or spring before planting." ),
];

// --- 3. PEST DATA ---
class PestInfo {
  final String name; final String type; final String description; final List<String> plantsAffected; final String organicControl; final String chemicalControl;
  PestInfo({ required this.name, required this.type, required this.description, required this.plantsAffected, required this.organicControl, required this.chemicalControl });
}
final List<PestInfo> pests = [
  PestInfo( name: "Aphids", type: "Sucking Insect", description: "Small, pear-shaped insects (green, black, yellow) that cluster on new growth and suck sap, excreting sticky 'honeydew'.", plantsAffected: ["Almost all plants", "especially Roses", "Tomatoes", "Kale"], organicControl: "Strong water spray, insecticidal soap, neem oil, introducing ladybugs or lacewings.", chemicalControl: "Pyrethrins, Acetamiprid, Imidacloprid (use with caution to protect pollinators)." ),
  PestInfo( name: "Spider Mites", type: "Arachnid", description: "Tiny pests causing stippling (yellow dots) on leaves and fine webbing. Thrive in hot, dry conditions.", plantsAffected: ["Tomatoes", "Beans", "Cucumbers", "Houseplants"], organicControl: "Increase humidity, insecticidal soap, neem oil, predatory mites.", chemicalControl: "Specific miticides like Abamectin or Spiromesifen. Many insecticides are ineffective." ),
  PestInfo( name: "Cabbage Worms", type: "Caterpillar", description: "Velvety green larvae of the Cabbage White butterfly. Chew large, irregular holes in leaves of brassica plants.", plantsAffected: ["Cabbage", "Broccoli", "Kale", "Cauliflower", "Brussels Sprouts"], organicControl: "Floating row covers, hand-picking, Bacillus thuringiensis (Bt) spray.", chemicalControl: "Spinosad, Carbaryl, Permethrin." ),
  PestInfo( name: "Tomato Hornworms", type: "Caterpillar", description: "Large green caterpillars with a 'horn' on the tail. Can defoliate a tomato plant overnight.", plantsAffected: ["Tomatoes", "Peppers", "Eggplant", "Potatoes"], organicControl: "Hand-picking (they fluoresce under black light), beneficial wasps (Braconid), Bt spray.", chemicalControl: "Spinosad, Permethrin." ),
  PestInfo( name: "Slugs & Snails", type: "Mollusc", description: "Slimy pests that chew smooth-edged holes in leaves and stems, active at night and in damp conditions.", plantsAffected: ["Hostas", "Lettuce", "Basil", "Strawberries", "Seedlings"], organicControl: "Beer traps, copper tape barriers, diatomaceous earth, iron phosphate baits (e.g., Sluggo).", chemicalControl: "Metaldehyde baits (toxic to pets, use with extreme caution)." ),
  PestInfo( name: "Squash Bugs", type: "Sucking Insect", description: "Grayish-brown, shield-shaped bugs that suck sap from leaves, causing them to wilt, blacken, and die. Adults and nymphs cause damage.", plantsAffected: ["Squash", "Pumpkins", "Cucumbers", "Melons"], organicControl: "Hand-pick adults and crush egg clusters (bronze/brown) on undersides of leaves. Trap under boards overnight. Neem oil on nymphs.", chemicalControl: "Carbaryl, Permethrin. Difficult to control once established." ),
  PestInfo( name: "Whiteflies", type: "Sucking Insect", description: "Tiny, white, moth-like insects that fly up in a cloud when disturbed. Suck sap and cause yellowing leaves.", plantsAffected: ["Tomatoes", "Sweet Potatoes", "Houseplants", "Many vegetables"], organicControl: "Yellow sticky traps, insecticidal soap, neem oil.", chemicalControl: "Pyrethrins, Imidacloprid." ),
  PestInfo( name: "Japanese Beetles", type: "Beetle", description: "Metallic green and copper beetles that skeletonize leaves, eating the tissue between the veins.", plantsAffected: ["Roses", "Grapes", "Beans", "Birch trees", "Many others"], organicControl: "Hand-pick into soapy water in the early morning. Neem oil. Milky spore disease for grubs in lawn. Avoid pheromone traps which attract more beetles.", chemicalControl: "Carbaryl, Permethrin." ),
  PestInfo( name: "Cucumber Beetles (Spotted & Striped)", type: "Beetle", description: "Yellowish-green beetles that chew holes in leaves and flowers, and transmit bacterial wilt disease.", plantsAffected: ["Cucumbers", "Melons", "Squash", "Beans", "Corn"], organicControl: "Floating row covers (remove for pollination), yellow sticky traps, Kaolin clay spray, neem oil.", chemicalControl: "Carbaryl, Permethrin, Bifenthrin." ),
  PestInfo( name: "Flea Beetles", type: "Beetle", description: "Small, dark beetles that jump like fleas when disturbed. Chew numerous small, round 'shot holes' in leaves.", plantsAffected: ["Eggplant", "Radishes", "Broccoli", "Corn", "Potatoes"], organicControl: "Floating row covers, yellow sticky traps, diatomaceous earth, neem oil.", chemicalControl: "Carbaryl, Permethrin." ),
  PestInfo( name: "Codling Moths", type: "Caterpillar", description: "The classic 'worm in the apple'. Larvae tunnel into fruits, causing internal damage and rot.", plantsAffected: ["Apples", "Pears", "Walnuts"], organicControl: "Bagging individual fruits, pheromone traps for monitoring, Kaolin clay, Spinosad, beneficial nematodes.", chemicalControl: "Carbaryl, Malathion, based on precise spray timing." ),
  PestInfo( name: "Thrips", type: "Sucking Insect", description: "Tiny, slender insects that scrape plant surfaces and suck sap, causing stippling, silvery streaks, and deformed growth.", plantsAffected: ["Onions", "Roses", "Gladiolus", "Many vegetables and flowers"], organicControl: "Blue or yellow sticky traps, insecticidal soap, Spinosad, predatory mites.", chemicalControl: "Acetamiprid, Spinetoram." ),
  PestInfo( name: "Scale Insects", type: "Sucking Insect", description: "Immobile insects that look like small bumps on stems and leaves. They suck sap and weaken the plant.", plantsAffected: ["Citrus", "Ferns", "Magnolias", "Many houseplants and woody ornamentals"], organicControl: "Horticultural oil (especially dormant oil), alcohol-dipped cotton swabs for small infestations, predatory insects.", chemicalControl: "Imidacloprid (soil drench), Pyriproxyfen." ),
  PestInfo( name: "Mealybugs", type: "Sucking Insect", description: "Small, oval insects covered in a white, waxy, cottony substance. Found in leaf axils and other protected areas.", plantsAffected: ["Houseplants", "Citrus", "Orchids", "Gardenias"], organicControl: "Alcohol-dipped cotton swabs, insecticidal soap, neem oil, introducing the mealybug destroyer (a type of ladybug).", chemicalControl: "Acetamiprid, Pyrethrins." ),
  PestInfo( name: "Squash Vine Borer", type: "Caterpillar", description: "Larva of a clear-winged moth that bores into the base of squash stems, causing the entire plant to suddenly wilt and die.", plantsAffected: ["Squash (Zucchini, Hubbard)", "Pumpkins"], organicControl: "Floating row covers until flowering. Wrap base of stems in foil. Inject Bt into stems with a syringe. Surgical removal of larva.", chemicalControl: "Difficult. Requires precisely timed application of Permethrin or Bifenthrin at the base of the plant." ),
  PestInfo( name: "Cutworms", type: "Caterpillar", description: "Plump caterpillars that hide in the soil during the day and chew through the stems of young plants at night, cutting them off at the soil line.", plantsAffected: ["Seedlings of almost all vegetables"], organicControl: "Cardboard collars around stems of seedlings. Hand-pick at night with a flashlight. Beneficial nematodes.", chemicalControl: "Carbaryl baits applied to the soil." ),
  PestInfo( name: "Colorado Potato Beetle", type: "Beetle", description: "Yellow-and-black striped adult beetles and reddish, humpbacked larvae that rapidly defoliate plants.", plantsAffected: ["Potatoes", "Eggplant", "Tomatoes"], organicControl: "Hand-picking, heavy mulching, beneficial insects (spined soldier bug), Spinosad, neem oil.", chemicalControl: "Imidacloprid, Esfenvalerate. Resistance is common, so rotate chemicals." ),
  PestInfo( name: "Leafminers", type: "Larva", description: "Larvae of various flies, moths, or beetles that tunnel between the upper and lower surfaces of leaves, creating white, winding trails.", plantsAffected: ["Spinach", "Chard", "Citrus", "Columbine"], organicControl: "Remove and destroy affected leaves. Spinosad is effective. Floating row covers.", chemicalControl: "Systemic insecticides like Imidacloprid." ),
  PestInfo( name: "Earwigs", type: "Insect", description: "Nocturnal insects with pincers on their rear. They chew irregular holes in leaves and flowers and can damage soft fruits.", plantsAffected: ["Dahlias", "Zinnias", "Lettuce", "Corn silks", "Peaches"], organicControl: "Trap in rolled-up, damp newspapers or sections of hose. Diatomaceous earth around plants. Keep area free of debris.", chemicalControl: "Spinosad, Carbaryl baits." ),
  PestInfo( name: "Tarnished Plant Bug", type: "Sucking Insect", description: "Fast-moving, mottled brownish bug that sucks on buds, fruits, and shoot tips, causing distorted growth and 'cat-facing' on fruits.", plantsAffected: ["Strawberries", "Peaches", "Many vegetables and flowers"], organicControl: "Weed control (they overwinter in weeds). Difficult to control organically. Kaolin clay can deter.", chemicalControl: "Malathion, Bifenthrin." ),
  PestInfo( name: "Voles (Meadow Mice)", type: "Rodent", description: "Small rodents that create surface runways in lawns and gardens. They gnaw on tree bark at the base (girdling) and eat plant roots and bulbs.", plantsAffected: ["Fruit trees", "Hostas", "Tulips", "Most garden vegetables"], organicControl: "Hardware cloth collars around tree trunks. Remove mulch/snow from base of trees in winter. Snap traps placed in runways.", chemicalControl: "Zinc phosphide baits (use with extreme caution, placed inside tunnels to protect non-target animals)." ),
  PestInfo( name: "Deer", type: "Mammal", description: "Large herbivores that browse on leaves, stems, buds, and fruits, often causing significant damage overnight.", plantsAffected: ["Hostas", "Daylilies", "Arborvitae", "Fruit trees", "Many vegetables"], organicControl: "Tall, sturdy fencing (8+ feet) is most effective. Repellents (egg-based, predator urine) need frequent reapplication. Motion-activated sprinklers.", chemicalControl: "Not applicable." ),
  PestInfo( name: "Rabbits", type: "Mammal", description: "Gnaw on plants, leaving clean-cut, angled damage on stems. Target young, tender growth.", plantsAffected: ["Beans", "Peas", "Lettuce", "Young woody plants (in winter)"], organicControl: "Fencing (2-3 feet high, buried 6 inches deep). Tree guards around young trees. Repellents (capsaicin, blood meal).", chemicalControl: "Not applicable." ),
  PestInfo( name: "Root-Knot Nematodes", type: "Microscopic Roundworm", description: "Soil-dwelling parasites that invade roots, causing galls or knots. Plants become stunted, yellow, and wilt easily.", plantsAffected: ["Tomatoes", "Okra", "Carrots", "Many other vegetables"], organicControl: "Crop rotation with resistant plants (e.g., marigolds). Soil solarization. Add compost to encourage beneficial fungi that attack nematodes.", chemicalControl: "Nematicides are highly toxic and generally not for home use. Some bio-nematicides are available." ),
  PestInfo( name: "Apple Maggots", type: "Fly Larva", description: "Larvae of a type of fruit fly that tunnel through apples, leaving winding brown trails. Causes fruit to be mushy and drop prematurely.", plantsAffected: ["Apples", "Hawthorns", "Cherries"], organicControl: "Red sphere sticky traps coated with Tanglefoot. Bagging fruits. Kaolin clay spray.", chemicalControl: "Spinosad, Malathion." ),
  PestInfo( name: "Mexican Bean Beetle", type: "Beetle (Ladybug family)", description: "Copper-colored, spotted beetles. Adults and yellow, spiny larvae feed on the undersides of leaves, skeletonizing them.", plantsAffected: ["Beans (all types)"], organicControl: "Hand-picking. Floating row covers. Spinosad, neem oil. Beneficial insects (spined soldier bug).", chemicalControl: "Carbaryl, Acetamiprid." ),
  PestInfo( name: "Peach Tree Borer", type: "Caterpillar", description: "Larva of a clear-winged moth that bores into the trunk of stone fruit trees near the soil line, causing gummy ooze (gummosis).", plantsAffected: ["Peaches", "Plums", "Cherries", "Apricots"], organicControl: "Pheromone traps to disrupt mating. Beneficial nematodes applied to soil. Manually kill larvae with a wire.", chemicalControl: "Permethrin sprayed on the lower trunk, timed to moth emergence." ),
  PestInfo( name: "Plum Curculio", type: "Beetle (Weevil)", description: "A small weevil that damages developing fruit by feeding and laying eggs, leaving a characteristic crescent-shaped scar.", plantsAffected: ["Plums", "Peaches", "Apples", "Cherries"], organicControl: "Spread a tarp and shake branches in the morning to dislodge them. Kaolin clay spray. Surround-killing traps.", chemicalControl: "Pyrethroids (e.g., Esfenvalerate), Phosmet." ),
  PestInfo( name: "Fire Ants", type: "Ant", description: "Aggressive ants that build visible mounds and deliver a painful, burning sting. They can damage seedlings, fruits, and electrical equipment.", plantsAffected: ["Okra", "Potatoes", "Citrus", "Seedlings"], organicControl: "Pouring boiling water on mound (kills surrounding vegetation). Spinosad-based baits. Beneficial nematodes.", chemicalControl: "Granular baits containing Hydramethylnon or Fipronil spread around mounds." ),
  PestInfo( name: "Wireworms", type: "Beetle Larva", description: "Slender, hard-bodied larvae of click beetles. They live in the soil for years, tunneling into seeds, roots, and tubers.", plantsAffected: ["Potatoes", "Carrots", "Corn seed", "Sweet Potatoes"], organicControl: "Crop rotation. Trapping with potato pieces skewered on sticks. Beneficial nematodes. Avoid planting susceptible crops in newly tilled sod.", chemicalControl: "Soil-applied insecticides containing Bifenthrin." ),
  PestInfo( name: "Gophers", type: "Rodent", description: "Burrowing rodents that create extensive tunnel systems and mounds of dirt. They feed on plant roots from below, often killing plants overnight.", plantsAffected: ["Fruit trees", "Root vegetables", "Bulbs", "Most garden plants"], organicControl: "Gopher traps (e.g., Macabee, Cinch). Planting in wire gopher baskets. Flooding tunnels.", chemicalControl: "Strychnine-laced grain baits (use with extreme caution, placed directly in active tunnels)." ),
];

// --- 4. DISEASE DATA ---
class DiseaseInfo {
  final String name; final String type; final String symptoms; final List<String> plantsAffected; final String prevention; final String treatment;
  DiseaseInfo({ required this.name, required this.type, required this.symptoms, required this.plantsAffected, required this.prevention, required this.treatment });
}
final List<DiseaseInfo> diseases = [
  DiseaseInfo( name: "Powdery Mildew", type: "Fungal", symptoms: "White, powdery patches on leaves, stems, and flowers. Can cause leaf yellowing and distortion.", plantsAffected: ["Squash", "Cucumbers", "Roses", "Zinnias", "Phlox"], prevention: "Good air circulation (proper spacing), planting in sun, choosing resistant varieties, avoid overhead watering.", treatment: "Neem oil, horticultural oil, potassium bicarbonate sprays, sulfur fungicides. A milk spray (1 part milk to 9 parts water) can work." ),
  DiseaseInfo( name: "Downy Mildew", type: "Oomycete (Water Mold)", symptoms: "Yellow spots on upper leaf surfaces, with white or purplish fuzzy growth on the undersides. Thrives in cool, wet weather.", plantsAffected: ["Grapes", "Cucurbits", "Basil", "Impatiens"], prevention: "Same as Powdery Mildew. Avoid working with plants when wet.", treatment: "Difficult to treat. Copper-based fungicides can be preventative or slow the spread. Remove infected material." ),
  DiseaseInfo( name: "Early Blight", type: "Fungal", symptoms: "Dark spots with concentric rings ('target' or 'bull's-eye' pattern) on lower leaves. Leaves yellow and drop. Can cause stem and fruit lesions.", plantsAffected: ["Tomatoes", "Potatoes"], prevention: "Crop rotation (3+ years), mulch to prevent soil splash, stake plants, keep foliage dry, good sanitation (clean up debris).", treatment: "Remove infected lower leaves. Apply copper fungicides or chlorothalonil." ),
  DiseaseInfo( name: "Late Blight", type: "Oomycete (Water Mold)", symptoms: "Large, water-soaked, greasy-looking gray-green spots on leaves that turn brown/black. White fuzzy growth on leaf undersides in high humidity. Spreads extremely rapidly.", plantsAffected: ["Tomatoes", "Potatoes"], prevention: "Use certified disease-free seed potatoes. Good air circulation. Avoid overhead watering. Monitor for outbreaks in your region.", treatment: "Very difficult to control. Remove and destroy infected plants immediately. Preventative sprays with copper or chlorothalonil are key." ),
  DiseaseInfo( name: "Blossom End Rot", type: "Physiological/Nutrient Deficiency", symptoms: "A dark, sunken, leathery spot on the blossom end of fruits.", plantsAffected: ["Tomatoes", "Peppers", "Eggplant", "Squash"], prevention: "Maintain consistent soil moisture (mulch helps). Avoid inconsistent watering. Ensure adequate soil calcium; add lime or crushed eggshells before planting if needed.", treatment: "Cannot be reversed on affected fruit. Correct watering and apply a fast-acting calcium spray (calcium nitrate) for new fruit." ),
  DiseaseInfo( name: "Black Spot", type: "Fungal", symptoms: "Black spots with fringed or feathery margins on leaves, usually with a yellow halo. Leaves turn yellow and drop prematurely.", plantsAffected: ["Roses"], prevention: "Excellent sanitation (clean up all fallen leaves). Water soil, not leaves. Good air circulation. Plant resistant varieties.", treatment: "Regular preventative spraying with fungicides like chlorothalonil, myclobutanil, or copper." ),
  DiseaseInfo( name: "Rust", type: "Fungal", symptoms: "Small, raised pustules on the undersides of leaves, typically orange, yellow, or reddish-brown. Powdery spores rub off easily.", plantsAffected: ["Beans", "Hollyhocks", "Daylilies", "Mint", "Geraniums"], prevention: "Good air circulation, avoid wet foliage, clean up plant debris in fall.", treatment: "Remove infected leaves. Apply sulfur or copper-based fungicides." ),
  DiseaseInfo( name: "Verticillium Wilt", type: "Fungal (Soil-borne)", symptoms: "Yellowing and wilting of leaves on one side of a plant or branch. Symptoms progress up the plant. Cutting the stem may reveal brown streaks.", plantsAffected: ["Tomatoes", "Strawberries", "Maples", "Eggplant", "Many others"], prevention: "Plant resistant varieties (labeled 'V'). Crop rotation. Soil solarization. Excellent sanitation.", treatment: "No cure. Remove and destroy infected plants. Do not plant susceptible species in that location for many years." ),
  DiseaseInfo( name: "Fusarium Wilt", type: "Fungal (Soil-borne)", symptoms: "Similar to Verticillium Wilt, but often affects the entire plant at once. Yellowing of lower leaves, stunting, wilting, and plant death.", plantsAffected: ["Tomatoes", "Melons", "Peas", "Asparagus"], prevention: "Plant resistant varieties (labeled 'F'). Raise soil pH to 6.5-7.0. Crop rotation. Good sanitation.", treatment: "No cure. Remove and destroy infected plants. Do not replant susceptible species." ),
  DiseaseInfo( name: "Fire Blight", type: "Bacterial", symptoms: "Blossoms and shoots suddenly wilt and turn black, looking as if scorched by fire. A characteristic 'shepherd's crook' bend appears on affected shoot tips.", plantsAffected: ["Apples", "Pears", "Quince", "Crabapples"], prevention: "Plant resistant varieties. Avoid high-nitrogen fertilizer which encourages susceptible new growth. Prune out infected branches in dry weather.", treatment: "Prune infected branches at least 12 inches below visible damage, sterilizing pruners between cuts with 10% bleach solution. Preventative copper sprays at bud break." ),
  DiseaseInfo( name: "Bacterial Leaf Spot", type: "Bacterial", symptoms: "Small, water-soaked spots on leaves that may become angular and turn brown or black. Spots may fall out, creating a 'shot hole' effect.", plantsAffected: ["Peppers", "Lettuce", "Prunus species (cherries, plums)"], prevention: "Use disease-free seed. Avoid overhead watering. Mulch to prevent splash. Crop rotation.", treatment: "Difficult to treat. Copper-based bactericides can slow the spread if applied early." ),
  DiseaseInfo( name: "Anthracnose", type: "Fungal", symptoms: "Dark, sunken spots on leaves, stems, or fruit. On leaves, it can cause spotting and blight. On fruits like tomatoes, it causes sunken, circular spots.", plantsAffected: ["Tomatoes", "Beans", "Cucurbits", "Dogwood and Sycamore trees"], prevention: "Use disease-free seed. Crop rotation. Good sanitation (clean up debris). Promote air circulation.", treatment: "Remove infected parts. Apply copper-based fungicides or chlorothalonil." ),
  DiseaseInfo( name: "Septoria Leaf Spot", type: "Fungal", symptoms: "Many small, circular spots on leaves with dark brown margins and tan or gray centers. Black specks (fruiting bodies) may be visible in the center of spots.", plantsAffected: ["Tomatoes", "Parsley", "Many others"], prevention: "Similar to Early Blight: rotation, mulch, stake plants, avoid wet foliage.", treatment: "Remove lower infected leaves. Apply copper fungicides or chlorothalonil." ),
  DiseaseInfo( name: "Clubroot", type: "Slime Mold", symptoms: "Plants are stunted, yellowed, and wilt on hot days. Roots are swollen, club-shaped, and deformed.", plantsAffected: ["Cabbage family (Broccoli, Cauliflower, Radishes, etc.)"], prevention: "Long crop rotation (7+ years). Raise soil pH to 7.2 or higher with lime. Ensure good drainage. Buy certified disease-free transplants.", treatment: "No cure. Remove and destroy infected plants. Spores persist in soil for many years." ),
  DiseaseInfo( name: "Cedar-Apple Rust", type: "Fungal", symptoms: "On apples: bright yellow-orange spots on leaves and fruit. On cedar/juniper hosts: gelatinous, orange, horn-like galls in spring.", plantsAffected: ["Apples", "Crabapples", "Eastern Red Cedar", "Junipers"], prevention: "Remove the alternate host (cedar/juniper) within a several-hundred-yard radius, or prune galls from cedars. Plant resistant apple varieties.", treatment: "Apply preventative fungicides (Myclobutanil) to apple trees from pink bud stage through early summer." ),
  DiseaseInfo( name: "Botrytis Blight (Gray Mold)", type: "Fungal", symptoms: "A fuzzy gray or brown mold covering flowers, fruits, and stems, especially in cool, damp conditions. Causes rotting and collapse of tissue.", plantsAffected: ["Strawberries", "Grapes", "Peonies", "Geraniums", "Tomatoes"], prevention: "Improve air circulation. Water in the morning so plants dry quickly. Remove fading flowers and ripe fruit promptly. Keep garden clean.", treatment: "Remove and destroy all infected plant parts. Fungicides may be needed in persistent cases." ),
  DiseaseInfo( name: "Sooty Mold", type: "Fungal", symptoms: "A black, powdery coating on leaves and stems. The fungus grows on the sticky 'honeydew' excreted by sucking insects.", plantsAffected: ["Any plant infested with aphids, scale, mealybugs, or whiteflies."], prevention: "Control the primary pest infestation (aphids, scale, etc.).", treatment: "Control the pests. The mold itself is not parasitic but blocks light. It can be gently washed off with a soapy water solution." ),
  DiseaseInfo( name: "Damping-Off", type: "Fungal (Soil-borne)", symptoms: "Seedlings fail to emerge, or they emerge and then rot at the soil line, toppling over and dying.", plantsAffected: ["All types of seedlings"], prevention: "Use sterile seed-starting mix and clean containers. Provide good air circulation (a small fan). Avoid overwatering. Ensure adequate light.", treatment: "No cure for affected seedlings. Remove them to prevent spread. A light dusting of cinnamon on the soil surface has some anti-fungal properties." ),
  DiseaseInfo( name: "Mosaic Virus (e.g., Tobacco, Cucumber)", type: "Viral", symptoms: "Mottled light green and yellow patterns on leaves (mosaic). Leaves may be distorted, curled, or stunted. Reduced plant vigor and yield.", plantsAffected: ["Tomatoes", "Peppers", "Cucumbers", "Tobacco", "Many others"], prevention: "Control aphid populations which transmit the virus. Use resistant varieties. Do not handle plants after using tobacco products. Sanitize tools.", treatment: "No cure. Remove and destroy infected plants to prevent spread." ),
  DiseaseInfo( name: "Aster Yellows", type: "Phytoplasma", symptoms: "Yellowing of leaves (chlorosis), stunted growth, and bizarre deformities like green, leafy flowers (phyllody).", plantsAffected: ["Asters", "Coneflowers", "Carrots", "Lettuce", "Celery"], prevention: "Control leafhoppers, which transmit the disease. Remove and destroy infected plants immediately. Control weeds where leafhoppers may live.", treatment: "No cure. Plant removal is the only option." ),
  DiseaseInfo( name: "Gummosis", type: "Symptom (multiple causes)", symptoms: "Oozing of amber-colored sap or gum from the bark of woody plants.", plantsAffected: ["Stone fruit trees (Peaches, Cherries, Plums)"], prevention: "Caused by various factors including insects (borers), canker diseases, or physical injury. Prevent injury, control borers, maintain tree health.", treatment: "Identify and address the underlying cause. Carefully remove dead tissue from cankers during dry weather." ),
  DiseaseInfo( name: "Scab", type: "Fungal (Apple) or Bacterial (Potato)", symptoms: "On apples: olive-drab spots on leaves and fruit that become corky and brown. On potatoes: rough, corky, scabby patches on the skin.", plantsAffected: ["Apples", "Crabapples", "Potatoes"], prevention: "Apple: Plant resistant varieties, clean up fallen leaves. Potato: Use certified seed, maintain acidic soil (pH 5.0-5.2), ensure consistent moisture.", treatment: "Apple: Preventative fungicide sprays. Potato: No treatment, but potatoes are still edible if peeled." ),
  DiseaseInfo( name: "Black Knot", type: "Fungal", symptoms: "Hard, black, swollen galls that encircle branches and twigs.", plantsAffected: ["Plums", "Cherries"], prevention: "Plant resistant varieties. Prune out galls during winter dormancy, cutting several inches below the gall.", treatment: "A strict pruning regimen is the primary control. Fungicide sprays during early spring can help prevent new infections." ),
  DiseaseInfo( name: "Peach Leaf Curl", type: "Fungal", symptoms: "In spring, new leaves become thickened, puckered, reddish, and severely distorted before turning yellow/brown and dropping.", plantsAffected: ["Peaches", "Nectarines"], prevention: "Plant resistant varieties. A single, thorough dormant spray of fungicide (copper or chlorothalonil) in late fall after leaf drop or in late winter before buds swell is critical.", treatment: "Once symptoms appear on leaves, it is too late to treat for the current season. Focus on prevention for next year." ),
  DiseaseInfo( name: "Phytophthora Root Rot", type: "Oomycete (Water Mold)", symptoms: "Poor growth, leaf yellowing, wilting, and eventual plant death. Roots are dark, soft, and rotten. Often occurs in poorly drained or overwatered soil.", plantsAffected: ["Azaleas", "Rhododendrons", "Fruit trees", "Many ornamentals"], prevention: "Improve soil drainage (use raised beds). Avoid overwatering. Plant high on the root ball.", treatment: "Very difficult. Some soil drench fungicides can help but improving drainage is key." ),
  DiseaseInfo( name: "Clematis Wilt", type: "Fungal", symptoms: "Sudden collapse, wilting, and blackening of a vine or the entire plant, even when the soil is moist.", plantsAffected: ["Clematis (especially large-flowered hybrids)"], prevention: "Plant the crown 2-3 inches deeper than the soil line to encourage new shoots from below ground if the top is affected. Mulch to keep roots cool.", treatment: "Cut affected stems back to healthy tissue or ground level. The plant may regrow from the base." ),
  DiseaseInfo( name: "Iris Leaf Spot", type: "Fungal", symptoms: "Small, yellowish spots on leaves that enlarge and develop a grayish center with a dark red-brown border.", plantsAffected: ["Iris"], prevention: "Good sanitation is key: remove and destroy all infected leaves and debris in the fall. Ensure good air circulation.", treatment: "Fungicide sprays can be used preventatively in spring." ),
  DiseaseInfo( name: "Impatiens Necrotic Spot Virus (INSV)", type: "Viral", symptoms: "Stunting, ring spots, stem cankers, and necrotic (dead) spots on leaves. Symptoms vary widely.", plantsAffected: ["Impatiens", "Tomatoes", "Peppers", "Lettuce", "Many others"], prevention: "Control thrips, which are the primary vector. Remove infected plants and weeds.", treatment: "No cure. Remove and destroy infected plants." ),
  DiseaseInfo( name: "Hosta Virus X (HVX)", type: "Viral", symptoms: "Mottled or mosaic-like discoloration ('ink bleed') along leaf veins, puckering, and leaf collapse.", plantsAffected: ["Hostas"], prevention: "Buy certified virus-free plants. Sanitize tools (especially with a 10% bleach solution) between each hosta plant when dividing or cutting leaves.", treatment: "No cure. Infected plants must be dug up and destroyed." ),
  DiseaseInfo( name: "Bacterial Wilt", type: "Bacterial", symptoms: "Plants wilt rapidly, often during the heat of the day, while the leaves remain green. Cutting a stem and placing it in water may show a milky white bacterial slime.", plantsAffected: ["Cucumbers", "Melons", "Squash"], prevention: "Control cucumber beetles, which transmit the disease. Plant resistant varieties.", treatment: "No cure. Remove infected plants immediately to reduce the source for cucumber beetles to spread it further." ),
  DiseaseInfo( name: "Crown Gall", type: "Bacterial", symptoms: "Large, woody, tumor-like galls on the plant's crown (where stem meets roots) or on roots and stems.", plantsAffected: ["Roses", "Fruit trees", "Grapes", "Many woody ornamentals"], prevention: "Inspect new plants for galls before planting. Avoid wounding plants near the soil line. Use certified disease-free stock.", treatment: "No chemical cure. Infected plants should be removed and destroyed. Do not replant susceptible species in the same spot." ),
];


// --- 5. UI SCREEN WIDGET ---

class FarmDatabaseScreen extends StatefulWidget {
  const FarmDatabaseScreen({super.key});
  @override
  State<FarmDatabaseScreen> createState() => _FarmDatabaseScreenState();
}

class _FarmDatabaseScreenState extends State<FarmDatabaseScreen> {
  final TextEditingController _searchController = TextEditingController();
  late List<PlantGuide> _filteredPlants;
  late List<FertilizerInfo> _filteredFertilizers;
  late List<PestInfo> _filteredPests;
  late List<DiseaseInfo> _filteredDiseases;

  @override
  void initState() {
    super.initState();
    _filteredPlants = List.from(plantGuides);
    _filteredFertilizers = List.from(fertilizers);
    _filteredPests = List.from(pests);
    _filteredDiseases = List.from(diseases);
    _searchController.addListener(_filterLists);
  }

  @override
  void dispose() {
    _searchController.removeListener(_filterLists);
    _searchController.dispose();
    super.dispose();
  }

  void _filterLists() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredPlants = plantGuides.where((p) => p.name.toLowerCase().contains(query)).toList();
      _filteredFertilizers = fertilizers.where((f) => f.name.toLowerCase().contains(query)).toList();
      _filteredPests = pests.where((p) => p.name.toLowerCase().contains(query)).toList();
      _filteredDiseases = diseases.where((d) => d.name.toLowerCase().contains(query)).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 4,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Garden Companion'),
          bottom: const TabBar(
            isScrollable: true,
            tabs: [
              Tab(icon: Icon(Icons.local_florist_outlined), text: 'Plants'),
              Tab(icon: Icon(Icons.science_outlined), text: 'Fertilizers'),
              Tab(icon: Icon(Icons.bug_report_outlined), text: 'Pests'),
              Tab(icon: Icon(Icons.healing_outlined), text: 'Diseases'),
            ],
          ),
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                controller: _searchController,
                decoration: InputDecoration(
                  labelText: 'Search by name...',
                  prefixIcon: const Icon(Icons.search),
                  suffixIcon: _searchController.text.isNotEmpty ? IconButton(icon: const Icon(Icons.clear), onPressed: _searchController.clear) : null,
                ),
              ),
            ),
            Expanded(
              child: TabBarView(
                children: [_buildPlantList(), _buildFertilizerList(), _buildPestList(), _buildDiseaseList()],
              ),
            ),
          ],
        ),
      ),
    );
  }
  
  // --- LIST BUILDER METHODS ---

  Widget _buildPlantList() {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      itemCount: _filteredPlants.length,
      itemBuilder: (context, index) {
        final plant = _filteredPlants[index];
        return Card(
          child: ExpansionTile(
            leading: _buildCategoryAvatar(icon: Icons.eco, bgColor: const Color(0xFFE8F5E9), iconColor: const Color(0xFF388E3C)),
            title: Text(plant.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text("Matures in ~${plant.growthDurationDays} days"),
            children: [_buildExpansionContent([
                _buildInfoRow(icon: Icons.calendar_today_outlined, title: 'Planting Guide', content: plant.plantingGuide),
                _buildInfoRow(icon: Icons.water_drop_outlined, title: 'Moisture', content: plant.moistureInfo),
                _buildInfoRow(icon: Icons.sync_alt, title: 'Rotation', content: plant.rotationInfo),
                _buildInfoRow(icon: Icons.grass_outlined, title: 'Soil Effect', content: plant.soilEnrichmentEffect),
                _buildInfoRow(icon: Icons.lightbulb_outline, title: 'Yield Tips', content: plant.yieldOptimizationTips),
                _buildInfoRow(icon: Icons.favorite_border, title: 'Good Companions', content: plant.goodCompanions.join(', ')),
                _buildInfoRow(icon: Icons.thumb_down_outlined, title: 'Bad Companions', content: plant.badCompanions.join(', ')),
                _buildInfoRow(icon: Icons.fast_forward_outlined, title: 'Next Cycle', content: plant.nextCycleRecommendations.join(', ')),
            ])],
          ),
        );
      },
    );
  }

  Widget _buildFertilizerList() {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      itemCount: _filteredFertilizers.length,
      itemBuilder: (context, index) {
        final f = _filteredFertilizers[index];
        return Card(
          child: ExpansionTile(
            leading: _buildCategoryAvatar(icon: Icons.science_outlined, bgColor: const Color(0xFFEFEBE9), iconColor: const Color(0xFF6D4C41)),
            title: Text(f.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(f.npkRatio),
            children: [_buildExpansionContent([
                _buildInfoRow(icon: Icons.category_outlined, title: 'Type', content: f.type),
                _buildInfoRow(icon: Icons.article_outlined, title: 'Description', content: f.description),
                _buildInfoRow(icon: Icons.biotech_outlined, title: 'Application', content: f.application),
            ])],
          ),
        );
      },
    );
  }

  Widget _buildPestList() {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      itemCount: _filteredPests.length,
      itemBuilder: (context, index) {
        final p = _filteredPests[index];
        return Card(
          child: ExpansionTile(
            leading: _buildCategoryAvatar(icon: Icons.bug_report, bgColor: const Color(0xFFFFEBEE), iconColor: const Color(0xFFC62828)),
            title: Text(p.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(p.type),
            children: [_buildExpansionContent([
                _buildInfoRow(icon: Icons.description_outlined, title: 'Description', content: p.description),
                _buildInfoRow(icon: Icons.warning_amber_rounded, title: 'Affected Plants', content: p.plantsAffected.join(', ')),
                _buildInfoRow(icon: Icons.eco_outlined, title: 'Organic Control', content: p.organicControl),
                _buildInfoRow(icon: Icons.dangerous_outlined, title: 'Chemical Control', content: p.chemicalControl),
            ])],
          ),
        );
      },
    );
  }

  Widget _buildDiseaseList() {
    return ListView.builder(
      padding: const EdgeInsets.only(bottom: 16.0, top: 8.0),
      itemCount: _filteredDiseases.length,
      itemBuilder: (context, index) {
        final d = _filteredDiseases[index];
        return Card(
          child: ExpansionTile(
            leading: _buildCategoryAvatar(icon: Icons.local_hospital_outlined, bgColor: const Color(0xFFEDE7F6), iconColor: const Color(0xFF5E35B1)),
            title: Text(d.name, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(d.type),
            children: [_buildExpansionContent([
                _buildInfoRow(icon: Icons.visibility_outlined, title: 'Symptoms', content: d.symptoms),
                _buildInfoRow(icon: Icons.warning_amber_rounded, title: 'Affected Plants', content: d.plantsAffected.join(', ')),
                _buildInfoRow(icon: Icons.health_and_safety_outlined, title: 'Prevention', content: d.prevention),
                _buildInfoRow(icon: Icons.healing_outlined, title: 'Treatment', content: d.treatment),
            ])],
          ),
        );
      },
    );
  }
  
  // --- HELPER WIDGETS FOR STYLING ---

  Widget _buildCategoryAvatar({required IconData icon, required Color bgColor, required Color iconColor}) {
    return CircleAvatar(backgroundColor: bgColor, child: Icon(icon, color: iconColor, size: 22));
  }

  Widget _buildExpansionContent(List<Widget> children) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: Column(children: children),
    );
  }

  Widget _buildInfoRow({required IconData icon, required String title, required String content}) {
    if (content.isEmpty || content == '[]') return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.grey.shade600, size: 20),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15, color: Color(0xFF333333)),
                ),
                const SizedBox(height: 3),
                Text(
                  content,
                  style: TextStyle(fontSize: 14.5, color: Colors.grey.shade700, height: 1.4),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
