// Nyoka's Trail - Complete IAP Product Configuration
// 47 counties (0=free, 1-46=paid) + 7 additional products = 53 total products

const IAP_PRODUCTS = {
  // County Maps (map_1 to map_46) - Kisumu (0) is free
  counties: [
    { id: 0, name: 'Kisumu', productId: null, free: true },
    { id: 1, name: 'Siaya', productId: 'map_1', price: 150 },
    { id: 2, name: 'Homa Bay', productId: 'map_2', price: 150 },
    { id: 3, name: 'Kisii', productId: 'map_3', price: 150 },
    { id: 4, name: 'Nyamira', productId: 'map_4', price: 150 },
    { id: 5, name: 'Migori', productId: 'map_5', price: 150 },
    { id: 6, name: 'Busia', productId: 'map_6', price: 150 },
    { id: 7, name: 'Vihiga', productId: 'map_7', price: 150 },
    { id: 8, name: 'Kakamega', productId: 'map_8', price: 150 },
    { id: 9, name: 'Bungoma', productId: 'map_9', price: 150 },
    { id: 10, name: 'Kericho', productId: 'map_10', price: 150 },
    { id: 11, name: 'Bomet', productId: 'map_11', price: 150 },
    { id: 12, name: 'Nandi', productId: 'map_12', price: 150 },
    { id: 13, name: 'Uasin Gishu', productId: 'map_13', price: 150 },
    { id: 14, name: 'Trans-Nzoia', productId: 'map_14', price: 150 },
    { id: 15, name: 'Elgeyo-Marakwet', productId: 'map_15', price: 150 },
    { id: 16, name: 'West Pokot', productId: 'map_16', price: 150 },
    { id: 17, name: 'Turkana', productId: 'map_17', price: 150 },
    { id: 18, name: 'Baringo', productId: 'map_18', price: 150 },
    { id: 19, name: 'Nakuru', productId: 'map_19', price: 150 },
    { id: 20, name: 'Narok', productId: 'map_20', price: 150 },
    { id: 21, name: 'Kajiado', productId: 'map_21', price: 150 },
    { id: 22, name: 'Nairobi', productId: 'map_22', price: 150 },
    { id: 23, name: 'Kiambu', productId: 'map_23', price: 150 },
    { id: 24, name: "Murang'a", productId: 'map_24', price: 150 },
    { id: 25, name: 'Nyandarua', productId: 'map_25', price: 150 },
    { id: 26, name: 'Laikipia', productId: 'map_26', price: 150 },
    { id: 27, name: 'Samburu', productId: 'map_27', price: 150 },
    { id: 28, name: 'Nyeri', productId: 'map_28', price: 150 },
    { id: 29, name: 'Kirinyaga', productId: 'map_29', price: 150 },
    { id: 30, name: 'Embu', productId: 'map_30', price: 150 },
    { id: 31, name: 'Meru', productId: 'map_31', price: 150 },
    { id: 32, name: 'Tharaka-Nithi', productId: 'map_32', price: 150 },
    { id: 33, name: 'Isiolo', productId: 'map_33', price: 150 },
    { id: 34, name: 'Marsabit', productId: 'map_34', price: 150 },
    { id: 35, name: 'Machakos', productId: 'map_35', price: 150 },
    { id: 36, name: 'Makueni', productId: 'map_36', price: 150 },
    { id: 37, name: 'Kitui', productId: 'map_37', price: 150 },
    { id: 38, name: 'Taita-Taveta', productId: 'map_38', price: 150 },
    { id: 39, name: 'Kwale', productId: 'map_39', price: 150 },
    { id: 40, name: 'Mombasa', productId: 'map_40', price: 150 },
    { id: 41, name: 'Kilifi', productId: 'map_41', price: 150 },
    { id: 42, name: 'Lamu', productId: 'map_42', price: 150 },
    { id: 43, name: 'Tana River', productId: 'map_43', price: 150 },
    { id: 44, name: 'Garissa', productId: 'map_44', price: 150 },
    { id: 45, name: 'Wajir', productId: 'map_45', price: 150 },
    { id: 46, name: 'Mandera', productId: 'map_46', price: 150 }
  ],
  
  // Additional game products
  extras: {
    removeAds: { productId: 'remove_ads', name: 'Remove Ads', price: 300, type: 'non-consumable' },
    vipStatus: { productId: 'snake_munchies_vip', name: 'VIP Status', price: 500, type: 'non-consumable' },
    coins10: { productId: 'coins_pack_10', name: '10 Spirit Crystals', price: 50, type: 'consumable', amount: 10 },
    coins100: { productId: 'coins_pack_100', name: '100 Spirit Crystals', price: 400, type: 'consumable', amount: 100 },
    skin1: { productId: 'skin_1', name: 'Emerald Skin', price: 100, type: 'non-consumable' },
    skin2: { productId: 'skin_2', name: 'Purple Spirit Skin', price: 100, type: 'non-consumable' },
    skin3: { productId: 'skin_3', name: 'Golden Skin', price: 100, type: 'non-consumable' }
  }
};

// Get all product IDs for querying the store
function getAllProductIds() {
  const countyIds = IAP_PRODUCTS.counties
    .filter(c => c.productId !== null)
    .map(c => c.productId);
  
  const extraIds = Object.values(IAP_PRODUCTS.extras)
    .map(e => e.productId);
  
  return [...countyIds, ...extraIds];
}

// Get product info by ID
function getProductInfo(productId) {
  // Check counties
  const county = IAP_PRODUCTS.counties.find(c => c.productId === productId);
  if (county) {
    return {
      type: 'county',
      id: county.id,
      name: county.name,
      price: county.price
    };
  }
  
  // Check extras
  const extra = Object.values(IAP_PRODUCTS.extras).find(e => e.productId === productId);
  if (extra) {
    return {
      type: 'extra',
      name: extra.name,
      price: extra.price,
      consumable: extra.type === 'consumable',
      amount: extra.amount
    };
  }
  
  return null;
}

// Export for use in other scripts
if (typeof window !== 'undefined') {
  window.IAP_PRODUCTS = IAP_PRODUCTS;
  window.getAllProductIds = getAllProductIds;
  window.getProductInfo = getProductInfo;
}
