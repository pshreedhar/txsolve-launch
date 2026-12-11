# TxSolve Apps iOS project

Home screen has two buttons:
- StockRoI → https://www.txsolve.com/stockroi99
- DeepPocket → https://www.txsolve.com/testdp

Both pages open inside a native WKWebView.

Features configured: JavaScript; persistent website data store for cookies and local/session storage; inline HTML5 media; back/forward swipe; JavaScript alert/confirm/prompt; target=_blank/window.open handling; external app URL schemes; native WebKit file picker; downloads to temporary app storage; camera/microphone capture permission delegation on iOS 15+.

iOS permissions always remain subject to user consent, and website behavior is subject to WebKit/iOS security restrictions.

## Build
Open TxSolve.xcodeproj in Xcode on a supported Mac. Select the project target, choose your Apple Account's Personal Team under Signing & Capabilities, connect your iPhone and Build & Run. To export an IPA, use Product → Archive → Distribute App and select an available signing/distribution method.

A free Apple Account supports personal development signing but provisioning generally expires after 7 days, requiring reinstall/re-sign. It is not a permanent general-purpose sideloading certificate.

Deployment target: iOS 14.0. Use a recent Xcode/iOS SDK for iPhone 14–17 testing.
