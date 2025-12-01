//
//  ContentView.swift
//  awn app
//
//  Created by aisha alh on 14/06/1447 AH.
//

import UIKit
import AuthenticationServices
import SwiftUI


struct ContentView: View {
    @State private var isAuthenticated: Bool = false // يتم تحديثها عند تسجيل الدخول
    
    var body: some View {
        
        if isAuthenticated {
            HomeView() // الانتقال لصفحة الهوم
        } else {
            SignInView(isAuthenticated: $isAuthenticated)
        }
      
    }
}
// تعديل بسيط على SignInView لقبول الـ Binding

    #Preview{

ContentView()
    }


