# DPI Engine - Multi-threaded Deep Packet Inspection

A high-performance C++ DPI engine capable of real-time protocol parsing, SNI extraction from TLS handshakes, and application-level traffic blocking.

## Features
- **Multi-threaded Architecture**: Uses Load Balancer and Fast Path thread pools for high throughput.
- **Deep Packet Inspection**: Extracts domain names (SNI) from encrypted HTTPS traffic.
- **Blocking Rules**: Block traffic by Application (YouTube, Spotify, etc.), IP Address, or Domain.
- **Detailed Reporting**: Generates comprehensive statistics on application distribution and thread performance.

## Prerequisites
- **Compiler**: GCC 7.0+ (C++17 support required).
- **Python**: 3.x (for generating test data).
- **Wireshark**: Recommended for viewing output `.pcap` files.

## Quick Start (Windows)
1. Run `run_dpi.bat` for a menu-driven interface.
2. Select **Option 1** to build.
3. Select **Option 2** to generate test data.
4. Select **Option 3** to run the analysis.

## Core Components
- `src/dpi_mt.cpp`: Main multi-threaded engine logic.
- `src/sni_extractor.cpp`: TLS/SSL handshake parser.
- `src/packet_parser.cpp`: Layer 2-4 protocol parsing.
- `src/pcap_reader.cpp`: Binary PCAP file handler.
