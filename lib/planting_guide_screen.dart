import 'package:flutter/material.dart';


class PlantGuide {
  /// The common or widely recognized name of the plant.
  final String name;

  /// Detailed instructions and environmental parameters for planting this specific plant.
  final String plantingGuide;

  /// Information pertaining to optimal crop rotation practices for this plant,
  /// aiming to maintain soil health and mitigate pest/disease accumulation.
  final String rotationInfo;

  /// Specific guidelines regarding the ideal soil moisture conditions for the plant's growth.
  final String moistureInfo;

  /// A list of other plant species that exhibit synergistic growth when planted in proximity.
  final List<String> goodCompanions;

  /// A list of plant species that are detrimental to the growth of this plant when co-located.
  final List<String> badCompanions;

  /// Recommendations for plant species suitable for cultivation in the subsequent growing cycle,
  /// optimizing soil nutrient utilization and preventing monoculture issues.
  final List<String> nextCycleRecommendations;

  /// A description of the influence this plant exerts on soil composition and fertility.
  final String soilEnrichmentEffect;

  /// The typical duration, in days, from planting to maturity or harvest readiness.
  final int growthDurationDays;

  /// Scientifically-backed recommendations and methodologies for maximizing the yield
  /// of this particular plant.
  final String yieldOptimizationTips;

  /// Constructs an instance of [PlantGuide].
  ///
  /// @param name The common name of the plant.
  /// @param plantingGuide Comprehensive planting instructions.
  /// @param rotationInfo Data on ideal crop rotation.
  /// @param moistureInfo Information on optimal soil moisture.
  /// @param goodCompanions A list of beneficial companion plants.
  /// @param badCompanions A list of detrimental companion plants.
  /// @param nextCycleRecommendations A list of plants for subsequent cultivation cycles.
  /// @param soilEnrichmentEffect The plant's impact on soil.
  /// @param growthDurationDays The duration of the growth cycle in days.
  /// @param yieldOptimizationTips Strategies for maximizing yield.
  PlantGuide({
    required this.name,
    required this.plantingGuide,
    required this.rotationInfo,
    required this.moistureInfo,
    required this.goodCompanions,
    required this.badCompanions,
    required this.nextCycleRecommendations,
    required this.soilEnrichmentEffect,
    required this.growthDurationDays,
    required this.yieldOptimizationTips,
  });
}

