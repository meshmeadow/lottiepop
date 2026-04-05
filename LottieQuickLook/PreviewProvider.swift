import Cocoa
import QuickLookUI
import Lottie

class PreviewProvider: QLPreviewProvider, QLPreviewingController {

    func providePreview(for request: QLFilePreviewRequest) async throws -> QLPreviewReply {
        let fileURL = request.fileURL

        // Validate it's a Lottie animation by checking the JSON structure
        guard isValidLottieFile(at: fileURL) else {
            throw CocoaError(.fileReadCorruptFile)
        }

        let contentSize = CGSize(width: 600, height: 600)

        return QLPreviewReply(contextSize: contentSize, isBitmap: false) { context in
            // Create the animation view
            let animation = LottieAnimation.filepath(fileURL.path)

            guard let animation = animation else {
                return false
            }

            // Render the first frame as a preview thumbnail
            let animationView = LottieAnimationView(animation: animation)
            animationView.contentMode = .scaleAspectFit
            animationView.frame = CGRect(origin: .zero, size: contentSize)

            // Render at a nice frame (25% through the animation often shows content)
            animationView.currentProgress = 0.25

            // Render the view to the context
            NSGraphicsContext.saveGraphicsState()
            let nsContext = NSGraphicsContext(cgContext: context, flipped: false)
            NSGraphicsContext.current = nsContext
            animationView.layer?.render(in: context)
            NSGraphicsContext.restoreGraphicsState()

            return true
        }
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
}
