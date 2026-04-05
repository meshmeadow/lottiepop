import Cocoa
import QuickLookUI
import Lottie

class PreviewViewController: NSViewController, QLPreviewingController {

    private var animationView: LottieAnimationView?
    private var errorLabel: NSTextField?

    override var nibName: NSNib.Name? {
        return nil
    }

    override func loadView() {
        self.view = NSView()
        self.view.wantsLayer = true
        self.view.layer?.backgroundColor = NSColor.windowBackgroundColor.cgColor
    }

    override func viewDidLoad() {
        super.viewDidLoad()
    }

    func preparePreviewOfFile(at url: URL, completionHandler handler: @escaping (Error?) -> Void) {
        DispatchQueue.main.async { [weak self] in
            self?.setupAnimationView(with: url, completionHandler: handler)
        }
    }

    private func setupAnimationView(with url: URL, completionHandler handler: @escaping (Error?) -> Void) {
        // Validate Lottie file
        guard isValidLottieFile(at: url) else {
            showError("Not a valid Lottie animation file")
            handler(CocoaError(.fileReadCorruptFile))
            return
        }

        // Load the animation
        guard let animation = LottieAnimation.filepath(url.path) else {
            showError("Failed to load Lottie animation")
            handler(CocoaError(.fileReadCorruptFile))
            return
        }

        // Remove any existing views
        animationView?.removeFromSuperview()
        errorLabel?.removeFromSuperview()

        // Create and configure animation view
        let lottieView = LottieAnimationView(animation: animation)
        lottieView.contentMode = .scaleAspectFit
        lottieView.loopMode = .loop
        lottieView.backgroundBehavior = .pauseAndRestore
        lottieView.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(lottieView)

        NSLayoutConstraint.activate([
            lottieView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            lottieView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            lottieView.topAnchor.constraint(equalTo: view.topAnchor, constant: 20),
            lottieView.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -20)
        ])

        self.animationView = lottieView

        // Start playing
        lottieView.play()

        handler(nil)
    }

    private func isValidLottieFile(at url: URL) -> Bool {
        guard let data = try? Data(contentsOf: url),
              let json = try? JSONSerialization.jsonObject(with: data) as? [String: Any] else {
            return false
        }

        // Lottie files typically have these keys
        let hasVersion = json["v"] != nil
        let hasWidth = json["w"] != nil
        let hasHeight = json["h"] != nil
        let hasLayers = json["layers"] != nil

        return hasVersion && hasWidth && hasHeight && hasLayers
    }

    private func showError(_ message: String) {
        let label = NSTextField(labelWithString: message)
        label.font = NSFont.systemFont(ofSize: 14)
        label.textColor = NSColor.secondaryLabelColor
        label.alignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])

        self.errorLabel = label
    }
}
