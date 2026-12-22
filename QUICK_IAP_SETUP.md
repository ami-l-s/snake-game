# Quick IAP Setup Guide - Nyoka's Trail

## 🚀 Fast Setup for Google Play Console

### Step 1: Access In-App Products

1. Go to [Google Play Console](https://play.google.com/console)
2. Select your app: **Nyoka's Trail** (com.amilabstech.nyokastrail)
3. Navigate to: **Monetize** → **In-app products**
4. Click **Create product**

---

### Step 2: Create County Map Products (46 products)

**Copy-paste this list when creating products:**

#### Lake Region & Western
- `map_1` - Siaya County - KSh 150
- `map_2` - Homa Bay County - KSh 150
- `map_3` - Kisii County - KSh 150
- `map_4` - Nyamira County - KSh 150
- `map_5` - Migori County - KSh 150
- `map_6` - Busia County - KSh 150
- `map_7` - Vihiga County - KSh 150
- `map_8` - Kakamega County - KSh 150
- `map_9` - Bungoma County - KSh 150

#### Rift Valley - South
- `map_10` - Kericho County - KSh 150
- `map_11` - Bomet County - KSh 150
- `map_12` - Nandi County - KSh 150
- `map_13` - Uasin Gishu County - KSh 150
- `map_14` - Trans-Nzoia County - KSh 150
- `map_15` - Elgeyo-Marakwet County - KSh 150
- `map_16` - West Pokot County - KSh 150
- `map_17` - Turkana County - KSh 150
- `map_18` - Baringo County - KSh 150
- `map_19` - Nakuru County - KSh 150
- `map_20` - Narok County - KSh 150
- `map_21` - Kajiado County - KSh 150

#### Central & Nairobi
- `map_22` - Nairobi County - KSh 150
- `map_23` - Kiambu County - KSh 150
- `map_24` - Murang'a County - KSh 150
- `map_25` - Nyandarua County - KSh 150
- `map_26` - Laikipia County - KSh 150
- `map_27` - Samburu County - KSh 150
- `map_28` - Nyeri County - KSh 150
- `map_29` - Kirinyaga County - KSh 150

#### Eastern
- `map_30` - Embu County - KSh 150
- `map_31` - Meru County - KSh 150
- `map_32` - Tharaka-Nithi County - KSh 150
- `map_33` - Isiolo County - KSh 150
- `map_34` - Marsabit County - KSh 150
- `map_35` - Machakos County - KSh 150
- `map_36` - Makueni County - KSh 150
- `map_37` - Kitui County - KSh 150
- `map_38` - Taita-Taveta County - KSh 150

#### Coast
- `map_39` - Kwale County - KSh 150
- `map_40` - Mombasa County - KSh 150
- `map_41` - Kilifi County - KSh 150
- `map_42` - Lamu County - KSh 150
- `map_43` - Tana River County - KSh 150

#### North Eastern
- `map_44` - Garissa County - KSh 150
- `map_45` - Wajir County - KSh 150
- `map_46` - Mandera County - KSh 150

---

### Step 3: Create Additional Products (7 products)

#### Premium Features
1. **Remove Ads**
   - Product ID: `remove_ads`
   - Name: Remove Ads
   - Type: **One-time purchase** (not consumable)
   - Price: **KSh 300**
   - Description: Remove all banner and interstitial ads permanently

2. **VIP Status**
   - Product ID: `snake_munchies_vip`
   - Name: VIP Status
   - Type: **One-time purchase**
   - Price: **KSh 500**
   - Description: Unlock VIP status with exclusive benefits and features

#### Spirit Crystals (Consumable)
3. **10 Crystals Pack**
   - Product ID: `coins_pack_10`
   - Name: 10 Spirit Crystals
   - Type: **Consumable** ⚠️
   - Price: **KSh 50**
   - Description: Purchase 10 Spirit Crystals for upgrades and abilities

4. **100 Crystals Pack**
   - Product ID: `coins_pack_100`
   - Name: 100 Spirit Crystals
   - Type: **Consumable** ⚠️
   - Price: **KSh 400**
   - Description: Purchase 100 Spirit Crystals for upgrades and abilities

#### Snake Skins
5. **Emerald Skin**
   - Product ID: `skin_1`
   - Name: Emerald Skin
   - Type: **One-time purchase**
   - Price: **KSh 100**
   - Description: Unlock the Emerald snake skin (green and gold colors)

6. **Purple Spirit Skin**
   - Product ID: `skin_2`
   - Name: Purple Spirit Skin
   - Type: **One-time purchase**
   - Price: **KSh 100**
   - Description: Unlock the Purple Spirit snake skin (purple and pink colors)

7. **Golden Skin**
   - Product ID: `skin_3`
   - Name: Golden Skin
   - Type: **One-time purchase**
   - Price: **KSh 100**
   - Description: Unlock the Golden snake skin (gold and bronze colors)

---

### Step 4: Product Type Selection ⚠️ IMPORTANT

When creating each product in Google Play Console:

#### For County Maps, Remove Ads, VIP, and Skins:
- Select: **One-time purchase** (not subscription, not consumable)
- These are permanent unlocks

#### For Crystal Packs ONLY:
- Select: **Consumable** 
- These can be purchased multiple times
- Only applies to: `coins_pack_10` and `coins_pack_100`

---

### Step 5: Set Product Status

After creating each product:
1. Review the product details
2. Click **Activate**
3. Wait for Google Play to process (usually instant)

---

### Step 6: Testing

Before releasing:

1. **Add test accounts** in Google Play Console:
   - Go to: Setup → License testing
   - Add test Gmail accounts
   
2. **Upload to Internal Testing**:
   - Build release AAB: `flutter build appbundle --release`
   - Upload to Internal Testing track
   
3. **Test purchases**:
   - Install from Play Store on test device
   - Make test purchases (won't be charged)
   - Verify unlocks work correctly
   
4. **Test restoration**:
   - Uninstall and reinstall app
   - Verify purchases are restored

---

## 📊 Product Summary

| Category | Count | Total Value |
|----------|-------|-------------|
| County Maps | 46 | KSh 6,900 |
| Remove Ads | 1 | KSh 300 |
| VIP Status | 1 | KSh 500 |
| Skins | 3 | KSh 300 |
| Crystal Packs | 2 | Unlimited |
| **TOTAL** | **53** | **KSh 8,000+** |

---

## ⚡ Bulk Create Tips

### Method 1: Manual (Recommended for first time)
Create products one by one following the steps above

### Method 2: CSV Import (If available)
Some Google Play Console accounts support bulk import via CSV

### Method 3: Google Play Developer API
For advanced users, automate creation with API calls

---

## 🔍 Verification Checklist

After creating all products:

- [ ] All 46 county maps created (map_1 to map_46)
- [ ] Remove Ads product created
- [ ] VIP Status product created
- [ ] 2 Crystal packs created (marked as consumable)
- [ ] 3 Skin products created
- [ ] All prices set correctly in KSh
- [ ] All products activated
- [ ] Test account added for testing
- [ ] App uploaded to Internal Testing track
- [ ] Test purchases completed successfully
- [ ] Purchase restoration verified

---

## 🐛 Common Issues

### "Product not found"
- Ensure product IDs match exactly (case-sensitive)
- Product must be activated in Play Console
- Wait a few hours after creating products

### "Item unavailable"
- App must be uploaded to at least Internal Testing track
- Signed with same keystore as release
- Test account must have access to Internal Testing

### Consumable not working
- Verify product type is set to "Consumable" (not One-time)
- Check autoConsume parameter in code
- Ensure completePurchase is called

---

## 📞 Need Help?

1. Check [Google Play Console Help](https://support.google.com/googleplay/android-developer)
2. Review [In-app billing documentation](https://developer.android.com/google/play/billing)
3. Check the full [IAP_CONFIGURATION.md](./IAP_CONFIGURATION.md) file

---

**Version**: 10.0.0+10  
**Package**: com.amilabstech.nyokastrail  
**Total Products**: 53  
**Setup Time**: ~30-60 minutes for all products
