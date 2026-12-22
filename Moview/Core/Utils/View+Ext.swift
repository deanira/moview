//
//  View+Ext.swift
//  Moview
//
//  Created by Deanira Fadrinaldi on 22/12/26.
//

import SwiftUI

private struct StaggeredAppearModifier: ViewModifier {
  let index: Int
  @Environment(\.accessibilityReduceMotion) private var reduceMotion
  @State private var isVisible = false

  func body(content: Content) -> some View {
    content
      .opacity(isVisible ? 1 : 0)
      .offset(y: isVisible || reduceMotion ? 0 : 28)
      .scaleEffect(isVisible || reduceMotion ? 1 : 0.94)
      .blur(radius: isVisible || reduceMotion ? 0 : 6)
      .onAppear {
        guard !isVisible else { return }
        withAnimation(Motion.bouncy.delay(Motion.staggerDelay(for: index))) {
          isVisible = true
        }
      }
  }
}

extension View {
  /// Springs the view in with a small per-index delay.
  func staggeredAppear(index: Int) -> some View {
    modifier(StaggeredAppearModifier(index: index))
  }

  /// Subtle depth effect as compact cards scroll in and out of the viewport.
  /// Only for views shorter than the screen: tall views never become fully
  /// visible, so they would stay scaled down. No blur, to keep text crisp.
  func scrollDepthEffect() -> some View {
    scrollTransition(.interactive.threshold(.visible(0.4)), axis: .vertical) { content, phase in
      content
        .scaleEffect(phase.isIdentity ? 1 : 0.94)
        .opacity(phase.isIdentity ? 1 : 0.6)
    }
  }
}

enum Motion {
    static let bouncy = Animation.spring(response: 0.48, dampingFraction: 0.66)
    static let snappy = Animation.snappy(duration: 0.28)
    static let smooth = Animation.smooth(duration: 0.45)
    static let gentle = Animation.spring(response: 0.7, dampingFraction: 0.85)

    private static let staggerStep = 0.045
    private static let staggerLimit = 12

    /// Delay for list entrance animations; only the first screenful is staggered.
    static func staggerDelay(for index: Int) -> Double {
        index < staggerLimit ? Double(index) * staggerStep : 0
    }
}