/// A static collection of pre-defined [PlantGuide] entries, enriched with
/// scientific and horticultural data for demonstration and application within the system.
final List<PlantGuide> plantGuides = [
  PlantGuide(
    name: "Alfalfa Sprouts",
    plantingGuide: "Sow in early spring in cool weather (45°F-75°F). Ideal water: keep soil consistently moist.",
    rotationInfo: "Rotate with non-leguminous crops to reduce root disease buildup.",
    moistureInfo: "Moist, well-draining soil is recommended. Do not overwater to avoid root rot.",
    goodCompanions: ["Corn", "Cotton", "Potatoes"],
    badCompanions: ["Onions", "Garlic"],
    nextCycleRecommendations: ["Corn", "Wheat", "Kale"],
    soilEnrichmentEffect: "Nitrogen-fixing, improves soil fertility and structure",
    growthDurationDays: 60,
    yieldOptimizationTips: "Plant after root vegetables to take advantage of deep-tilled soil. Inoculate seeds with rhizobium bacteria to maximize nitrogen fixation.",
  ),
  PlantGuide(
    name: "Almonds",
    plantingGuide: "Plant in late winter/early spring. Ideal soil temperature around 60°F-70°F.",
    rotationInfo: "Almond orchards benefit from rotation with cover crops to improve soil structure.",
    moistureInfo: "Requires moderate watering; avoid soggy conditions for optimal growth.",
    goodCompanions: ["Lavender", "Rosemary"],
    badCompanions: ["Walnuts"],
    nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"],
    soilEnrichmentEffect: "Deep roots help prevent erosion and improve soil structure",
    growthDurationDays: 240,
    yieldOptimizationTips: "Introduce beneficial insects by planting flowering plants nearby. Use composted manure in fall to boost next season's yield.",
  ),
  PlantGuide(
    name: "Aloe Vera",
    plantingGuide: "Best grown in warm climates; plant in well-drained, sandy soil.",
    rotationInfo: "Being a succulent, it is usually not rotated with high-water-demand crops.",
    moistureInfo: "Low water needs; water sparingly to avoid root rot.",
    goodCompanions: ["Cacti", "Succulents"],
    badCompanions: ["High-moisture plants"],
    nextCycleRecommendations: ["Ornamental grasses", "Drought-tolerant herbs"],
    soilEnrichmentEffect: "Minimal impact on soil nutrients",
    growthDurationDays: 365,
    yieldOptimizationTips: "Add sand to improve drainage. Apply cactus/succulent fertilizer at 1/4 strength twice yearly for optimal growth.",
  ),
  PlantGuide(
    name: "Apples",
    plantingGuide: "Plant in early spring or fall. Soil should be well-drained; ideal temperature 40°F-75°F.",
    rotationInfo: "Orchard rotation involves leaving trees in place; inter-cropping with cover crops can improve soil.",
    moistureInfo: "Soil should be kept evenly moist; avoid waterlogged conditions.",
    goodCompanions: ["Chives", "Garlic", "Nasturtiums"],
    badCompanions: ["Potatoes", "Walnut"],
    nextCycleRecommendations: ["Legume cover crops", "Comfrey", "White clover"],
    soilEnrichmentEffect: "Can deplete soil of certain nutrients over time if not managed",
    growthDurationDays: 180,
    yieldOptimizationTips: "Plant pollinator-attracting flowers nearby. Apply compost tea during fruit set to increase fruit size and quality.",
  ),
  PlantGuide(
    name: "Apricots",
    plantingGuide: "Plant in early spring. Soil temperature around 55°F-70°F is ideal.",
    rotationInfo: "Rotate with nitrogen-fixing cover crops to help maintain soil fertility.",
    moistureInfo: "Requires moderate moisture with good drainage.",
    goodCompanions: ["Basil", "Marigolds"],
    badCompanions: ["Tomatoes", "Potatoes"],
    nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"],
    soilEnrichmentEffect: "Moderate nutrient depletion, especially potassium",
    growthDurationDays: 150,
    yieldOptimizationTips: "Apply potassium-rich compost before flowering. Thin fruits early to improve size and quality.",
  ),
  PlantGuide(
    name: "Arugula",
    plantingGuide: "Sow in early spring or fall. Ideal soil temp: 45°F-70°F.",
    rotationInfo: "Part of the leafy greens family; rotate with root crops or legumes.",
    moistureInfo: "Keep soil evenly moist but not waterlogged.",
    goodCompanions: ["Carrots", "Lettuce", "Cucumbers"],
    badCompanions: ["Strawberries"],
    nextCycleRecommendations: ["Root vegetables", "Beans", "Peas"],
    soilEnrichmentEffect: "Light feeder with minimal soil impact",
    growthDurationDays: 40,
    yieldOptimizationTips: "Succession plant every 2-3 weeks for continuous harvest. Apply liquid seaweed fertilizer for better leaf production.",
  ),
  PlantGuide(
    name: "Horseradish",
    plantingGuide: "Plant in early spring in deep, fertile, well-drained soil.",
    rotationInfo: "Rotate with other root crops to reduce disease risks.",
    moistureInfo: "Ensure consistent moisture during the growing season.",
    goodCompanions: ["Potatoes", "Sweet Potatoes"],
    badCompanions: ["Mustard", "Broccoli"],
    nextCycleRecommendations: ["Leafy greens", "Corn", "Squash"],
    soilEnrichmentEffect: "Loosens soil through deep root growth",
    growthDurationDays: 150,
    yieldOptimizationTips: "Plant after legumes to benefit from residual nitrogen. Harvest after first frost for strongest flavor.",
  ),
  PlantGuide(
    name: "Kale",
    plantingGuide: "Sow in early spring or late summer in cool weather with rich soil.",
    rotationInfo: "Rotate with legumes or root crops to prevent nutrient depletion.",
    moistureInfo: "Maintain even moisture for optimal growth.",
    goodCompanions: ["Beets", "Celery", "Herbs"],
    badCompanions: ["Strawberries", "Tomatoes"],
    nextCycleRecommendations: ["Root vegetables", "Legumes", "Cucurbits"],
    soilEnrichmentEffect: "Heavy feeder that depletes nitrogen",
    growthDurationDays: 60,
    yieldOptimizationTips: "Plant after legumes to benefit from nitrogen fixation. Side-dress with compost mid-season for extended harvests.",
  ),
  PlantGuide(
    name: "Lavender",
    plantingGuide: "Plant in full sun in well-drained, slightly alkaline soil. Best in mild climates.",
    rotationInfo: "Typically not rotated with food crops; maintain as part of herb gardens.",
    moistureInfo: "Low water needs – allow soil to dry out between waterings.",
    goodCompanions: ["Rosemary", "Sage", "Thyme"],
    badCompanions: ["High-moisture plants"],
    nextCycleRecommendations: ["Other Mediterranean herbs", "Drought-tolerant flowering plants"],
    soilEnrichmentEffect: "Minimal soil impact, adds organic matter when pruned",
    growthDurationDays: 200,
    yieldOptimizationTips: "Add crushed eggshells or lime to increase soil pH. Prune after flowering to promote bushier growth.",
  ),
  PlantGuide(
    name: "Tomato",
    plantingGuide: "Plant after frost in warm soil with full sun; stake or cage for support.",
    rotationInfo: "Rotate with legumes to reduce soil-borne diseases.",
    moistureInfo: "Consistent moisture is essential, especially during fruiting.",
    goodCompanions: ["Basil", "Carrots", "Onions", "Marigolds"],
    badCompanions: ["Potatoes", "Corn", "Fennel"],
    nextCycleRecommendations: ["Legumes", "Leafy greens", "Root vegetables"],
    soilEnrichmentEffect: "Heavy feeder that depletes soil nutrients",
    growthDurationDays: 80,
    yieldOptimizationTips: "Plant in soil where legumes grew previously. Apply calcium at planting time to prevent blossom end rot.",
  ),
   PlantGuide(
    name: "Asparagus",
    plantingGuide: "Plant in early spring as soon as soil can be worked. Ideal soil temperature around 50°F-65°F.",
    rotationInfo: "Long-lived perennial, often grown separately from annual rotations.",
    moistureInfo: "Moderate water needs; well-draining soil is essential.",
    goodCompanions: ["Tomatoes", "Basil", "Parsley"],
    badCompanions: ["Onions", "Garlic", "Potatoes"],
    nextCycleRecommendations: ["Beans", "Peas", "Cover crops"],
    soilEnrichmentEffect: "Deep roots help break up compacted soil",
    growthDurationDays: 730, // Takes 2+ years to establish for harvesting
    yieldOptimizationTips: "Add composted manure before planting. Mulch heavily to suppress weeds and retain moisture.",
  ),
  PlantGuide(
    name: "Avocados",
    plantingGuide: "Plant in spring after danger of frost in warm, sunny locations. Ideal temperature 60°F-85°F.",
    rotationInfo: "Permanent tree crop, no rotation necessary.",
    moistureInfo: "Regular deep watering, allowing soil to dry slightly between waterings.",
    goodCompanions: ["Mint", "Lemon Balm", "Nasturtiums"],
    badCompanions: ["Laurel"],
    nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"],
    soilEnrichmentEffect: "Leaf drop adds organic matter to soil",
    growthDurationDays: 1825, // 5+ years to first substantial harvest
    yieldOptimizationTips: "Plant two different varieties for better pollination. Mulch heavily with wood chips to retain moisture.",
  ),
  PlantGuide(
    name: "Bananas",
    plantingGuide: "Plant in spring in warm climates. Soil temperature should be at least 67°F.",
    rotationInfo: "Perennial that produces for multiple years before replanting.",
    moistureInfo: "High water needs, especially during fruiting. Keep soil consistently moist.",
    goodCompanions: ["Sweet Potatoes", "Ginger", "Turmeric"],
    badCompanions: ["Tall plants that compete for sunlight"],
    nextCycleRecommendations: ["Legume cover crops", "Root vegetables"],
    soilEnrichmentEffect: "High nutrient user, especially potassium",
    growthDurationDays: 365, // About a year to first harvest
    yieldOptimizationTips: "Add potassium-rich amendments like wood ash or banana peels. Remove suckers to maintain 3-4 pseudostems per mat.",
  ),
  PlantGuide(
    name: "Basil",
    plantingGuide: "Sow after last frost when soil is warm. Ideal soil temperature 70°F+.",
    rotationInfo: "Annual herb, rotate with non-aromatic plants.",
    moistureInfo: "Regular watering, but allow soil to dry slightly between waterings.",
    goodCompanions: ["Tomatoes", "Peppers", "Oregano"],
    badCompanions: ["Rue", "Sage"],
    nextCycleRecommendations: ["Root vegetables", "Leaf vegetables"],
    soilEnrichmentEffect: "Minimal impact on soil nutrients",
    growthDurationDays: 60,
    yieldOptimizationTips: "Pinch flower buds early to promote leafy growth. Harvest regularly to encourage bushiness.",
  ),
  PlantGuide(
    name: "Beans",
    plantingGuide: "Plant in spring after soil warms to at least 60°F. Direct sow 1 inch deep.",
    rotationInfo: "Excellent crop for rotation due to nitrogen-fixing ability.",
    moistureInfo: "Moderate water needs; avoid overwatering to prevent disease.",
    goodCompanions: ["Carrots", "Corn", "Cucumbers"],
    badCompanions: ["Beets", "Garlic", "Onions"],
    nextCycleRecommendations: ["Corn", "Tomatoes", "Cabbage"],
    soilEnrichmentEffect: "Nitrogen-fixing, improves soil fertility",
    growthDurationDays: 60,
    yieldOptimizationTips: "Inoculate seeds with appropriate rhizobium bacteria. Succession plant every 2-3 weeks for continuous harvests.",
  ),
  PlantGuide(
    name: "Beets",
    plantingGuide: "Plant early spring or fall. Ideal soil temperature 50°F-85°F.",
    rotationInfo: "Rotate with legumes or leafy greens, avoid following chard or spinach.",
    moistureInfo: "Consistent moisture for best root development.",
    goodCompanions: ["Onions", "Lettuce", "Cabbage"],
    badCompanions: ["Pole Beans", "Mustard"],
    nextCycleRecommendations: ["Legumes", "Alliums"],
    soilEnrichmentEffect: "Loosens soil through root growth",
    growthDurationDays: 55,
    yieldOptimizationTips: "Add boron to prevent black heart. Thin seedlings to ensure proper root development.",
  ),
  PlantGuide(
    name: "Blackberries",
    plantingGuide: "Plant in early spring. Ideal soil temperature 60°F-70°F.",
    rotationInfo: "Perennial crop, typically kept in same location for 5-10 years.",
    moistureInfo: "Regular watering, especially during fruit development.",
    goodCompanions: ["Bee balm", "Tansy", "Oregano"],
    badCompanions: ["Nightshades", "Potatoes"],
    nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"],
    soilEnrichmentEffect: "Deep roots help improve soil structure",
    growthDurationDays: 365, // First year to establish, fruits in second year
    yieldOptimizationTips: "Prune annually to improve air circulation and light penetration. Trellis for better space management.",
  ),
  PlantGuide(
    name: "Blueberries",
    plantingGuide: "Plant in early spring. Requires acidic soil (pH 4.5-5.5).",
    rotationInfo: "Perennial bush, typically kept for 10+ years.",
    moistureInfo: "Regular watering; maintain consistent moisture with mulch.",
    goodCompanions: ["Azaleas", "Rhododendrons", "Pine trees"],
    badCompanions: ["Alkaline-loving plants"],
    nextCycleRecommendations: ["Acid-loving plants", "Cover crops"],
    soilEnrichmentEffect: "Minimal impact, prefers acidic soil",
    growthDurationDays: 730, // 2+ years to establish for good harvests
    yieldOptimizationTips: "Mulch with pine needles or acidic compost. Plant at least two varieties for cross-pollination.",
  ),
  PlantGuide(
    name: "Bok Choy",
    plantingGuide: "Plant in early spring or fall. Ideal soil temperature 50°F-75°F.",
    rotationInfo: "Rotate with non-brassica crops to prevent disease buildup.",
    moistureInfo: "Regular watering to maintain consistent moisture.",
    goodCompanions: ["Beets", "Carrots", "Onions"],
    badCompanions: ["Strawberries", "Pole Beans"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Light to moderate soil nutrient usage",
    growthDurationDays: 45,
    yieldOptimizationTips: "Use row covers to protect from pests. Harvest outer leaves to extend production time.",
  ),
  PlantGuide(
    name: "Broccoli",
    plantingGuide: "Plant in early spring or fall. Ideal soil temperature 65°F-75°F.",
    rotationInfo: "Rotate with non-brassica crops to reduce disease and pest issues.",
    moistureInfo: "Consistent moisture throughout growing period.",
    goodCompanions: ["Onions", "Garlic", "Celery"],
    badCompanions: ["Tomatoes", "Peppers", "Strawberries"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients",
    growthDurationDays: 70,
    yieldOptimizationTips: "Side-dress with compost when heads begin to form. Harvest main head to encourage side shoot production.",
  ),
  PlantGuide(
    name: "Brussels Sprouts",
    plantingGuide: "Start seeds 4 months before first fall frost. Ideal soil temperature 60°F-65°F.",
    rotationInfo: "Rotate with non-brassica crops to reduce disease issues.",
    moistureInfo: "Consistent moisture for sprout development.",
    goodCompanions: ["Dill", "Mint", "Rosemary"],
    badCompanions: ["Strawberries", "Pole Beans"],
    nextCycleRecommendations: ["Legumes", "Alliums"],
    soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients",
    growthDurationDays: 110,
    yieldOptimizationTips: "Remove lower leaves as sprouts develop. Top plants in late summer to focus energy on sprout formation.",
  ),
  PlantGuide(
    name: "Burdock",
    plantingGuide: "Sow seeds directly in early spring. Prefers deep, loose soil.",
    rotationInfo: "Biennial plant, typically harvested in the first year.",
    moistureInfo: "Moderate water needs once established.",
    goodCompanions: ["Root vegetables"],
    badCompanions: ["Shallow-rooted plants"],
    nextCycleRecommendations: ["Legumes", "Green manures"],
    soilEnrichmentEffect: "Deep taproot breaks up compacted soil",
    growthDurationDays: 120,
    yieldOptimizationTips: "Prepare deep, loose soil before planting. Harvest roots before ground freezes in first year.",
  ),
  PlantGuide(
    name: "Cabbage",
    plantingGuide: "Plant in early spring or late summer. Ideal soil temperature 60°F-65°F.",
    rotationInfo: "Rotate with non-brassica crops to reduce club root and other issues.",
    moistureInfo: "Regular, consistent moisture throughout growth.",
    goodCompanions: ["Celery", "Dill", "Mint"],
    badCompanions: ["Strawberries", "Tomatoes"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients",
    growthDurationDays: 80,
    yieldOptimizationTips: "Apply calcium to prevent tipburn. Use floating row covers to protect from cabbage butterflies.",
  ),
  PlantGuide(
    name: "Cacti",
    plantingGuide: "Plant in warm weather in well-draining, sandy soil.",
    rotationInfo: "Permanent plantings, no rotation necessary.",
    moistureInfo: "Minimal water; allow soil to completely dry between waterings.",
    goodCompanions: ["Succulents", "Desert-adapted plants"],
    badCompanions: ["High-moisture plants"],
    nextCycleRecommendations: ["Drought-tolerant plants"],
    soilEnrichmentEffect: "Minimal impact on soil nutrients",
    growthDurationDays: 730, // Varies greatly by species
    yieldOptimizationTips: "Add coarse sand or perlite for drainage. Protect from frost and excessive rain in non-desert climates.",
  ),
  PlantGuide(
    name: "Carrots",
    plantingGuide: "Direct sow 2-3 weeks before last frost. Ideal soil temperature 45°F-85°F.",
    rotationInfo: "Rotate with legumes to balance soil nutrients.",
    moistureInfo: "Regular watering; critical during germination and root development.",
    goodCompanions: ["Onions", "Leeks", "Rosemary"],
    badCompanions: ["Dill", "Parsnips", "Queen Anne's Lace"],
    nextCycleRecommendations: ["Legumes", "Leafy greens"],
    soilEnrichmentEffect: "Loosen soil structure with root growth",
    growthDurationDays: 70,
    yieldOptimizationTips: "Prepare deep, loose soil free of stones. Thin seedlings to proper spacing for larger roots.",
  ),
  PlantGuide(
    name: "Cauliflower",
    plantingGuide: "Plant in early spring or late summer. Ideal soil temperature 65°F-70°F.",
    rotationInfo: "Rotate with non-brassica crops to reduce disease pressure.",
    moistureInfo: "Consistent moisture throughout growth cycle.",
    goodCompanions: ["Celery", "Beans", "Peas"],
    badCompanions: ["Strawberries", "Tomatoes"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients",
    growthDurationDays: 85,
    yieldOptimizationTips: "Blanch heads by tying outer leaves over curd when it's the size of an egg. Maintain steady growth rate to prevent buttoning.",
  ),
  PlantGuide(
    name: "Celery",
    plantingGuide: "Start seeds 10-12 weeks before last frost. Transplant after danger of frost.",
    rotationInfo: "Rotate with legumes or cucurbits.",
    moistureInfo: "High water needs; maintain consistent moisture.",
    goodCompanions: ["Cabbage", "Tomatoes", "Bush Beans"],
    badCompanions: ["Corn", "Potatoes", "Carrots"],
    nextCycleRecommendations: ["Legumes", "Brassicas"],
    soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients",
    growthDurationDays: 120,
    yieldOptimizationTips: "Mulch to maintain soil moisture. Blanch stalks for milder flavor by mounding soil or using cardboard collars.",
  ),
  PlantGuide(
    name: "Chamomile",
    plantingGuide: "Sow seeds in early spring. Can be direct seeded after frost.",
    rotationInfo: "Annual herb, can be included in regular crop rotations.",
    moistureInfo: "Moderate water during establishment; drought-tolerant once established.",
    goodCompanions: ["Cabbage", "Onions", "Cucumbers"],
    badCompanions: ["Mint"],
    nextCycleRecommendations: ["Root vegetables", "Leafy greens"],
    soilEnrichmentEffect: "Accumulates calcium, potassium and sulfur",
    growthDurationDays: 60,
    yieldOptimizationTips: "Harvest flowers when petals are horizontal. Allow some plants to self-seed for continuous growth.",
  ),
  PlantGuide(
    name: "Cherries",
    plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering during fruit development; moderate otherwise.",
    goodCompanions: ["Dandelion", "Yarrow", "Clover"],
    badCompanions: ["Potatoes", "Tomatoes"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1460, // 4+ years to first substantial harvest
    yieldOptimizationTips: "Plant appropriate pollinizer varieties. Apply compost annually and mulch to retain moisture.",
  ),
  PlantGuide(
    name: "Chives",
    plantingGuide: "Plant in early spring. Can be started indoors 8-10 weeks before last frost.",
    rotationInfo: "Perennial herb that can remain in place for years.",
    moistureInfo: "Moderate water needs; drought-tolerant once established.",
    goodCompanions: ["Carrots", "Tomatoes", "Apples"],
    badCompanions: ["Beans", "Peas"],
    nextCycleRecommendations: ["Root vegetables", "Fruiting plants"],
    soilEnrichmentEffect: "Pest-repelling properties benefit soil ecosystem",
    growthDurationDays: 90,
    yieldOptimizationTips: "Divide clumps every 3-4 years to maintain vigor. Harvest frequently to encourage new growth.",
  ),
  PlantGuide(
    name: "Cilantro",
    plantingGuide: "Direct sow in early spring or fall. Ideal soil temperature 50°F-85°F.",
    rotationInfo: "Short-lived annual, fits easily into rotation schedules.",
    moistureInfo: "Regular watering; avoid letting soil dry out completely.",
    goodCompanions: ["Anise", "Carrots", "Spinach"],
    badCompanions: ["Fennel"],
    nextCycleRecommendations: ["Root vegetables", "Legumes"],
    soilEnrichmentEffect: "Minimal soil impact",
    growthDurationDays: 45,
    yieldOptimizationTips: "Succession plant every 2-3 weeks for continuous harvest. Grow in partial shade in hot climates to delay bolting.",
  ),
  PlantGuide(
    name: "Collards",
    plantingGuide: "Plant in early spring or late summer. Tolerates light frost.",
    rotationInfo: "Rotate with non-brassica crops to reduce disease pressure.",
    moistureInfo: "Consistent moisture for best leaf development.",
    goodCompanions: ["Thyme", "Mint", "Rosemary"],
    badCompanions: ["Strawberries", "Tomatoes"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Moderate feeder, some nutrient depletion",
    growthDurationDays: 60,
    yieldOptimizationTips: "Harvest outer leaves continually to encourage new growth. Side-dress with compost mid-season for extended harvests.",
  ),
  PlantGuide(
    name: "Corn",
    plantingGuide: "Plant after soil warms to 60°F. Plant in blocks for better pollination.",
    rotationInfo: "Heavy feeder, rotate with legumes to replenish soil nitrogen.",
    moistureInfo: "Regular, deep watering especially during silking and ear development.",
    goodCompanions: ["Beans", "Squash", "Cucumbers"],
    badCompanions: ["Tomatoes", "Celery"],
    nextCycleRecommendations: ["Legumes", "Cover crops"],
    soilEnrichmentEffect: "Heavy nitrogen user, depletes soil",
    growthDurationDays: 90,
    yieldOptimizationTips: "Plant in blocks of at least 4 rows for proper pollination. Side-dress with nitrogen when plants are knee-high.",
  ),
  PlantGuide(
    name: "Cucumber",
    plantingGuide: "Plant after all danger of frost. Soil temperature should be at least 60°F.",
    rotationInfo: "Rotate with non-cucurbit crops to reduce disease issues.",
    moistureInfo: "Regular watering; critical during flowering and fruiting.",
    goodCompanions: ["Corn", "Beans", "Sunflowers"],
    badCompanions: ["Potatoes", "Aromatic herbs"],
    nextCycleRecommendations: ["Legumes", "Alliums"],
    soilEnrichmentEffect: "Moderate feeder, benefits from rich soil",
    growthDurationDays: 60,
    yieldOptimizationTips: "Provide vertical support for straight fruits and space efficiency. Harvest frequently to encourage production.",
  ),
  PlantGuide(
    name: "Dandelion",
    plantingGuide: "Direct sow in spring or fall. Seeds need light to germinate.",
    rotationInfo: "Perennial that can be included in permanent plantings.",
    moistureInfo: "Low water needs once established.",
    goodCompanions: ["Fruit trees", "Blueberries"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Root vegetables", "Leafy greens"],
    soilEnrichmentEffect: "Deep taproot brings up nutrients from subsoil",
    growthDurationDays: 80,
    yieldOptimizationTips: "Blanch leaves for milder flavor by covering plants with pots. Harvest young leaves before flowering for best taste.",
  ),
  PlantGuide(
    name: "Dill",
    plantingGuide: "Direct sow after danger of frost. Does not transplant well.",
    rotationInfo: "Annual herb, rotate with non-umbelliferous crops.",
    moistureInfo: "Moderate water needs; do not overwater.",
    goodCompanions: ["Cabbage", "Cucumbers", "Lettuce"],
    badCompanions: ["Carrots", "Tomatoes"],
    nextCycleRecommendations: ["Root vegetables", "Legumes"],
    soilEnrichmentEffect: "Attracts beneficial insects that improve soil ecology",
    growthDurationDays: 70,
    yieldOptimizationTips: "Allow some plants to self-seed for continuous growth. Succession plant every 3 weeks for fresh supply.",
  ),
  PlantGuide(
    name: "Eggplant",
    plantingGuide: "Plant after soil has warmed and all danger of frost has passed. Ideal soil temperature 70°F+.",
    rotationInfo: "Rotate with non-solanaceous crops to reduce disease issues.",
    moistureInfo: "Consistent moisture, especially during fruit development.",
    goodCompanions: ["Beans", "Marigolds", "Peppers"],
    badCompanions: ["Fennel", "Corn"],
    nextCycleRecommendations: ["Legumes", "Alliums"],
    soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients",
    growthDurationDays: 100,
    yieldOptimizationTips: "Provide support for heavy-fruiting varieties. Apply calcium at planting time to prevent blossom end rot.",
  ),
  PlantGuide(
    name: "Endive",
    plantingGuide: "Plant in early spring or late summer for fall harvest. Ideal soil temperature 60°F-75°F.",
    rotationInfo: "Rotate with non-leafy greens to reduce disease pressure.",
    moistureInfo: "Regular watering; keep soil consistently moist.",
    goodCompanions: ["Beans", "Carrots", "Cucumbers"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Root vegetables", "Legumes"],
    soilEnrichmentEffect: "Light feeder, minimal soil impact",
    growthDurationDays: 90,
    yieldOptimizationTips: "Blanch inner leaves by tying outer leaves together for 1-3 weeks before harvest. Plant in partial shade in hot climates.",
  ),
  PlantGuide(
    name: "Fennel",
    plantingGuide: "Direct sow after danger of frost. Ideal soil temperature 50°F-75°F.",
    rotationInfo: "Rotate with non-umbelliferous crops.",
    moistureInfo: "Regular watering, especially during bulb formation for Florence fennel.",
    goodCompanions: ["Dill", "Cosmos", "Coriander"],
    badCompanions: ["Beans", "Tomatoes", "Caraway"],
    nextCycleRecommendations: ["Legumes", "Leafy greens"],
    soilEnrichmentEffect: "Attracts beneficial insects that support soil health",
    growthDurationDays: 90,
    yieldOptimizationTips: "Earth up bulbs as they develop similar to celery. Plant away from most vegetables as it inhibits growth of many plants.",
  ),
  PlantGuide(
    name: "Figs",
    plantingGuide: "Plant in early spring or fall. Needs warm, sunny location.",
    rotationInfo: "Perennial tree, no rotation necessary.",
    moistureInfo: "Moderate water needs; drought-tolerant once established.",
    goodCompanions: ["Comfrey", "Lavender", "Rue"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots help prevent erosion",
    growthDurationDays: 730, // 2+ years to first substantial harvest
    yieldOptimizationTips: "Prune to maintain size and improve air circulation. Apply mulch to suppress weeds and retain moisture.",
  ),
  PlantGuide(
    name: "Garlic",
    plantingGuide: "Plant in fall for harvest next summer. Plant cloves 2 inches deep.",
    rotationInfo: "Rotate with non-allium crops to reduce disease issues.",
    moistureInfo: "Regular watering during active growth; reduce before harvest.",
    goodCompanions: ["Beets", "Chamomile", "Roses"],
    badCompanions: ["Beans", "Peas", "Sage"],
    nextCycleRecommendations: ["Legumes", "Cucurbits"],
    soilEnrichmentEffect: "Pest-repelling properties improve soil ecology",
    growthDurationDays: 240,
    yieldOptimizationTips: "Remove scapes when they appear to direct energy to bulb formation. Stop watering 2 weeks before harvest for better curing.",
  ),
  PlantGuide(
    name: "Ginger",
    plantingGuide: "Plant in early spring in warm areas. Soil temperature should be at least 75°F.",
    rotationInfo: "Can be grown in same location for several years.",
    moistureInfo: "Regular watering; likes humidity and moisture.",
    goodCompanions: ["Turmeric", "Basil", "Pigeon Peas"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Legumes", "Leafy greens"],
    soilEnrichmentEffect: "Shallow root system, minimal soil impact",
    growthDurationDays: 300,
    yieldOptimizationTips: "Mulch heavily to maintain moisture and suppress weeds. Harvest by carefully digging up pieces while allowing plant to continue growing.",
  ),
  PlantGuide(
    name: "Globe Artichokes",
    plantingGuide: "Plant in early spring. In cold areas, start indoors 8 weeks before last frost.",
    rotationInfo: "Perennial that can produce for 5+ years.",
    moistureInfo: "Regular deep watering, especially during bud development.",
    goodCompanions: ["Tarragon", "Sunflowers", "Cardoon"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Root vegetables", "Legumes"],
    soilEnrichmentEffect: "Deep roots help break up compacted soil",
    growthDurationDays: 180,
    yieldOptimizationTips: "Mulch heavily for winter protection in cold climates. Cut back to ground in fall and apply compost.",
  ),
  PlantGuide(
    name: "Grapefruit",
    plantingGuide: "Plant in early spring in warm climates. Needs full sun and protection from frost.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Deep watering when dry; established trees are somewhat drought-tolerant.",
    goodCompanions: ["Legumes", "Comfrey", "Marigolds"],
    badCompanions: ["Walnut"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Long-term beneficial impact on soil structure",
    growthDurationDays: 1825, // 5+ years to first substantial harvest
    yieldOptimizationTips: "Apply compost annually. Maintain proper pruning for air circulation and sunlight penetration.",
  ),
  PlantGuide(
    name: "Grapes",
    plantingGuide: "Plant bare-root vines in early spring. Established vines in early spring or fall.",
    rotationInfo: "Perennial vine, no rotation necessary.",
    moistureInfo: "Regular deep watering during first few years; reduced once established.",
    goodCompanions: ["Hyssop", "Tansy", "Clover"],
    badCompanions: ["Radishes", "Cabbage"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Proper pruning is essential for good yields. Train on appropriate trellis system for variety.",
  ),
  PlantGuide(
    name: "Guava",
    plantingGuide: "Plant in spring in warm climates. Protect from frost.",
    rotationInfo: "Perennial tree, no rotation necessary.",
    moistureInfo: "Regular watering for establishment; moderate once established.",
    goodCompanions: ["Legumes", "Herbs"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Adds organic matter through leaf drop",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Prune to maintain size and encourage branching. Thin fruits for larger size and better quality.",
  ),
  PlantGuide(
    name: "Kiwi",
    plantingGuide: "Plant in early spring. Needs strong support structure for vines.",
    rotationInfo: "Perennial vine, no rotation necessary.",
    moistureInfo: "Regular watering, especially during fruit development.",
    goodCompanions: ["Comfrey", "Yarrow"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Minimal soil impact",
    growthDurationDays: 1825, // 5+ years to first substantial harvest
    yieldOptimizationTips: "Plant male and female vines for pollination (unless self-fertile variety). Proper pruning is essential for fruit production.",
  ),
  PlantGuide(
  name: "Alfalfa Sprouts",
    plantingGuide: "Sow seeds in shallow trays with drainage. No soil needed for sprouts.",
    rotationInfo: "Quick-growing crop for indoor production.",
    moistureInfo: "Keep seeds moist but not soaking wet. Rinse 2-3 times daily.",
    goodCompanions: ["Not applicable for sprout production"],
    badCompanions: ["Not applicable for sprout production"],
    nextCycleRecommendations: ["Clean thoroughly between batches"],
    soilEnrichmentEffect: "Not applicable for soil-less growing",
    growthDurationDays: 5, // 3-5 days to harvest
    yieldOptimizationTips: "Use organic seeds specifically labeled for sprouting. Ensure good air circulation to prevent mold.",
  ),
  PlantGuide(
    name: "Almonds",
    plantingGuide: "Plant bare-root trees in late winter. Needs full sun and well-draining soil.",
    rotationInfo: "Permanent tree crop, no rotation necessary.",
    moistureInfo: "Moderate water needs; drought-tolerant once established.",
    goodCompanions: ["Flowers for bee attraction", "Cover crops", "Comfrey"],
    badCompanions: ["Other stone fruits nearby may spread diseases"],
    nextCycleRecommendations: ["Cover crops", "Nitrogen-fixing plants"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1825, // 5+ years to first substantial harvest
    yieldOptimizationTips: "Plant at least two compatible varieties for cross-pollination. Prune to maintain open center for light penetration.",
  ),
  PlantGuide(
    name: "Aloe Vera",
    plantingGuide: "Plant in well-draining soil mix. Prefers warm temperatures above 50°F.",
    rotationInfo: "Perennial succulent, typically kept in containers.",
    moistureInfo: "Low water needs; allow soil to dry completely between waterings.",
    goodCompanions: ["Other succulents", "Mediterranean herbs"],
    badCompanions: ["High-moisture plants"],
    nextCycleRecommendations: ["Repot when rootbound"],
    soilEnrichmentEffect: "Minimal impact on soil nutrients",
    growthDurationDays: 90, // Established for first harvest
    yieldOptimizationTips: "Provide bright indirect light. Remove offsets (pups) to maintain vigor of main plant.",
  ),
  PlantGuide(
    name: "Apples",
    plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering for young trees; moderate once established.",
    goodCompanions: ["Chives", "Nasturtiums", "Garlic"],
    badCompanions: ["Walnut", "Potato"],
    nextCycleRecommendations: ["Cover crops", "Beneficial insectary plants"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1460, // 4+ years to first substantial harvest
    yieldOptimizationTips: "Plant appropriate pollinizer varieties. Prune annually for proper structure and air circulation.",
  ),
  PlantGuide(
    name: "Apricots",
    plantingGuide: "Plant bare-root trees in late winter. Needs full sun and protection from late frosts.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering, especially during fruit development.",
    goodCompanions: ["Nasturtiums", "Basil", "Tansy"],
    badCompanions: ["Tomatoes", "Other stone fruits nearby"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Choose late-flowering varieties in frost-prone areas. Thin fruits for larger size and better quality.",
  ),
  PlantGuide(
    name: "Arugula",
    plantingGuide: "Direct sow in early spring or fall. Germinates in cool soil temperatures.",
    rotationInfo: "Quick-growing crop, rotate with non-brassicas.",
    moistureInfo: "Regular watering; keep soil consistently moist.",
    goodCompanions: ["Carrots", "Cucumbers", "Lettuce"],
    badCompanions: ["Strawberries"],
    nextCycleRecommendations: ["Root vegetables", "Legumes"],
    soilEnrichmentEffect: "Light feeder, minimal soil impact",
    growthDurationDays: 40,
    yieldOptimizationTips: "Succession plant every 2-3 weeks for continuous harvest. Plant in partial shade in hot climates to reduce bolting.",
  ),
  PlantGuide(
    name: "Horseradish",
    plantingGuide: "Plant root cuttings in early spring. Prefers deep, loose soil.",
    rotationInfo: "Perennial herb, usually grown in dedicated bed.",
    moistureInfo: "Moderate water needs; established plants are drought-tolerant.",
    goodCompanions: ["Potatoes", "Sweet Potatoes"],
    badCompanions: ["Crucifers"],
    nextCycleRecommendations: ["Cover crops", "Root vegetables"],
    soilEnrichmentEffect: "Deep roots help break up compacted soil",
    growthDurationDays: 150,
    yieldOptimizationTips: "Plant in containers or raised beds with barriers to prevent spreading. Harvest after first frost for strongest flavor.",
  ),
  PlantGuide(
    name: "Kale",
    plantingGuide: "Plant in early spring or late summer for fall/winter harvest. Frost improves flavor.",
    rotationInfo: "Rotate with non-brassica crops to reduce disease pressure.",
    moistureInfo: "Regular watering, especially during dry periods.",
    goodCompanions: ["Beets", "Celery", "Herbs"],
    badCompanions: ["Strawberries", "Beans"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Moderate feeder, some soil depletion",
    growthDurationDays: 60,
    yieldOptimizationTips: "Harvest outer leaves continuously to promote new growth. Provide row covers to protect from cabbage moths.",
  ),
  PlantGuide(
    name: "Lavender",
    plantingGuide: "Plant in spring after last frost. Requires excellent drainage and full sun.",
    rotationInfo: "Perennial herb, typically kept in place for many years.",
    moistureInfo: "Low water needs; drought-tolerant once established.",
    goodCompanions: ["Rosemary", "Sage", "Thyme"],
    badCompanions: ["High-moisture plants"],
    nextCycleRecommendations: ["Mediterranean herbs", "Drought-tolerant plants"],
    soilEnrichmentEffect: "Attracts pollinators that benefit soil ecology",
    growthDurationDays: 180, // For established flowering plants
    yieldOptimizationTips: "Add lime to acidic soils before planting. Prune after flowering to maintain compact growth habit.",
  ),
  PlantGuide(
    name: "Lemon Grass",
    plantingGuide: "Plant after danger of frost. Prefers warm temperatures above 60°F.",
    rotationInfo: "Perennial in warm climates; annual or container plant in colder regions.",
    moistureInfo: "Regular watering; prefers consistently moist soil.",
    goodCompanions: ["Basil", "Cilantro", "Mint"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Root vegetables", "Leafy greens"],
    soilEnrichmentEffect: "Minimal soil impact",
    growthDurationDays: 100,
    yieldOptimizationTips: "Divide clumps every 2-3 years to maintain vigor. In cold climates, grow in containers and bring indoors for winter.",
  ),
  PlantGuide(
    name: "Lemons & Limes",
    plantingGuide: "Plant in early spring in warm climates. Needs protection from frost.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular deep watering during establishment; moderate once established.",
    goodCompanions: ["Marigolds", "Nasturtiums", "Comfrey"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Apply compost annually. Provide micronutrients like iron if leaves show yellowing.",
  ),
  PlantGuide(
    name: "Lettuce",
    plantingGuide: "Direct sow in early spring or fall. Germinates best in soil temperatures 45°F-65°F.",
    rotationInfo: "Quick-growing crop, rotate with root vegetables or legumes.",
    moistureInfo: "Regular watering; keep soil consistently moist.",
    goodCompanions: ["Carrots", "Radishes", "Strawberries"],
    badCompanions: ["Broccoli", "Cabbage"],
    nextCycleRecommendations: ["Root vegetables", "Legumes"],
    soilEnrichmentEffect: "Light feeder, minimal soil impact",
    growthDurationDays: 45,
    yieldOptimizationTips: "Succession plant every 2-3 weeks for continuous harvest. Use shade cloth in hot weather to prevent bolting.",
  ),
  PlantGuide(
    name: "Licorice",
    plantingGuide: "Plant root cuttings or seeds in spring. Prefers well-draining soil.",
    rotationInfo: "Perennial herb, typically kept in place for many years.",
    moistureInfo: "Moderate water needs; established plants have deep roots.",
    goodCompanions: ["Chamomile", "Comfrey"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Nitrogen-fixing, improves soil fertility",
    growthDurationDays: 1095, // 3+ years before root harvest
    yieldOptimizationTips: "Provide deep soil for root development. Roots are typically harvested after 3-4 years of growth.",
  ),
  PlantGuide(
    name: "Loquat",
    plantingGuide: "Plant in spring or fall in warm climates. Needs protection from hard freezes.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering during establishment; moderate once established.",
    goodCompanions: ["Comfrey", "Nasturtiums", "Beneficial insectary plants"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Thin fruit clusters for larger fruit size. Prune after fruiting to maintain size and shape.",
  ),
  PlantGuide(
    name: "Majoram",
    plantingGuide: "Plant after danger of frost. Can be started indoors 6-8 weeks before last frost.",
    rotationInfo: "Annual herb in most climates; perennial in zones 9-10.",
    moistureInfo: "Moderate water needs; avoid overwatering.",
    goodCompanions: ["Beets", "Tomatoes", "Other herbs"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Root vegetables", "Leafy greens"],
    soilEnrichmentEffect: "Minimal soil impact",
    growthDurationDays: 70,
    yieldOptimizationTips: "Pinch tips regularly to encourage bushiness. Harvest before flowering for best flavor.",
  ),
  PlantGuide(
    name: "Mango",
    plantingGuide: "Plant in spring in tropical climates. Cannot tolerate frost.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular deep watering during establishment; moderate once established.",
    goodCompanions: ["Cover crops", "Beneficial insectary plants"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1825, // 5+ years to first substantial harvest
    yieldOptimizationTips: "Protect young trees from cold. Apply balanced fertilizer at beginning of growing season.",
  ),
  PlantGuide(
    name: "Melons (Cantaloupe & Honeydew)",
    plantingGuide: "Plant after all danger of frost. Soil temperature should be at least 65°F.",
    rotationInfo: "Rotate with non-cucurbit crops to reduce disease issues.",
    moistureInfo: "Regular deep watering, especially during flowering and fruit development.",
    goodCompanions: ["Corn", "Sunflowers", "Nasturtiums"],
    badCompanions: ["Potatoes"],
    nextCycleRecommendations: ["Legumes", "Alliums"],
    soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients",
    growthDurationDays: 85,
    yieldOptimizationTips: "Use black plastic mulch to warm soil and prevent fruit contact with soil. Place fruits on boards or mulch to prevent rot.",
  ),
  PlantGuide(
    name: "Mint (peppermint)",
    plantingGuide: "Plant in spring after danger of frost. Best grown in containers to prevent spreading.",
    rotationInfo: "Aggressive perennial, best kept in dedicated area.",
    moistureInfo: "Regular watering; prefers consistently moist soil.",
    goodCompanions: ["Tomatoes", "Cabbage", "Peas"],
    badCompanions: ["Chamomile", "Parsley"],
    nextCycleRecommendations: ["Root vegetables", "Fruiting plants"],
    soilEnrichmentEffect: "Aggressive spreader, can dominate growing area",
    growthDurationDays: 90,
    yieldOptimizationTips: "Grow in containers to prevent invasive spreading. Harvest regularly to encourage new growth.",
  ),
  PlantGuide(
    name: "Mustard",
    plantingGuide: "Direct sow in early spring or fall. Tolerates light frost.",
    rotationInfo: "Rotate with non-brassica crops to reduce disease pressure.",
    moistureInfo: "Regular watering; keep soil consistently moist.",
    goodCompanions: ["Beans", "Onions", "Fruit trees"],
    badCompanions: ["Strawberries", "Tomatoes"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Good cover crop, adds organic matter when tilled in",
    growthDurationDays: 45,
    yieldOptimizationTips: "Harvest young leaves for milder flavor. Use as trap crop for flea beetles to protect other brassicas.",
  ),
  PlantGuide(
    name: "Nectarines",
    plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering, especially during fruit development.",
    goodCompanions: ["Marigolds", "Tansy", "Comfrey"],
    badCompanions: ["Other stone fruits nearby may increase disease pressure"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Thin fruits to 6-8 inches apart for larger size. Prune to open center to improve air circulation.",
  ),
  PlantGuide(
    name: "Okra",
    plantingGuide: "Plant after soil has warmed to at least 65°F. Soak seeds overnight before planting.",
    rotationInfo: "Rotate with legumes or root crops.",
    moistureInfo: "Regular watering, especially during pod development.",
    goodCompanions: ["Peppers", "Eggplant", "Black-eyed peas"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Moderate feeder, some soil depletion",
    growthDurationDays: 60,
    yieldOptimizationTips: "Harvest pods when young (2-4 inches) for tenderness. Harvest frequently to encourage production.",
  ),
  PlantGuide(
    name: "Olives",
    plantingGuide: "Plant in spring in Mediterranean climates. Needs full sun and protection from hard freezes.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Low water needs; drought-tolerant once established.",
    goodCompanions: ["Lavender", "Rosemary", "Thyme"],
    badCompanions: ["High-water plants"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1825, // 5+ years to first substantial harvest
    yieldOptimizationTips: "Prune to maintain open center for light penetration. Most varieties require another olive variety nearby for pollination.",
  ),
  PlantGuide(
    name: "Onions",
    plantingGuide: "Plant sets or seedlings in early spring. Can be direct seeded in fall in mild climates.",
    rotationInfo: "Rotate with non-allium crops to reduce disease issues.",
    moistureInfo: "Regular watering during bulb formation; reduce before harvest.",
    goodCompanions: ["Carrots", "Beets", "Lettuce"],
    badCompanions: ["Beans", "Peas", "Sage"],
    nextCycleRecommendations: ["Legumes", "Leafy greens"],
    soilEnrichmentEffect: "Light feeder, minimal soil impact",
    growthDurationDays: 100,
    yieldOptimizationTips: "Plant long-day varieties in northern regions, short-day in southern regions. Stop watering when tops begin to fall over.",
  ),
  PlantGuide(
    name: "Oranges & Tangerines",
    plantingGuide: "Plant in early spring in warm climates. Cannot tolerate hard freezes.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular deep watering during establishment; moderate once established.",
    goodCompanions: ["Comfrey", "Legumes", "Nasturtiums"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Apply compost annually. Provide micronutrients like iron and zinc if deficiency symptoms appear.",
  ),
  PlantGuide(
    name: "Oregano",
    plantingGuide: "Plant after danger of frost. Can be started indoors 6-8 weeks before last frost.",
    rotationInfo: "Perennial herb, typically kept in place for several years.",
    moistureInfo: "Low water needs; drought-tolerant once established.",
    goodCompanions: ["Peppers", "Tomatoes", "Grapes"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Root vegetables", "Fruiting plants"],
    soilEnrichmentEffect: "Minimal soil impact",
    growthDurationDays: 90,
    yieldOptimizationTips: "Harvest just before flowering for strongest flavor. Cut back hard after flowering to encourage fresh growth.",
  ),
  PlantGuide(
    name: "Parsley",
    plantingGuide: "Direct sow in early spring. Slow to germinate, can soak seeds before planting.",
    rotationInfo: "Biennial herb, typically grown as an annual.",
    moistureInfo: "Regular watering; prefers consistently moist soil.",
    goodCompanions: ["Tomatoes", "Asparagus", "Roses"],
    badCompanions: ["Lettuce", "Mint"],
    nextCycleRecommendations: ["Root vegetables", "Fruiting plants"],
    soilEnrichmentEffect: "Attracts beneficial insects that support soil ecology",
    growthDurationDays: 75,
    yieldOptimizationTips: "Harvest outer leaves first to allow center to continue growing. Provide light shade in hot climates.",
  ),
  PlantGuide(
    name: "Parsnips",
    plantingGuide: "Direct sow in early spring. Seeds can be slow to germinate.",
    rotationInfo: "Rotate with legumes or leafy greens.",
    moistureInfo: "Regular watering, especially during root development.",
    goodCompanions: ["Peas", "Beans", "Radishes"],
    badCompanions: ["Carrots", "Celery", "Other umbellifers"],
    nextCycleRecommendations: ["Legumes", "Leafy greens"],
    soilEnrichmentEffect: "Deep roots help break up compacted soil",
    growthDurationDays: 120,
    yieldOptimizationTips: "Prepare deep, loose soil before planting. Flavor improves after exposure to frost.",
  ),
  PlantGuide(
    name: "Peaches",
    plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering, especially during fruit development.",
    goodCompanions: ["Tansy", "Borage", "Comfrey"],
    badCompanions: ["Other stone fruits nearby may increase disease pressure"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Thin fruits to 6-8 inches apart for larger size. Prune to open center to improve air circulation.",
  ),
  PlantGuide(
    name: "Pears",
    plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering during establishment; moderate once established.",
    goodCompanions: ["Comfrey", "Nasturtiums", "Yarrow"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1460, // 4+ years to first substantial harvest
    yieldOptimizationTips: "Plant at least two compatible varieties for cross-pollination. Prune to central leader system.",
  ),
  PlantGuide(
    name: "Peas",
    plantingGuide: "Plant in early spring as soon as soil can be worked. Fall planting in mild climates.",
    rotationInfo: "Excellent crop for rotation due to nitrogen-fixing ability.",
    moistureInfo: "Regular watering, especially during flowering and pod development.",
    goodCompanions: ["Carrots", "Radishes", "Cucumbers"],
    badCompanions: ["Onions", "Garlic", "Potatoes"],
    nextCycleRecommendations: ["Root vegetables", "Brassicas"],
    soilEnrichmentEffect: "Nitrogen-fixing, improves soil fertility",
    growthDurationDays: 60,
    yieldOptimizationTips: "Provide trellis for climbing varieties. Harvest regularly to encourage continued production.",
  ),
  PlantGuide(
    name: "Peppers",
    plantingGuide: "Plant after soil has warmed and all danger of frost has passed. Ideal soil temperature 65°F+.",
    rotationInfo: "Rotate with non-solanaceous crops to reduce disease issues.",
    moistureInfo: "Regular watering, especially during fruit development.",
    goodCompanions: ["Basil", "Onions", "Carrots"],
    badCompanions: ["Fennel", "Kohlrabi"],
    nextCycleRecommendations: ["Legumes", "Root vegetables"],
    soilEnrichmentEffect: "Moderate feeder, some soil depletion",
    growthDurationDays: 70,
    yieldOptimizationTips: "Apply calcium at planting time to prevent blossom end rot. Use row covers or plastic mulch for earlier production.",
  ),
  PlantGuide(
    name: "Persimmons",
    plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering during establishment; moderate once established.",
    goodCompanions: ["Comfrey", "Yarrow", "White clover"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1460, // 4+ years to first substantial harvest
    yieldOptimizationTips: "Some varieties require male and female trees for pollination. Apply compost annually and mulch to retain moisture.",
  ),
  PlantGuide(
    name: "Pistachio Nut",
    plantingGuide: "Plant in early spring in hot, dry climates. Needs long, hot summers and cold winters.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Moderate water needs; drought-tolerant once established.",
    goodCompanions: ["Cover crops", "Drought-tolerant herbs"],
    badCompanions: ["High-water plants"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 2555, // 7+ years to first substantial harvest
    yieldOptimizationTips: "Plant both male and female trees for pollination. Prune to maintain open center for good air circulation.",
  ),
  PlantGuide(
    name: "Plums",
    plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering, especially during fruit development.",
    goodCompanions: ["Comfrey", "Nasturtiums", "Marigolds"],
    badCompanions: ["Other stone fruits nearby may increase disease pressure"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Most varieties need another compatible plum for cross-pollination. Thin fruits to prevent branch breakage.",
  ),
  PlantGuide(
    name: "Pomegranate",
    plantingGuide: "Plant in spring in warm, sunny locations. Prefers hot, dry summers.",
    rotationInfo: "Permanent shrub/tree planting, no rotation.",
    moistureInfo: "Moderate water needs; drought-tolerant once established.",
    goodCompanions: ["Drought-tolerant herbs", "Comfrey"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Minimal soil impact",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Prune to maintain open structure for better air circulation. Protect ripening fruits from birds with netting.",
  ),
  PlantGuide(
    name: "Potatoes",
    plantingGuide: "Plant seed potatoes 2-4 weeks before last frost. Soil temperature should be at least 45°F.",
    rotationInfo: "Rotate with non-solanaceous crops to reduce disease issues.",
    moistureInfo: "Regular watering, especially during tuber formation.",
    goodCompanions: ["Horseradish", "Marigolds", "Beans"],
    badCompanions: ["Tomatoes", "Peppers", "Eggplant"],
    nextCycleRecommendations: ["Legumes", "Alliums"],
    soilEnrichmentEffect: "Helps break up soil through cultivation",
    growthDurationDays: 90,
    yieldOptimizationTips: "Hill soil around plants as they grow. Stop watering when plants flower for better storage quality.",
  ),
  PlantGuide(
    name: "Pumpkin",
    plantingGuide: "Plant after all danger of frost when soil has warmed. Soil temperature should be at least 60°F.",
    rotationInfo: "Rotate with non-cucurbit crops to reduce disease issues.",
    moistureInfo: "Regular deep watering, especially during fruit development.",
    goodCompanions: ["Corn", "Beans", "Radishes"],
    badCompanions: ["Potatoes"],
    nextCycleRecommendations: ["Legumes", "Alliums"],
    soilEnrichmentEffect: "Heavy feeder, depletes soil nutrients",
    growthDurationDays: 100,
    yieldOptimizationTips: "Provide ample space for vines to spread or train up trellises for smaller varieties. Remove first 2-3 female flowers to encourage stronger vine growth.",
  ),
  PlantGuide(
    name: "Quince",
    plantingGuide: "Plant bare-root trees in late winter. Established trees in early spring or fall.",
    rotationInfo: "Permanent tree planting, no rotation.",
    moistureInfo: "Regular watering during establishment; moderate once established.",
    goodCompanions: ["Comfrey", "White clover", "Nasturtiums"],
    badCompanions: ["None significant"],
    nextCycleRecommendations: ["Cover crops"],
    soilEnrichmentEffect: "Deep roots improve soil structure",
    growthDurationDays: 1095, // 3+ years to first substantial harvest
    yieldOptimizationTips: "Prune to maintain open center for better air circulation. Apply compost annually and mulch to conserve moisture.",
  ),
];

/// Data model representing an individual garden plot within a larger garden layout.
/// This class facilitates the organization and tracking of planted species within specific land areas.
class GardenPlot {
  /// A unique identifier for the garden plot.
  final String id;

  /// The x-coordinate of the top-left corner of the plot within the layout.
  final double x;

  /// The y-coordinate of the top-left corner of the plot within the layout.
  final double y;

  /// The width of the garden plot.
  final double width;

  /// The height of the garden plot.
  final double height;

  /// The name of the plant currently assigned to this plot. Null if no plant is assigned.
  String? plantName;

  /// The date on which the plant was planted in this plot. Null if no plant is assigned.
  DateTime? plantedDate;

  /// The projected date of harvest for the plant in this plot. Null if no plant is assigned.
  DateTime? harvestDate;

  /// Constructs an instance of [GardenPlot].
  ///
  /// @param id A unique identifier.
  /// @param x The x-coordinate of the plot.
  /// @param y The y-coordinate of the plot.
  /// @param width The width of the plot.
  /// @param height The height of the plot.
  /// @param plantName The name of the plant in the plot (optional).
  /// @param plantedDate The date the plant was set (optional).
  /// @param harvestDate The projected harvest date (optional).
  GardenPlot({
    required this.id,
    required this.x,
    required this.y,
    required this.width,
    required this.height,
    this.plantName,
    this.plantedDate,
    this.harvestDate,
  });

  /// Recalculates and updates the [harvestDate] based on the [plantName]
  /// and [plantedDate] and the associated growth duration from [plantGuides].
  ///
  /// This method ensures that the projected harvest date is current
  /// with respect to the assigned plant's characteristics.
  ///
  /// @return void
  void updateHarvestDate() {
    if (plantName != null && plantedDate != null) {
      final plant = plantGuides.firstWhere(
        (p) => p.name == plantName,
        orElse: () => plantGuides.first, // Fallback to the first plant if not found.
      );
      harvestDate = plantedDate!.add(Duration(days: plant.growthDurationDays));
    } else {
      harvestDate = null;
    }
  }
}

/// A [StatefulWidget] responsible for rendering the primary planting guide interface.
/// This screen provides functionalities for searching plant information, planning a garden,
/// and visualizing a garden layout.
class PlantingGuideScreen extends StatefulWidget {
  /// Constructs an instance of [PlantingGuideScreen].
  ///
  /// @param key The widget's key.
  const PlantingGuideScreen({super.key});

  /// Creates the mutable state for this widget.
  ///
  /// @return An instance of [_PlantingGuideScreenState].
  @override
  State<PlantingGuideScreen> createState() => _PlantingGuideScreenState();
}

/// The mutable state for [PlantingGuideScreen], managing the UI and logic
/// for plant searching, garden planning, and layout visualization.
class _PlantingGuideScreenState extends State<PlantingGuideScreen> with SingleTickerProviderStateMixin {
  /// Controller for the text input field used for searching plant entries.
  final TextEditingController _searchController = TextEditingController();

  /// A dynamic list of [PlantGuide] objects, filtered based on the current search query.
  List<PlantGuide> filteredPlants = plantGuides;

  /// Controller for managing the tab selection within the interface.
  late TabController _tabController;

  /// A list of plant names that have been designated for the current garden plan.
  List<String> plannedGarden = [];

  /// A list of plant names recommended as companions for the currently planned plants.
  List<String> recommendedCompanions = [];

  /// A list of plant names recommended for cultivation in the subsequent growing cycle.
  List<String> nextCycleRecommendations = [];

  /// A list of [GardenPlot] objects, representing the spatial organization of the garden.
  List<GardenPlot> gardenPlots = [];

  /// A boolean flag indicating whether a new garden plot is currently being created via drag gesture.
  bool isCreatingPlot = false;

  /// The initial position of a drag gesture, used for defining the starting point of a new plot.
  Offset? startDragPosition;

  /// The current position of a drag gesture, used to dynamically update the dimensions of a new plot.
  Offset? currentDragPosition;

  /// A map storing the current simulated nutrient levels (Nitrogen, Phosphorus, Potassium, pH)
  /// of the garden soil.
  Map<String, double> soilNutrientLevels = {
    'nitrogen': 50.0,
    'phosphorus': 50.0,
    'potassium': 50.0,
    'pH': 6.5,
  };

  /// Initializes the state of the widget.
  
  /// @return void
  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterPlants);
    _tabController = TabController(length: 3, vsync: this);

    // Initialize with some sample plots for demonstration purposes.
    gardenPlots = [
      GardenPlot(id: '1', x: 50, y: 50, width: 100, height: 100),
      GardenPlot(id: '2', x: 200, y: 50, width: 80, height: 150),
      GardenPlot(id: '3', x: 100, y: 200, width: 120, height: 80),
    ];
  }

  /// Filters the [plantGuides] based on the text entered in the search controller.
  
  /// @return void
  void _filterPlants() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      filteredPlants = plantGuides
          .where((plant) => plant.name.toLowerCase().contains(query))
          .toList();
    });
  }

  /// Adds a specified [PlantGuide] to the [plannedGarden] list.
  
  /// @param plant The [PlantGuide] object to be added to the garden plan.
  /// @return void
  void _addToGarden(PlantGuide plant) {
    setState(() {
      if (!plannedGarden.contains(plant.name)) {
        plannedGarden.add(plant.name);
        _updateRecommendedCompanions();
        _updateNextCycleRecommendations();
      }
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text("${plant.name} added to your garden plan"),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  /// Removes a plant with the specified [plantName] from the [plannedGarden] list.
  ///
  /// Upon removal, the companion plant recommendations and next cycle recommendations
  /// are recalculated to reflect the updated garden plan.
  ///
  /// @param plantName The name of the plant to be removed from the garden plan.
  /// @return void
  void _removeFromGarden(String plantName) {
    setState(() {
      plannedGarden.remove(plantName);
      _updateRecommendedCompanions();
      _updateNextCycleRecommendations();
    });
  }

  /// Recalculates and updates the [recommendedCompanions] list based on the
  /// current contents of the [plannedGarden].
  ///
  /// This method identifies potential companion plants by aggregating good companions
  /// and excluding bad companions for all plants currently in the garden plan.
  /// Plants already in the [plannedGarden] are also excluded from recommendations.
  ///
  /// @return void
  void _updateRecommendedCompanions() {
    recommendedCompanions.clear();

    if (plannedGarden.isEmpty) return;

    Set<String> potentialCompanions = {};
    Set<String> badCompanions = {};

    for (String plantName in plannedGarden) {
      final plant = plantGuides.firstWhere(
        (p) => p.name == plantName,
        orElse: () => plantGuides.first,
      );

      potentialCompanions.addAll(plant.goodCompanions);
      badCompanions.addAll(plant.badCompanions);
    }

    potentialCompanions.removeAll(badCompanions);
    potentialCompanions.removeAll(plannedGarden);

    recommendedCompanions = potentialCompanions.toList();
  }

  /// Recalculates and updates the [nextCycleRecommendations] list based on the
  /// plants currently in the [plannedGarden].
  
  /// @return void
  void _updateNextCycleRecommendations() {
    nextCycleRecommendations.clear();

    if (plannedGarden.isEmpty) return;

    Map<String, int> recommendationScores = {};

    for (String plantName in plannedGarden) {
      final plant = plantGuides.firstWhere(
        (p) => p.name == plantName,
        orElse: () => plantGuides.first,
      );

      for (String recommendation in plant.nextCycleRecommendations) {
        recommendationScores[recommendation] = (recommendationScores[recommendation] ?? 0) + 1;
      }
    }

    var sortedRecommendations = recommendationScores.entries.toList()
      ..sort((a, b) => b.value.compareTo(a.value));

    nextCycleRecommendations = sortedRecommendations
        .map((e) => e.key)
        .where((plant) => !plannedGarden.contains(plant))
        .take(5)
        .toList();
  }

  /// Initiates the process of creating a new garden plot.
  
  /// @param position The initial [Offset] of the drag gesture.
  /// @return void
  void _startPlotCreation(Offset position) {
    setState(() {
      isCreatingPlot = true;
      startDragPosition = position;
      currentDragPosition = position;
    });
  }

  /// Updates the dimensions of a newly forming garden plot during a drag gesture.

  /// @param position The current [Offset] of the drag gesture.
  /// @return void
  void _updateDragPosition(Offset position) {
    if (isCreatingPlot) {
      setState(() {
        currentDragPosition = position;
      });
    }
  }

  /// Concludes the process of creating a new garden plot.
  ///
 
  /// @return void
  void _endPlotCreation() {
    if (isCreatingPlot && startDragPosition != null && currentDragPosition != null) {
      final startX = startDragPosition!.dx < currentDragPosition!.dx
          ? startDragPosition!.dx
          : currentDragPosition!.dx;
      final startY = startDragPosition!.dy < currentDragPosition!.dy
          ? startDragPosition!.dy
          : currentDragPosition!.dy;

      final width = (startDragPosition!.dx - currentDragPosition!.dx).abs();
      final height = (startDragPosition!.dy - currentDragPosition!.dy).abs();

      if (width > 20 && height > 20) {
        setState(() {
          gardenPlots.add(
            GardenPlot(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              x: startX,
              y: startY,
              width: width,
              height: height,
            ),
          );
        });
      }
    }

    setState(() {
      isCreatingPlot = false;
      startDragPosition = null;
      currentDragPosition = null;
    });
  }

  /// Assigns a specified [plantName] to a given [GardenPlot].
  ///
 
  /// @param plot The [GardenPlot] to which the plant will be assigned.
  /// @param plantName The name of the plant to assign.
  /// @return void
  void _assignPlantToPlot(GardenPlot plot, String plantName) {
    setState(() {
      plot.plantName = plantName;
      plot.plantedDate = DateTime.now();
      plot.updateHarvestDate();
    });
  }

  /// Clears the plant assignment from a specified [GardenPlot].
  ///
  /// This method sets the `plantName`, `plantedDate`, and `harvestDate` properties
  /// of the plot to null, effectively making the plot unassigned.
  ///
  /// @param plot The [GardenPlot] to be cleared.
  /// @return void
  void _clearPlot(GardenPlot plot) {
    setState(() {
      plot.plantName = null;
      plot.plantedDate = null;
      plot.harvestDate = null;
    });
  }

  /// Deletes a specified [GardenPlot] from the [gardenPlots] list.
  ///
  /// @param plot The [GardenPlot] to be removed.
  /// @return void
  void _deletePlot(GardenPlot plot) {
    setState(() {
      gardenPlots.removeWhere((p) => p.id == plot.id);
    });
  }

  /// Disposes of the resources managed by the state.
  ///
  /// This method is called when the state object is removed from the tree.
  /// It ensures that controllers are properly disposed to prevent memory leaks.
  ///
  /// @return void
  @override
  void dispose() {
    _searchController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  /// Describes the part of the user interface represented by this widget.
  ///
  /// @param context The [BuildContext] for the widget.
  /// @return A [Widget] tree that describes the user interface.
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Advanced Planting Guide & Planner'),
        bottom: TabBar(
          controller: _tabController,
          tabs: const [
            Tab(icon: Icon(Icons.search), text: "Plant Guide"),
            Tab(icon: Icon(Icons.yard), text: "Garden Planner"),
            Tab(icon: Icon(Icons.grid_on), text: "Garden Layout"),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          _buildPlantGuideTab(),
          _buildGardenPlannerTab(),
          _buildGardenLayoutTab(),
        ],
      ),
    );
  }

  /// Constructs the "Plant Guide" tab interface.
  ///
  /// This method renders a search bar and a scrollable list of [PlantGuide]
  /// entries, which can be filtered by the search query.
  ///
  /// @return A [Widget] representing the Plant Guide tab.
  Widget _buildPlantGuideTab() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(8),
          child: TextField(
            controller: _searchController,
            decoration: const InputDecoration(
              labelText: "Search for a plant...",
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            itemCount: filteredPlants.length,
            itemBuilder: (context, index) {
              final plant = filteredPlants[index];
              return _buildPlantingCard(plant);
            },
          ),
        ),
      ],
    );
  }

  /// Constructs a detailed card widget for a single [PlantGuide] entry.
  ///

  /// @param plant The [PlantGuide] object to be displayed in the card.
  /// @return A [Widget] representing the plant's information card.
  Widget _buildPlantingCard(PlantGuide plant) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      elevation: 2,
      child: ExpansionTile(
        title: Text(
          plant.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: const Text("Tap for details"),
        trailing: IconButton(
          icon: const Icon(Icons.add_circle_outline),
          tooltip: "Add to garden plan",
          onPressed: () => _addToGarden(plant),
        ),
        children: [
          ListTile(
            title: const Text("Planting Guide"),
            subtitle: Text(plant.plantingGuide),
          ),
          ListTile(
            title: const Text("Crop Rotation"),
            subtitle: Text(plant.rotationInfo),
          ),
          ListTile(
            title: const Text("Soil Moisture"),
            subtitle: Text(plant.moistureInfo),
          ),
          ListTile(
            title: const Text("Good Companions"),
            subtitle: Text(plant.goodCompanions.isEmpty
                ? "No specific companions listed"
                : plant.goodCompanions.join(", ")),
          ),
          ListTile(
            title: const Text("Avoid Planting Near"),
            subtitle: Text(plant.badCompanions.isEmpty
                ? "No specific incompatible plants listed"
                : plant.badCompanions.join(", ")),
          ),
          ListTile(
            title: const Text("Growth Duration"),
            subtitle: Text("${plant.growthDurationDays} days"),
            leading: const Icon(Icons.calendar_today),
          ),
          ListTile(
            title: const Text("Soil Effect"),
            subtitle: Text(plant.soilEnrichmentEffect),
            leading: const Icon(Icons.terrain),
          ),
          ListTile(
            title: const Text("Yield Optimization"),
            subtitle: Text(plant.yieldOptimizationTips),
            leading: const Icon(Icons.trending_up),
          ),
          ListTile(
            title: const Text("Next Cycle Recommendations"),
            subtitle: Text(plant.nextCycleRecommendations.join(", ")),
            leading: const Icon(Icons.loop),
          ),
        ],
      ),
    );
  }

  /// Constructs the "Garden Planner" tab interface.
  ///
  /// This tab displays the currently planned plants, recommended companion plants,
  /// next cycle recommendations, and a scientific analysis of the garden's projected
  /// soil impact and yield optimization tips.
  ///
  /// @return A [Widget] representing the Garden Planner tab.
  Widget _buildGardenPlannerTab() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.green.shade50,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "My Garden Plan",
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: Colors.green.shade800,
                    ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Add plants from the guide to build your garden layout. We'll suggest companion plants that grow well together and optimize your yield.",
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView(
            children: [
              if (plannedGarden.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(24.0),
                  child: Center(
                    child: Text(
                      "Your garden plan is empty. Add plants from the Plant Guide tab.",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                )
              else
                _buildPlannedPlantsSection(),
              if (recommendedCompanions.isNotEmpty)
                _buildRecommendedCompanionsSection(),
              if (nextCycleRecommendations.isNotEmpty)
                _buildNextCycleRecommendationsSection(),
              if (plannedGarden.isNotEmpty) _buildScientificAnalysisSection(),
            ],
          ),
        ),
      ],
    );
  }

  /// Creates a widget section displaying the plants currently selected for the garden plan.
  ///
  /// Each planned plant is listed with an option to remove it from the plan.
  ///
  /// @return A [Widget] section for planned plants.
  Widget _buildPlannedPlantsSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 2,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Selected Plants",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ...plannedGarden.map((plantName) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        const Icon(Icons.eco, color: Colors.green),
                        const SizedBox(width: 8),
                        Expanded(child: Text(plantName)),
                        IconButton(
                          icon: const Icon(Icons.delete_outline, color: Colors.red),
                          onPressed: () => _removeFromGarden(plantName),
                          tooltip: "Remove from plan",
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  /// Creates a widget section displaying recommended companion plants.
  ///
  /// This section provides a list of plants that are deemed beneficial to grow
  /// alongside the currently planned garden occupants, with an option to add them to the plan.
  ///
  /// @return A [Widget] section for recommended companion plants.
  Widget _buildRecommendedCompanionsSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 2,
        color: Colors.green.shade50,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.recommend, color: Colors.green),
                  SizedBox(width: 8),
                  Text(
                    "Recommended Companion Plants",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                "These plants grow well with your current selection:",
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 8),
              ...recommendedCompanions.map((plantName) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        const Icon(Icons.add_circle_outline, color: Colors.green),
                        const SizedBox(width: 8),
                        Expanded(child: Text(plantName)),
                        ElevatedButton(
                          onPressed: () {
                            final plant = plantGuides.firstWhere(
                              (p) => p.name == plantName,
                              orElse: () => plantGuides.first,
                            );
                            _addToGarden(plant);
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.green,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text("Add"),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  /// Creates a widget section displaying recommendations for the next planting cycle.
  ///
  /// This section suggests plants that are optimal for sequential planting to maintain
  /// soil health and improve future yields, often based on crop rotation principles.
  ///
  /// @return A [Widget] section for next cycle recommendations.
  Widget _buildNextCycleRecommendationsSection() {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 2,
        color: Colors.blue.shade50,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.loop, color: Colors.blue),
                  SizedBox(width: 8),
                  Text(
                    "Next Cycle Recommendations",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              const Text(
                "For optimal soil health and yield, plant these in your next growing cycle:",
                style: TextStyle(fontStyle: FontStyle.italic),
              ),
              const SizedBox(height: 8),
              ...nextCycleRecommendations.map((plantName) => Padding(
                    padding: const EdgeInsets.symmetric(vertical: 4.0),
                    child: Row(
                      children: [
                        const Icon(Icons.trending_up, color: Colors.blue),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(plantName, style: const TextStyle(fontWeight: FontWeight.bold)),
                              Text(
                                plantGuides.firstWhere(
                                  (p) => p.name == plantName,
                                  orElse: () => plantGuides.first,
                                ).soilEnrichmentEffect,
                                style: const TextStyle(fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )),
            ],
          ),
        ),
      ),
    );
  }

  /// Creates a widget section providing a scientific analysis of the current garden plan.
  ///
  /// This section includes projected soil nutrient impacts (Nitrogen, Phosphorus, Potassium)
  /// and dynamically generated yield optimization tips based on the selected plants.
  ///
  /// @return A [Widget] section for scientific analysis.
  Widget _buildScientificAnalysisSection() {
    Map<String, double> projectedSoilImpact = {
      'nitrogen': 0.0,
      'phosphorus': 0.0,
      'potassium': 0.0,
    };

    for (String plantName in plannedGarden) {
      final plant = plantGuides.firstWhere(
        (p) => p.name == plantName,
        orElse: () => plantGuides.first,
      );

      // Simplified calculation of soil impact based on plant's effect.
      if (plant.soilEnrichmentEffect.contains("Nitrogen-fixing")) {
        projectedSoilImpact['nitrogen'] = projectedSoilImpact['nitrogen']! + 10.0;
      } else if (plant.soilEnrichmentEffect.contains("heavy feeder") ||
          plant.soilEnrichmentEffect.contains("depletes")) {
        projectedSoilImpact['nitrogen'] = projectedSoilImpact['nitrogen']! - 5.0;
        projectedSoilImpact['phosphorus'] = projectedSoilImpact['phosphorus']! - 3.0;
        projectedSoilImpact['potassium'] = projectedSoilImpact['potassium']! - 4.0;
      }
    }

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        elevation: 2,
        color: Colors.amber.shade50,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Icon(Icons.science, color: Colors.amber),
                  SizedBox(width: 8),
                  Text(
                    "Scientific Analysis",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Text(
                "Projected Soil Impact",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              _buildNutrientBar("Nitrogen", soilNutrientLevels['nitrogen']! + projectedSoilImpact['nitrogen']!),
              _buildNutrientBar("Phosphorus", soilNutrientLevels['phosphorus']! + projectedSoilImpact['phosphorus']!),
              _buildNutrientBar("Potassium", soilNutrientLevels['potassium']! + projectedSoilImpact['potassium']!),
              const SizedBox(height: 16),
              const Text(
                "Yield Optimization Tips",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              ..._generateYieldOptimizationTips(),
            ],
          ),
        ),
      ),
    );
  }

  /// Constructs a visual bar representation of a nutrient level.
  ///
  /// The bar's color dynamically changes based on the `value` to indicate
  /// low, medium, or high nutrient levels.
  ///
  /// @param name The name of the nutrient (e.g., "Nitrogen").
  /// @param value The numerical value of the nutrient level (0-100).
  /// @return A [Widget] representing the nutrient bar.
  Widget _buildNutrientBar(String name, double value) {
    final clampedValue = value.clamp(0.0, 100.0);
    Color barColor;

    if (clampedValue < 30) {
      barColor = Colors.red;
    } else if (clampedValue < 70) {
      barColor = Colors.amber;
    } else {
      barColor = Colors.green;
    }

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("$name: ${clampedValue.toStringAsFixed(1)}%"),
          const SizedBox(height: 4),
          Container(
            height: 10,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey.shade200,
              borderRadius: BorderRadius.circular(5),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: clampedValue / 100,
              child: Container(
                decoration: BoxDecoration(
                  color: barColor,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Generates a list of [Widget]s, each representing a yield optimization tip.
  ///
  /// These tips are dynamically generated based on the composition of the
  /// [plannedGarden] and simulated soil nutrient levels, aiming to provide
  /// actionable advice for improving garden productivity.
  ///
  /// @return A [List<Widget>] containing the yield optimization tips.
  List<Widget> _generateYieldOptimizationTips() {
    List<String> tips = [];

    if (plannedGarden.isEmpty) return [const Text("Add plants to get optimization tips")];

    if (recommendedCompanions.isNotEmpty) {
      tips.add(
          "Consider adding ${recommendedCompanions.take(3).join(", ")} to improve pollination and pest control.");
    }

    double nitrogenLevel = soilNutrientLevels['nitrogen']!;
    if (nitrogenLevel < 40) {
      tips.add("Nitrogen levels are low. Consider adding legumes or organic nitrogen fertilizer.");
    }

    if (plannedGarden.length < 3) {
      tips.add("Increase crop diversity to reduce pest pressure and improve overall garden resilience.");
    }

    bool hasMoistureLovingPlants = false;
    bool hasDroughtTolerantPlants = false;

    for (String plantName in plannedGarden) {
      final plant = plantGuides.firstWhere(
        (p) => p.name == plantName,
        orElse: () => plantGuides.first,
      );

      if (plant.moistureInfo.contains("consistently moist") ||
          plant.moistureInfo.contains("evenly moist")) {
        hasMoistureLovingPlants = true;
      }

      if (plant.moistureInfo.contains("sparingly") || plant.moistureInfo.contains("drought")) {
        hasDroughtTolerantPlants = true;
      }
    }

    if (hasMoistureLovingPlants && hasDroughtTolerantPlants) {
      tips.add(
          "You have plants with conflicting water needs. Consider grouping them based on water requirements.");
    }

    return tips
        .map((tip) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 4.0),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.tips_and_updates, color: Colors.amber, size: 18),
                  const SizedBox(width: 8),
                  Expanded(child: Text(tip)),
                ],
              ),
            ))
        .toList();
  }

  /// Constructs the "Garden Layout" tab interface.
  ///
  /// This tab provides a visual canvas for users to create and arrange
  /// garden plots. Users can draw new plots by dragging, and assign plants
  /// to existing plots. A harvest calendar can also be viewed from this tab.
  ///
  /// @return A [Widget] representing the Garden Layout tab.
  Widget _buildGardenLayoutTab() {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.green.shade50,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Garden Layout Planner",
                style: Theme.of(context).textTheme.titleLarge!.copyWith(
                      color: Colors.green.shade800,
                    ),
              ),
              const SizedBox(height: 8),
              const Text(
                "Drag to create new plots. Tap on plots to assign plants.",
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              ElevatedButton.icon(
                icon: const Icon(Icons.add_box),
                label: const Text("Create Plot"),
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text("Drag on the canvas to create a new plot"),
                      duration: Duration(seconds: 2),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  foregroundColor: Colors.white,
                ),
              ),
              ElevatedButton.icon(
                icon: const Icon(Icons.calendar_month),
                label: const Text("View Harvest Calendar"),
                onPressed: () {
                  _showHarvestCalendar();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.amber,
                  foregroundColor: Colors.white,
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: GestureDetector(
            onPanStart: (details) {
              _startPlotCreation(details.localPosition);
            },
            onPanUpdate: (details) {
              _updateDragPosition(details.localPosition);
            },
            onPanEnd: (details) {
              _endPlotCreation();
            },
            child: Stack(
              children: [
                Container(
                  color: Colors.grey.shade200,
                  width: double.infinity,
                  height: double.infinity,
                  child: CustomPaint(
                    painter: GridPainter(),
                  ),
                ),
                ...gardenPlots.map((plot) => Positioned(
                      left: plot.x,
                      top: plot.y,
                      child: _buildPlotWidget(plot),
                    )),
                if (isCreatingPlot && startDragPosition != null && currentDragPosition != null)
                  Positioned(
                    left: startDragPosition!.dx < currentDragPosition!.dx
                        ? startDragPosition!.dx
                        : currentDragPosition!.dx,
                    top: startDragPosition!.dy < currentDragPosition!.dy
                        ? startDragPosition!.dy
                        : currentDragPosition!.dy,
                    child: Container(
                      width: (startDragPosition!.dx - currentDragPosition!.dx).abs(),
                      height: (startDragPosition!.dy - currentDragPosition!.dy).abs(),
                      decoration: BoxDecoration(
                        color: Colors.green.withOpacity(0.3),
                        border: Border.all(color: Colors.green, width: 2),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Constructs a visual representation of a single [GardenPlot] on the layout canvas.
  ///
  
  /// @param plot The [GardenPlot] object to be rendered.
  /// @return A [Widget] representing the garden plot.
  Widget _buildPlotWidget(GardenPlot plot) {
    final Color plotColor = plot.plantName != null ? Colors.green.shade300 : Colors.brown.shade200;

    return GestureDetector(
      onTap: () {
        _showPlotOptions(plot);
      },
      child: Container(
        width: plot.width,
        height: plot.height,
        decoration: BoxDecoration(
          color: plotColor,
          border: Border.all(color: Colors.brown.shade800, width: 2),
          borderRadius: BorderRadius.circular(4),
        ),
        child: plot.plantName != null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.eco, color: Colors.green),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                      child: Text(
                        plot.plantName!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    if (plot.harvestDate != null)
                      Text(
                        "Harvest: ${plot.harvestDate!.month}/${plot.harvestDate!.day}",
                        textAlign: TextAlign.center,
                        style: const TextStyle(fontSize: 10),
                      ),
                  ],
                ),
              )
            : const Center(
                child: Text(
                  "Empty Plot\nTap to assign",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 12, color: Colors.black54),
                ),
              ),
      ),
    );
  }

  /// Displays a modal bottom sheet with options for interacting with a specific [GardenPlot].
  ///
  /// Users can choose to assign a plant, clear the assigned plant, or delete the plot.
  ///
  /// @param plot The [GardenPlot] for which options are to be displayed.
  /// @return void
  void _showPlotOptions(GardenPlot plot) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (plot.plantName == null)
                ListTile(
                  leading: const Icon(Icons.eco),
                  title: const Text('Assign Plant'),
                  onTap: () {
                    Navigator.pop(context);
                    _showPlantAssignmentDialog(plot);
                  },
                )
              else ...[
                ListTile(
                  leading: const Icon(Icons.info_outline),
                  title: Text('Current Plant: ${plot.plantName}'),
                  subtitle: plot.harvestDate != null
                      ? Text('Planted: ${plot.plantedDate!.month}/${plot.plantedDate!.day} | Harvest: ${plot.harvestDate!.month}/${plot.harvestDate!.day}')
                      : null,
                  onTap: () {}, // Make it non-tappable or show more info
                ),
                ListTile(
                  leading: const Icon(Icons.edit),
                  title: const Text('Change Plant'),
                  onTap: () {
                    Navigator.pop(context);
                    _showPlantAssignmentDialog(plot);
                  },
                ),
                ListTile(
                  leading: const Icon(Icons.clear),
                  title: const Text('Clear Plant from Plot'),
                  onTap: () {
                    Navigator.pop(context);
                    _clearPlot(plot);
                  },
                ),
              ],
              ListTile(
                leading: const Icon(Icons.delete_forever, color: Colors.red),
                title: const Text('Delete Plot', style: TextStyle(color: Colors.red)),
                onTap: () {
                  Navigator.pop(context);
                  _deletePlot(plot);
                },
              ),
            ],
          ),
        );
      },
    );
  }

  /// Displays a dialog for assigning a plant to a specific [GardenPlot].
  ///
  /// The user can select a plant from the [plantGuides] list, and the
  /// selected plant will be assigned to the given plot.
  ///
  /// @param plot The [GardenPlot] to which a plant will be assigned.
  /// @return void
  void _showPlantAssignmentDialog(GardenPlot plot) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Assign Plant to Plot'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: plantGuides.length,
              itemBuilder: (context, index) {
                final plant = plantGuides[index];
                return ListTile(
                  title: Text(plant.name),
                  onTap: () {
                    _assignPlantToPlot(plot, plant.name);
                    Navigator.pop(context);
                  },
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Cancel'),
            ),
          ],
        );
      },
    );
  }

  /// Displays a dialog presenting a harvest calendar for all planted plots.
  ///
  /// The calendar lists each plot's assigned plant, planted date, and projected harvest date.
  ///
  /// @return void
  void _showHarvestCalendar() {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Harvest Calendar'),
          content: SizedBox(
            width: double.maxFinite,
            child: ListView.builder(
              shrinkWrap: true,
              itemCount: gardenPlots.where((p) => p.plantName != null).length,
              itemBuilder: (context, index) {
                final plot = gardenPlots.where((p) => p.plantName != null).toList()[index];
                return ListTile(
                  title: Text(plot.plantName ?? 'N/A'),
                  subtitle: plot.plantedDate != null && plot.harvestDate != null
                      ? Text(
                          'Planted: ${plot.plantedDate!.month}/${plot.plantedDate!.day}/${plot.plantedDate!.year}\n'
                          'Harvest: ${plot.harvestDate!.month}/${plot.harvestDate!.day}/${plot.harvestDate!.year}')
                      : const Text('Dates not available'),
                );
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Close'),
            ),
          ],
        );
      },
    );
  }
}

/// A [CustomPainter] responsible for drawing a grid pattern on a canvas.
///
/// This painter is utilized to provide a visual grid background for the
/// garden layout planning interface, aiding in spatial organization.
class GridPainter extends CustomPainter {
  /// Paints the grid lines on the provided [canvas].
  ///
  /// @param canvas The [Canvas] on which to draw.
  /// @param size The [Size] of the canvas.
  /// @return void
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade300
      ..strokeWidth = 1.0;

    const double gridSize = 20.0; // Defines the size of each grid cell

    for (double i = 0; i < size.width; i += gridSize) {
      canvas.drawLine(Offset(i, 0), Offset(i, size.height), paint);
    }

    for (double i = 0; i < size.height; i += gridSize) {
      canvas.drawLine(Offset(0, i), Offset(size.width, i), paint);
    }
  }

  /// Determines whether the new delegate should repaint.
  ///
  /// This method indicates that the painter does not need to repaint
  /// unless the underlying configuration changes.
  ///
  /// @param oldDelegate The old [CustomPainter] delegate.
  /// @return A boolean value indicating whether a repaint is necessary.
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}