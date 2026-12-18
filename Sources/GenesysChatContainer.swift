import SwiftUI

struct GenesysChatContainer: UIViewControllerRepresentable {
    var onClose: () -> Void

    func makeUIViewController(context: Context) -> GenesysChatViewController {
        let viewController = GenesysChatViewController()
        viewController.onClose = onClose
        return viewController
    }

    func updateUIViewController(_ uiViewController: GenesysChatViewController, context: Context) {}
}
