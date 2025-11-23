//
//  SafePasswordBridgeMod.swift
//  safe_password_rn
//
//  Created by wuilmerj24 on 22/11/25.
//

import Foundation
import safe_passwordiosLib
import React

@objcMembers
@objc(SafePasswordBridgeMod)
public class SafePasswordBridgeMod:NSObject{
  @objc
  public func generatePasswordw(
      _
      length:NSNumber,
      uppercase:NSNumber,
      numbers:NSNumber,
      symbols:NSNumber,
      resolver: @escaping RCTPromiseResolveBlock,
      rejecter: @escaping RCTPromiseRejectBlock
    ){
      do{
        let psw = generatePassword(length: length.uint64Value, uppercase: uppercase.boolValue, numbers: numbers.boolValue, symbols: symbols.boolValue)
        resolver(psw)
      }catch{
        rejecter("Error","generating password",error)
      }
    }
  
  
  @objc
  public  func checkStrengthw(
    _
    password:NSString,
    resolver: @escaping RCTPromiseResolveBlock,
    rejecter: @escaping RCTPromiseRejectBlock
  ){
    do{
      var strength = checkStrength(password: password as String)
      var res:String
      if strength == .weak{
        res="weak"
      }else if strength == .moderate{
        res="moderate"
      }else{
        res = "strong"
      }
    }catch{
      rejecter("Error","checking password",error)
    }
  }
}
