# InvestSuite Challenge

> **IMPORTANT:** This repo contains both the mobile app and a localhost gRPC server (`bin/server.dart`) that the app relies on.  
> Therefore, the app **HAS to be run on a simulator** to connect to the localhost server instance.

---

## 🚀 Quick Start

You can start everything by running the **`InvestSuite: FullStack` VSCode launch configuration**.

Alternatively, run the server manually from the repo root **before running the mobile app**:

```sh
dart bin/server.dart
```
---

## 🔗 gRPC & Protobuf Implementation

This project simulates a **full-stack financial application** using strict typing contract-first design:

- **Proto Definitions:**  
  All data models (Assets, PriceHistory, Money) are defined in `.proto` files, acting as the single source of truth for the API contract.

- **Localhost Server:**  
  `bin/server.dart` implements a real gRPC server extending the generated `PortfolioServiceBase`.  
  It generates dynamic mock data on-the-fly and serves it over HTTP/2, simulating a real backend environment.

- **Strict Typing:**  
  The Flutter app consumes the generated Dart classes directly.  
  There is **no manual JSON parsing** — data flows from the server to the UI widgets (like the chart and asset list) as strictly typed Proto objects.

- **Client-Server Communication:**  
  The app establishes a `ClientChannel` to talk to the local server, handling connection states and network latency simulation.

---

## 🏛 Architecture

The app follows **Modular Clean Architecture**.

- **Dependency Injection:**  
  Handled by `injectable` to avoid registration order bugs and hurdles.

- **Modularity:**  
  Achieved with **pub workspaces** and **injectable/autoroute per-module configs**.

- **State Management:**  
  Handled by **cubits**.

