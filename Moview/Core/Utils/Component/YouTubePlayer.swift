//
//  YouTubePlayer.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 11/12/26.
//

import SwiftUI
import WebKit

struct YouTubePlayer: UIViewRepresentable {
  let videoKey: String

  private var html: String {
    """
    <!DOCTYPE html>
    <html>
    <head>
      <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1">
      <style>
        html, body { margin: 0; padding: 0; background: #000; height: 100%; }
        iframe { position: absolute; inset: 0; width: 100%; height: 100%; border: 0; }
      </style>
    </head>
    <body>
      <iframe
        src="https://www.youtube.com/embed/\(videoKey)?playsinline=1&rel=0&modestbranding=1"
        allow="accelerometer; autoplay; encrypted-media; picture-in-picture"
        allowfullscreen>
      </iframe>
    </body>
    </html>
    """
  }

  private func makeWebView() -> WKWebView {
    let config = WKWebViewConfiguration()
    config.allowsInlineMediaPlayback = true
    config.mediaTypesRequiringUserActionForPlayback = [.all]

    let webView = WKWebView(frame: .zero, configuration: config)
    webView.scrollView.isScrollEnabled = false
    webView.isOpaque = false
    webView.backgroundColor = .black
    return webView
  }

  private func load(_ webView: WKWebView) {
    // baseURL matters: without it YouTube can reject the embed (error 152/153)
    webView.loadHTMLString(html, baseURL: URL(string: "https://www.youtube.com"))
  }

  func makeUIView(context: Context) -> WKWebView {
    let webView = makeWebView()
    load(webView)
    return webView
  }

  func updateUIView(_ webView: WKWebView, context: Context) { }
}
