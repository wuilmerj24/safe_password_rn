import { NativeModules,Platform } from "react-native";
const {SafePasswordBridgeMod}=NativeModules; //ios
const {SafePassword}=NativeModules; //android

export type PasswordStrength = "WEAK" | "MODERATE" | "STRONG";

export async function  generatePassword(
    length:number,
    uppercase:boolean,
    numbers:boolean,
    symbols:boolean,
) :Promise<string>{
   if(Platform.OS === 'android'){
    return await SafePassword.generatePasswordw(
        length,
        uppercase,
        numbers,
        symbols
    );
   } else if(Platform.OS === 'ios'){
        return await SafePasswordBridgeMod.generatePasswordw(
            length,
            uppercase ? 1:0,
            numbers ? 1:0,
            symbols ? 1:0,
        )
   }
   throw new Error("Platform not supported");
}

export async function checkStrength(password:string):Promise<PasswordStrength> {
    if(Platform.OS==='android'){
        return await SafePassword.checkStrengthw(password);
    }else if(Platform.OS==='ios'){
        return await SafePasswordBridgeMod.checkStrengthw(password)
    }
    throw new Error("Platform not supported");
    
}