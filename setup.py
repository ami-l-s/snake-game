# Run once from this folder: python setup.py
import pathlib, shutil, subprocess
flutter = shutil.which('flutter') or exit('Install Flutter first')
subprocess.run([flutter, 'create', '.', '--platforms=android', '--org', 'com.amilabstech'], check=True)
m = pathlib.Path('android/app/src/main/AndroidManifest.xml')
t = m.read_text()
if 'gms.ads.APPLICATION_ID' not in t:
    # Google's TEST app ID. Replace with your AdMob app ID before release.
    t = t.replace('</application>', '  <meta-data android:name="com.google.android.gms.ads.APPLICATION_ID" android:value="ca-app-pub-3940256099942544~3347511713"/>\n    </application>')
    t = t.replace('<application', '<uses-permission android:name="android.permission.INTERNET"/>\n    <application', 1)
    m.write_text(t)
subprocess.run([flutter, 'pub', 'get'], check=True)
print('Done. Now run: flutter run')
