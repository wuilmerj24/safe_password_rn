package com.safe_password_rn;

import static wuilmerj24.dev.safepasswordandroidlib.Safe_passwordKt.checkStrength;
import static wuilmerj24.dev.safepasswordandroidlib.Safe_passwordKt.generatePassword;

import androidx.annotation.Nullable;

import com.facebook.react.bridge.Promise;
import com.facebook.react.bridge.ReactApplicationContext;
import com.facebook.react.bridge.ReactContextBaseJavaModule;
import com.facebook.react.bridge.ReactMethod;

import wuilmerj24.dev.safepasswordandroidlib.PasswordStrength;

public class SafePasswordModule extends ReactContextBaseJavaModule {
    public SafePasswordModule(@Nullable ReactApplicationContext reactContext) {
        super(reactContext);
    }

    @Override
    public String getName(){
        return "SafePassword";
    }

    @ReactMethod
    public void generatePasswordw(
            int length,
            boolean uppecase,
            boolean numbers,
            boolean symbols,
            Promise promise
    ){
        try{
            String psw = generatePassword(
                    length,
                    uppecase,
                    numbers,
                    symbols
            );
            promise.resolve(psw);
        } catch (Exception e) {
            promise.reject("Error",e);
        }
    }

    @ReactMethod
    public void checkStrengthw(String psw,Promise promise){
        try{
            PasswordStrength strength = checkStrength(psw);
            promise.resolve(strength);
        } catch (Exception e) {
            promise.reject("Error",e);
        }
    }
}
