# `cs_nerva_flutter_libs_platform_interface`
A common platform interface for the 
[`cs_nerva`](https://pub.dev/packages/cs_nerva) plugin.

# Usage
To implement a new platform-specific implementation of `cs_nerva`, extend 
`CsNervaFlutterLibsPlatform` with an implementation that performs the 
platform-specific behavior, and when you register your plugin, set the default 
`CsNervaFlutterLibsPlatform` by calling 
`CsNervaFlutterLibsPlatform.instance = CsNervaFlutterLibsPlatform()`.
