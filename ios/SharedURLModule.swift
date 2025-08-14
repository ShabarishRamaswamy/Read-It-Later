import Foundation

@objc(SharedURLModule)
class SharedURLModule: NSObject {
  
  @objc
  func getSharedURL(_ resolve: @escaping RCTPromiseResolveBlock, rejecter reject: @escaping RCTPromiseRejectBlock) {
    if let userDefaults = UserDefaults(suiteName: "group.com.yourcompany.readitlater"),
       let url = userDefaults.string(forKey: "sharedURL") {
        
        // Clear it after reading so we don't read the same thing again
        userDefaults.removeObject(forKey: "sharedURL")
        resolve(url)
    } else {
        resolve(nil)
    }
  }
}
