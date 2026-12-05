name: parus_app
description: PaRUS Sailing Telemetry
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'

dependencies:
  flutter:
    sdk: flutter
  geolocator: ^13.0.0
  sensors_plus: ^6.0.0
  web_socket_channel: ^3.0.0
  http: ^1.2.0
  path_provider: ^2.1.0

flutter:
  uses-material-design: true