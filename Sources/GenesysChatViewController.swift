import UIKit
import GenesysCloud

final class GenesysChatViewController: UIViewController {
    private var chatController: ChatController?
    private var didStartChat = false

    var onClose: (() -> Void)?

    private let deploymentId = GenesysConfig.deploymentId.trimmingCharacters(in: .whitespacesAndNewlines)
    private let domain = GenesysConfig.domain.trimmingCharacters(in: .whitespacesAndNewlines)

    private let statusLabel: UILabel = {
        let label = UILabel()
        label.text = "Memuat chat..."
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private lazy var closeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Kembali", for: .normal)
        button.addTarget(self, action: #selector(dismissChat), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        let stack = UIStackView(arrangedSubviews: [statusLabel, closeButton])
        stack.axis = .vertical
        stack.spacing = 12
        stack.alignment = .center
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(greaterThanOrEqualTo: view.leadingAnchor, constant: 24),
            stack.trailingAnchor.constraint(lessThanOrEqualTo: view.trailingAnchor, constant: -24)
        ])
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        guard !didStartChat else { return }
        didStartChat = true
        startChat()
    }

    private func startChat() {
        guard !deploymentId.isEmpty,
              deploymentId != "GANTI_DENGAN_DEPLOYMENT_ID",
              !domain.isEmpty else {
            statusLabel.text = "Deployment ID atau domain belum diisi.\nSet via GitHub Secrets atau Sources/GenesysConfig.swift."
            return
        }

        let account = MessengerAccount(
            deploymentId: deploymentId,
            domain: domain,
            logging: true,
            sessionExpirationNoticeInterval: 0
        )
        let controller = ChatController(account: account)
        controller.delegate = self
        self.chatController = controller
    }

    @objc private func dismissChat() {
        chatController?.terminate()
        if presentedViewController != nil {
            dismiss(animated: true) { [weak self] in
                self?.onClose?()
            }
        } else {
            onClose?()
        }
    }
}

extension GenesysChatViewController: ChatControllerDelegate {
    func shouldPresentChatViewController(_ viewController: UINavigationController!) {
        guard let chatVC = viewController else { return }
        chatVC.modalPresentationStyle = .fullScreen

        if let topVC = chatVC.topViewController {
            topVC.navigationItem.leftBarButtonItem = UIBarButtonItem(
                barButtonSystemItem: .close,
                target: self,
                action: #selector(dismissChat)
            )
        }

        present(chatVC, animated: true)
    }

    func didFailWithError(_ error: GCError?) {
        let message = error.map { String(describing: $0) } ?? "Unknown error"
        print("Genesys Messenger error:", message)
        DispatchQueue.main.async {
            self.statusLabel.text = "Gagal memuat chat.\n\(message)"
        }
    }
}
