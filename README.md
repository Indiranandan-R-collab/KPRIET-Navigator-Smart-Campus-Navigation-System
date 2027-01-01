# KPRIET Navigator

**Smart indoor and outdoor campus navigation for KPR Institute of Engineering and Technology**

<p align="center"><img src="images/phone-home.jpeg" width="260" alt="Home screen on phone"> <img src="images/phone-route.jpeg" width="260" alt="Route on phone"></p>

**Download:** [KPRIET-Navigator.apk](app/KPRIET-Navigator.apk) · [Location QR codes](qr-codes/KPRIET-location-QR-codes.pdf) · [Project summary](docs/KPRIET-Navigator-project-summary.pdf)

## Contents
[Overview](#overview) · [Screenshots](#screenshots) · [Problem and solution](#problem-and-solution) · [Features](#features) · [Architecture](#architecture) · [Campus map graph](#campus-map-graph) · [How it works](#how-it-works) · [Technology stack](#technology-stack) · [Map data](#map-data) · [Analysis](#analysis) · [Advantages](#advantages) · [Installation](#installation) · [Usage](#usage) · [Testing status](#testing-status) · [Limitations](#limitations) · [Future work](#future-work)

## Overview
KPRIET Navigator is an Android app that guides students, staff and visitors to classrooms, laboratories, offices and facilities. It covers outdoor paths and three floors, draws the shortest route, gives written and voice instructions, and follows the user with the phone's sensors.

## Screenshots
| Home | Search | Route | Settings |
|---|---|---|---|
|<img src="images/phone-home.jpeg" width="200" alt="home">|<img src="images/search.png" width="200" alt="search">|<img src="images/phone-route.jpeg" width="200" alt="route">|<img src="images/settings.png" width="200" alt="settings">|

*Home and Route are from a phone. Search and Settings were captured in a computer browser without background map tiles.*

## Problem and solution
| Problem | How the app addresses it |
|---|---|
| New students and visitors cannot find rooms | Search by name and follow a drawn route |
| GPS is weak inside buildings | Step detection, direction sensors and location QR codes |
| GPS cannot tell the floor | Floor-wise map, barometer (if present) and stair or lift links |
| Users take a wrong turn | Spoken warning and automatic rerouting where detectable |
| GPS drifts while standing | Standing-still lock |

## Features
| Feature | Description |
|---|---|
| Search | Find a place and set it as the destination |
| Shortest route | Dijkstra's algorithm over campus walking paths |
| Multi-floor | Routes by stairs, or by lift if selected |
| Voice guidance | Spoken turn-by-turn instructions |
| Live tracking | Accelerometer steps, direction sensors and GPS |
| QR positioning | Scan a code to set the exact location |
| Rerouting | Off-path (outdoor), wrong way, and walking away after arrival |
| Clean map | All named places before a route; only From and To during a route |
| Calibration | Personal step length from a 10 m walk |

## Architecture
```mermaid
flowchart LR
  S[Accelerometer, direction, barometer] --> N[Android layer]
  G[GPS] --> N
  C[Camera] --> Q[QR scanner]
  N --> T[Position tracking]
  Q --> T
  M[Campus map data] --> R[Dijkstra routing]
  R --> T
  T --> U[Map, arrow and voice]
```

## Campus map graph
Walking paths (lines) and places (dots), drawn from the map data.

### Ground floor and outdoor
<img src="images/map-floor0.png" width="700" alt="Ground floor and outdoor map graph">

### First floor
<img src="images/map-floor1.png" width="700" alt="First floor map graph">

### Second floor
<img src="images/map-floor2.png" width="700" alt="Second floor map graph">

## How it works
1. The user selects **From** and **To** (or uses live location or a QR code).
2. The shortest path is calculated over the walking-path network.
3. Three rhythmic steps confirm walking; the arrow then moves with each step.
4. Corners, floor changes and GPS fixes correct the position.
5. If the user leaves the route, a new one is calculated where this can be detected.

| Situation | Behaviour |
|---|---|
| Outdoors, off the path | Reroutes after three GPS fixes more than 15 m away (more if accuracy is poor) |
| Walking the wrong way | Warns; after six steps switches route if another way lies ahead |
| Arrived, then walked away outdoors | Guides back beyond about 20 m |
| Standing still | GPS cannot move the arrow unless it shows clear travel or, before a route, much better accuracy |

## Technology stack
| Layer | Technology |
|---|---|
| App | Android (package `in.kpriet.nav`), WebView interface |
| Interface | HTML, CSS, JavaScript |
| Map | Leaflet with OpenStreetMap tiles |
| Routing | Dijkstra (stair cost 8, lift cost 12) |
| QR | jsQR; code format `KPRIET:<number>` |
| Map data | GeoJSON (EPSG:4326) |

## Map data
| Floor | Places | Walking paths |
|---|---|---|
| Ground and outdoor | 35 | 49 |
| First | 26 | 31 |
| Second | 27 | 30 |
| **Total** | **88** | **110** |

The app also keeps two earlier outdoor path links and room outlines that are not in these files.

## Analysis
A design comparison with other ways of finding a place. It is not a measured benchmark.

| Criterion | Asking or sign boards | General map apps | KPRIET Navigator |
|---|---|---|---|
| Room-level destinations | Limited | Depends on published indoor maps | Yes, for mapped places |
| Campus footpaths | Local knowledge | May be incomplete | Drawn for this campus |
| Floor-wise routes | Limited | Only where indoor maps exist | Three floors |
| Indoor position correction | No | Depends on venue support | QR codes |
| Upkeep | Replace signs | By the provider | Edit map data and rebuild |

| Strengths | Weaknesses |
|---|---|
| Campus-specific, uses only the phone and printed codes | Indoor position can drift |
| **Opportunities** | **Risks** |
| Events, accessibility routes, more blocks | Map becomes outdated if rooms change; sensor quality varies between phones |

## Advantages
- No beacons or Wi-Fi positioning hardware to install.
- Routing runs on the phone; internet is needed for background map tiles.
- QR codes are inexpensive to print and replace.
- Voice guidance reduces the need to look at the screen.
- Map data is in an open format that can be edited in GIS tools such as QGIS.

## Installation
1. Download `app/KPRIET-Navigator.apk` on an Android 7.0 or later phone.
2. Allow installation from this source when Android asks. Uninstall any differently signed older copy first.
3. Allow location, camera and physical activity permissions.

## Usage
| Step | Action |
|---|---|
| 1 | Calibrate step length under **Settings** |
| 2 | Choose **From** and **To** |
| 3 | Tap **Show route** and follow the instructions |
| 4 | Scan a QR code if the position drifts |
| 5 | Tap **End** to stop |

## Repository structure
| Folder | Contents |
|---|---|
| `app/` | Installable APK |
| `qr-codes/` | 85 printable location codes |
| `docs/` | Project summary PDF |
| `map-data/` | GeoJSON layers and metadata |
| `source/` | Apktool project: web code in `assets/`, Android code as smali |

## Build from source
Requires Java, Apktool, zipalign and apksigner. Use your own signing key.
```bash
apktool b source -o unsigned.apk
zipalign -f 4 unsigned.apk aligned.apk
apksigner sign --ks your-key.jks --out KPRIET-Navigator.apk aligned.apk
```

## Location QR codes
Scan these inside the app with **Scan QR**.

<img src="images/qr-01.png" width="600" alt="QR codes page 1">

<details><summary>Show the other 14 pages</summary>

<img src="images/qr-02.png" width="600" alt="QR codes">
<img src="images/qr-03.png" width="600" alt="QR codes">
<img src="images/qr-04.png" width="600" alt="QR codes">
<img src="images/qr-05.png" width="600" alt="QR codes">
<img src="images/qr-06.png" width="600" alt="QR codes">
<img src="images/qr-07.png" width="600" alt="QR codes">
<img src="images/qr-08.png" width="600" alt="QR codes">
<img src="images/qr-09.png" width="600" alt="QR codes">
<img src="images/qr-10.png" width="600" alt="QR codes">
<img src="images/qr-11.png" width="600" alt="QR codes">
<img src="images/qr-12.png" width="600" alt="QR codes">
<img src="images/qr-13.png" width="600" alt="QR codes">
<img src="images/qr-14.png" width="600" alt="QR codes">
<img src="images/qr-15.png" width="600" alt="QR codes">

</details>

## Testing status
| Test | Status |
|---|---|
| Step detection (simulated walking) | Done |
| Routes from Gate 01 | Done |
| QR codes read by the app's scanner library | Done, 85 of 85 |
| Standing-still lock on a phone | Reported working |
| Place dots and automatic rerouting on a phone | Pending |

## Limitations
- No route yet to Women WC or Boys Hostel; paths must be added to the map.
- Indoors, a wrong corridor may not be detected.
- Shaking the phone in a walking rhythm can move the arrow.

## Future work
- Field testing with position error measurements
- Wheelchair-friendly routes
- Tamil voice guidance
- Bluetooth or Wi-Fi indoor positioning

## Credits
Map tiles © [OpenStreetMap](https://www.openstreetmap.org/copyright) contributors. Uses [Leaflet](https://leafletjs.com) (BSD-2-Clause) and [jsQR](https://github.com/cozmo/jsQR) (Apache-2.0).
