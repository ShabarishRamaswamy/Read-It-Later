import UIKit
import Social
import UniformTypeIdentifiers

class ShareViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        handleIncomingURL()
    }

    func handleIncomingURL() {
        guard let extensionItem = extensionContext?.inputItems.first as? NSExtensionItem else {
            self.extensionContext?.completeRequest(returningItems: [], completionHandler: nil)
            return
        }

        if let itemProvider = extensionItem.attachments?.first {
            let typeURL = UTType.url.identifier // handles UTType.url safely in iOS 15+
            if itemProvider.hasItemConformingToTypeIdentifier(typeURL) {
                itemProvider.loadItem(forTypeIdentifier: typeURL, options: nil) { (item, error) in
                    if let error = error {
                        print("Error loading item: \(error)")
                    } else if let url = item as? URL {
                        self.saveToUserDefaults(url: url)
                    }

                    DispatchQueue.main.async {
                        self.extensionContext?.completeRequest(returningItems: [], completionHandler: nil)
                    }
                }
            }
        }
    }

    func saveToUserDefaults(url: URL) {
        let userDefaults = UserDefaults(suiteName: "group.com.yourcompany.readitlater") // Use your actual App Group ID
        userDefaults?.set(url.absoluteString, forKey: "sharedURL")
        userDefaults?.synchronize()
    }
}
