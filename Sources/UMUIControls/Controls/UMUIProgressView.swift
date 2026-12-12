import AppKit
import QuartzCore
import SwiftUI

/// Defines the visual configuration for the custom progress wheel.
/// It allows customizing the tint color and adapts seamlessly to different sizes.
@available(macOS 11.0, *)
public struct UMUIProgressViewStyle {
	/// The primary color of the progress indicators. Defaults to gray if nil, falls back to accentColor.
	public var tintColor : Color?
	
	/// Public initializer to allow external configuration of the style.
	/// - Parameter tintColor: An optional custom color for the wheels.
	public init (tintColor : Color? = nil) {
		self.tintColor = tintColor
	}
}

/// A custom indeterminate progress indicator featuring concentric animated wheels.
/// This view contains strictly graphical components and no text elements.
///
/// The wheels are Core Animation layers: the render server turns them, so a spinner on screen costs the
/// app no CPU. Anything SwiftUI animates per frame (a TimelineView, a repeatForever animation) runs a
/// layout and a commit of the whole window on the main thread at every refresh, and a small spinner left
/// running was enough to keep it about half busy in a large window. It also lends no transaction to the
/// views around it, as a repeatForever animation started from onAppear would.
@available(macOS 11.0, *)
public struct UMUIProgressView : View {
	/// The visual configuration style containing color preferences.
	public var style : UMUIProgressViewStyle
	
	/// Public initializer to create the progress wheel with a specific style.
	/// - Parameter style: The style configuration, defaults to a standard instance.
	public init (style : UMUIProgressViewStyle = UMUIProgressViewStyle ()) {
		self.style = style
	}
	
	/// The body definition of the SwiftUI View.
	public var body : some View {
		UMUIProgressWheels (color : NSColor (style.tintColor ?? Color.gray))
			.frame (
				idealWidth : 10,
				maxWidth : .infinity,
				idealHeight : 10,
				maxHeight : .infinity
			)
	}
}

/// Bridges the layer-backed wheels into SwiftUI.
@available(macOS 11.0, *)
private struct UMUIProgressWheels : NSViewRepresentable {
	let color : NSColor
	
	func makeNSView (context : Context) -> UMUIProgressWheelsView {
		UMUIProgressWheelsView (color : color)
	}
	
	func updateNSView (_ view : UMUIProgressWheelsView, context : Context) {
		view.color = color
	}
}

/// The two concentric wheels, sized to the bounds and turned by Core Animation.
@available(macOS 11.0, *)
final class UMUIProgressWheelsView : NSView {
	/// Seconds for one full turn of the outer wheel, clockwise.
	private static let outerPeriod : Double = 2.0
	
	/// Seconds for one full turn of the inner wheel, in the opposite direction
	/// (about 1.5 times the speed of the outer one).
	private static let innerPeriod : Double = 1.33
	
	private static let animationKey = "spin"
	
	private let ring = CAShapeLayer ()
	private let outerWheel = CAShapeLayer ()
	private let innerWheel = CAShapeLayer ()
	
	var color : NSColor {
		didSet {
			if color != oldValue {
				applyColors ()
			}
		}
	}
	
	init (color : NSColor) {
		self.color = color
		super.init (frame : .zero)
		wantsLayer = true
		
		outerWheel.strokeEnd = 0.3
		innerWheel.strokeEnd = 0.4
		
		for wheel in [ring, outerWheel, innerWheel] {
			wheel.fillColor = nil
			wheel.lineCap = .round
			layer?.addSublayer (wheel)
		}
		applyColors ()
	}
	
	@available(*, unavailable)
	required init? (coder : NSCoder) {
		fatalError ("init(coder:) is not supported")
	}
	
	/// Purely decorative: clicks go to whatever holds the spinner, a button for instance.
	override func hitTest (_ point : NSPoint) -> NSView? {
		nil
	}
	
