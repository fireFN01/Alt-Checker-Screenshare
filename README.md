# Alt-Checker-Screenshare
© Developed by fireFN, Alt-Checker is a Utility tool scans files and detect all username. 🔥

🌍 You can choose the language yourself: English, Italian, or Russian.
To download the tool, you can go [here.](https://github.com/fireFN01/Alt-Checker-Screenshare/releases)

Alt-Checker-Screenshare is a Windows desktop utility with two features: a local Minecraft profile and client scanner, and a hardware-based ID generator.

![Schermata iniziale](screenshot/schermata.png)

### Alt Checker and Client Finder

Searches local files and folders for Minecraft profile names and Discord usernames found in local Discord caches, and identifies supported Minecraft launchers and clients. A separate Journal button shows retained USN Journal records for launcher log files (such as `latest.log` and rotated `.log.gz` `.json` files), with the recorded deletion time and journal status; these records stay out of the regular Alt results. A local baseline lets later scans report when the journal ID changes or older records have expired. A detected reset is bounded by the previous and current scan times; the exact reset time cannot be recovered. The journal cannot reveal deletions outside its retained history, and unsupported or inaccessible volumes are reported in the Journal view. You can optionally enter a name to highlight matching results, switch between Easy and Advanced views, open a result's location, and copy findings to the clipboard.


![Risultati della scansione](screenshot/scan.png)

### Hardware ID

Reads available CPU, motherboard, BIOS, and disk serial values locally and hashes them to generate an ID. You can enter a nickname and copy it together with the ID. Some hardware may not provide readable serial values, which can make the generated ID less reliable.


![Controllo ID](screenshot/id.png)

## Privacy

The scanner reads local profile, log, and client-installation files to produce its results. The ID feature reads hardware identifiers to generate an ID. The application also includes a separate Discord submission feature for sending a nickname and generated ID. Review the source and verify the build before running or distributing the application.

Do not publish screenshots that reveal usernames, generated IDs, personal file paths, or other identifying information. Blur or remove those details first.

## Screenshots

Create a `screenshot` folder beside this README and place the images there using the filenames shown above. If you choose different filenames, update the corresponding image links in this document.

