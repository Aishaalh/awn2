//
//  awn_appApp.swift
//  awn app
//
//  Created by Joud Almashgari on 01/12/2025.
//

// awn_appApp.swift

import SwiftUI

@main // **تأكد من وجود هذا السطر**
struct awn_appApp: App {
    var body: some Scene {
        WindowGroup {
            // هنا يجب أن يكون View البداية الخاص بك، مثل PairingFlowView أو SignInScreenView
            SignInView(isAuthenticated: .constant(false))
        }
    }
}
