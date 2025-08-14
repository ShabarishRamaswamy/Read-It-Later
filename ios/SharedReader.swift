import Foundation
import React

@objc(SharedReader)
class SharedReader: NSObject {
  
  @objc
  func getSharedItems(_ resolve: @escaping RCTPromiseResolveBlock,
                      rejecter reject: @escaping RCTPromiseRejectBlock) {
    guard let defaults = UserDefaults(suiteName: "group.com.anonymous.ReadItLater") else {
      reject("no_defaults", "Could not access shared user defaults", nil)
      return
    }

    if let sharedData = defaults.object(forKey: "shared") as? String {
      resolve(sharedData)
      defaults.removeObject(forKey: "shared")
    } else {
      resolve(nil)
    }
  }
}