	override func layout () {
		super.layout ()
		
		let size = min (bounds.width, bounds.height)
		guard size > 0 else { return }
		
		// Dynamically adjust stroke width based on the allocated view size.
		// When there is room, the strokes grow with the view and the inner wheel moves closer to the outer one,
		// leaving the middle free (e.g. for a percentage label laid over it).
		let isRoomy = size >= 48
		let outerStroke : CGFloat = isRoomy ? min (size * 0.07, 8.0) : (size > 24 ? 3.0 : 1.5)
		let innerStroke : CGFloat = isRoomy ? outerStroke * 2.0 / 3.0 : (size > 24 ? 2.0 : 1.0)
		let innerInset = size * (isRoomy ? 0.15 : 0.25)
		let square = CGRect (x : 0, y : 0, width : size, height : size)
		
		withoutImplicitAnimations {
			for wheel in [ring, outerWheel, innerWheel] {
				wheel.bounds = square
				wheel.position = CGPoint (x : bounds.midX, y : bounds.midY)
			}
			ring.path = CGPath (ellipseIn : square, transform : nil)
			outerWheel.path = ring.path
			innerWheel.path = CGPath (
				ellipseIn : square.insetBy (dx : innerInset, dy : innerInset),
				transform : nil
			)
			ring.lineWidth = outerStroke
			outerWheel.lineWidth = outerStroke
			innerWheel.lineWidth = innerStroke
		}
	}
	
	/// Core Animation drops the animations of a layer that leaves the window, so they start here.
	override func viewDidMoveToWindow () {
		super.viewDidMoveToWindow ()
		
		guard window != nil else {
			outerWheel.removeAnimation (forKey : Self.animationKey)
			innerWheel.removeAnimation (forKey : Self.animationKey)
			return
		}
		updateScale ()
		spin (outerWheel, period : Self.outerPeriod, clockwise : true)
		spin (innerWheel, period : Self.innerPeriod, clockwise : false)
	}
	
	override func viewDidChangeBackingProperties () {
		super.viewDidChangeBackingProperties ()
		updateScale ()
	}
	
	/// Layers hold fixed colors: dynamic ones are resolved again when light and dark mode switch.
	override func viewDidChangeEffectiveAppearance () {
		super.viewDidChangeEffectiveAppearance ()
		applyColors ()
	}
	
	private func applyColors () {
		effectiveAppearance.performAsCurrentDrawingAppearance {
			// Through CGColor, so that the opacity multiplies the alpha the color already has.
			let base = color.cgColor
			withoutImplicitAnimations {
				ring.strokeColor = base.copy (alpha : base.alpha * 0.2)
				outerWheel.strokeColor = base
				innerWheel.strokeColor = base.copy (alpha : base.alpha * 0.7)
			}
		}
	}
	
	private func updateScale () {
		let scale = window?.backingScaleFactor ?? 2
		withoutImplicitAnimations {
			for wheel in [ring, outerWheel, innerWheel] {
				wheel.contentsScale = scale
			}
		}
	}
	
	/// The starting angle is read off the clock: a spinner that is rebuilt carries on from where it was,
	/// and all the spinners on screen turn together.
	private func spin (_ wheel : CALayer, period : Double, clockwise : Bool) {
		let turn = (clockwise ? -2.0 : 2.0) * Double.pi
		let phase = CACurrentMediaTime ().truncatingRemainder (dividingBy : period) / period
		let animation = CABasicAnimation (keyPath : "transform.rotation.z")
		animation.fromValue = turn * phase
		animation.toValue = turn * (phase + 1)
		animation.duration = period
		animation.repeatCount = .infinity
		animation.isRemovedOnCompletion = false
		wheel.add (animation, forKey : Self.animationKey)
	}
	
	private func withoutImplicitAnimations (_ changes : () -> Void) {
		CATransaction.begin ()
		CATransaction.setDisableActions (true)
		changes ()
		CATransaction.commit ()
	}
}
