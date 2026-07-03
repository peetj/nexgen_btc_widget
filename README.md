# NexGen BTC Widget

A minimal, frameless Bitcoin price widget for Windows 11 that sits on your desktop background with no chrome.

## Features

- Frameless, transparent window that integrates seamlessly with your desktop background
- Real-time Bitcoin price fetching from CoinGecko API
- Support for multiple fiat currencies (USD, EUR, GBP, etc.)
- Theme integration with existing NexGen themes
- Automatic price updates every 60 seconds
- Drag-to-move functionality
- Error handling for network issues
- Extensible asset management system for future cryptocurrencies

## Dependencies

- Qt6 Core, Widgets, Network
- NexGen Qt System Library (nexgen_qt_sys)
- NexGen Theme Library (nexgen_qt_themeset)

## Building

```bash
mkdir build
cd build
cmake ..
make
```

## Future Enhancements

- Support for additional cryptocurrencies
- Customizable update intervals
- Multiple widget instances
- Notification system for price alerts
- Historical price charts

## License

MIT