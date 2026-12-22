'use strict';
if (window.App) {
  const send = m => App.postMessage(JSON.stringify(m));
  let adDone = null, buyDone = null;
  const ad = (type, done) => { adDone = done; send({ type }); };
  window.NativeAds = { interstitial: d => ad('interstitial', d), rewarded: d => ad('rewarded', d) };
  window.NativeStore = { buy: (id, done) => { buyDone = done; send({ type: 'buy', id }); } };
  window._ad = ok => { const d = adDone; adDone = null; if (d) d(ok); };
  window._bought = ok => { const d = buyDone; buyDone = null; if (d) d(ok); };
  
  // Enhanced IAP restore handler with new product structure
  window._restore = id => {
    console.log('Restoring purchase:', id);
    
    // Handle Remove Ads (replaces old premium)
    if (id === 'remove_ads') {
      S.premium = 1;
      document.body.classList.add('premium');
    }
    
    // Handle VIP Status
    if (id === 'snake_munchies_vip') {
      S.vip = 1;
    }
    
    // Handle Skins (skin_1, skin_2, skin_3)
    if (id.startsWith('skin_')) {
      const skinIndex = parseInt(id.split('_')[1]);
      if (skinIndex >= 1 && skinIndex <= 3) {
        S.skins[skinIndex] = 1;
      }
    }
    
    // Handle County Maps (map_1 to map_46)
    if (id.startsWith('map_')) {
      const countyId = parseInt(id.split('_')[1]);
      if (countyId >= 1 && countyId <= 46) {
        (S.own = S.own || {})[countyId] = 1;
      }
    }
    
    // Handle Consumable Crystal Packs (coins_pack_10, coins_pack_100)
    if (id.startsWith('coins_pack_')) {
      const amount = parseInt(id.split('_')[2]);
      if (amount === 10 || amount === 100) {
        S.crystals += amount;
      }
    }
    
    save();
    document.body.classList.toggle('premium', !!S.premium);
  };
  
  window.open = url => { send({ type: 'open', url }); return {}; };
  document.addEventListener('click', e => {
    const a = e.target.closest('a[href^="http"]');
    if (a && !e.defaultPrevented) { e.preventDefault(); window.open(a.href); }
  });
  const tell = () => send({ type: 'premium', on: document.body.classList.contains('premium') });
  new MutationObserver(tell).observe(document.body, { attributes: true, attributeFilter: ['class'] });
  tell();
  document.body.classList.add('native');
  document.head.insertAdjacentHTML('beforeend', '<style>#side,#banner{display:none!important}#app{padding-left:0!important;height:100%!important}body.native:not(.playing) #stage{width:min(96vw,680px)!important}body.native.playing #hud,body.native.playing #stage{width:min(96vw,calc(100dvh - 310px),680px)!important}</style>');
  dispatchEvent(new Event('resize'));
}
