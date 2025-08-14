#import <React/RCTBridgeModule.h>

@interface RCT_EXTERN_MODULE(SharedReader, NSObject)

RCT_EXTERN_METHOD(getSharedItems:(RCTPromiseResolveBlock)resolve
                  rejecter:(RCTPromiseRejectBlock)reject)

@end
  