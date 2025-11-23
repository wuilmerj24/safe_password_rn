//
//  SafePasswordBridgeMod.m
//  safe_password_rn
//
//  Created by wuilmerj24 on 22/11/25.
//

#import <Foundation/Foundation.h>
#import <React/RCTBridgeModule.h>

@interface RCT_EXTERN_MODULE(SafePasswordBridgeMod,NSObject)
RCT_EXTERN_METHOD(
                  generatePasswordw:
                  (NSNumber * )length
                  uppercase:(NSNumber *)uppercase
                  numbers:(NSNumber *)numbers
                  symbols:(NSNumber *)symbols
                  resolver:(RCTPromiseResolveBlock)resolver
                  rejecter:(RCTPromiseRejectBlock)rejecter
                  )
RCT_EXTERN_METHOD(
                  checkStrengthw:(NSString *)password
                  resolver:(RCTPromiseResolveBlock)resolver
                  rejecter:(RCTPromiseRejectBlock)rejecter
                  )

@end
