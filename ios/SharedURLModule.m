//
//  SharedURLModule.m
//  ReadItLater
//
//  Created by Shabarish on 8/6/25.
//

#import <React/RCTBridgeModule.h>

@interface RCT_EXTERN_MODULE(SharedURLModule, NSObject)
RCT_EXTERN_METHOD(getSharedURL:(RCTPromiseResolveBlock)resolve rejecter:(RCTPromiseRejectBlock)reject)
@end
