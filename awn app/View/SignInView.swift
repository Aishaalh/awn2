//
//   AccessWatchView.swift
//  awn app
//
//  Created by aisha alh on 12/06/1447 AH.
//
// AccessWatchView.swift

import SwiftUI
import AuthenticationServices
import CloudKit

struct SignInView: View {
    @AppStorage("isArabic") private var isArabic = true
    @AppStorage("savedUserID") private var savedUserID: String = ""
    @Binding var isAuthenticated: Bool
    let topGradientStart = Color(red: 0.3, green: 0.2, blue: 0.55)
    // أرجواني عميق
        let topGradientEnd = Color(red: 0.2, green: 0.1, blue: 0.4)
    
    
    var body: some View {
        
        NavigationStack {
            
            ZStack {
                
                VStack {
                    HStack {
                        Spacer()
                    }
                    .padding(.top, 50)

                }
                .ignoresSafeArea()
                .zIndex(9999)
                
                // استخدام اللون الأسود (يتوافق مع الخلفية الداكنة التي تريدها)
                // إذا كنت تريد خلفية تتغير تلقائياً، استخدم .systemBackground
                Color.black.ignoresSafeArea()
                    .blur(radius: 0)
                    .background(.ultraThinMaterial)
                
                // الخلفية العلوية (سنستخدم اللون المخصص TopBackgroundAccent)
                VStack(spacing: 0) {
                    
                    ZStack {
                        
                            // Big top-left arc
                            Circle()
                                .fill(Color.fromHex("8595E9"))
                                .frame(width: 600, height: 600)
                                .offset(x: -250, y: -330)
                            
                            // Medium arc
                            Circle()
                                .fill(Color.fromHex("6C7CD1"))
                                .frame(width: 480, height: 480)
                                .offset(x: -140, y: -250)
                            
                            // Dark arc covering right side
                            Circle()
                                .fill(Color.fromHex("1B122E"))
                                .frame(width: 700, height: 700)
                                .offset(x: 220, y: -260)
                            
                            // Smooth curved bottom shape
                            RoundedRectangle(cornerRadius: 80)
                                .fill(Color.black.opacity(0.001))
                                .frame(height: 200)
                                .offset(y: 170)
                                .blendMode(.destinationOut)
                        
                    }
                    .compositingGroup()
                    .frame(width:610, height: 350)
                    .glassEffect()
                    Spacer()
                }
                .ignoresSafeArea(edges: .top)
                
                VStack(spacing: 40) {
                    // ... (نصوص العنوان) ...
                    
                    // 1. استخدام النص المعرب: "Sign in to your Account"
                    VStack(spacing: 8) {
                        Text(isArabic ? "تسجيل الدخول إلى\nحسابك" : "Sign in to your\n Account")
                            .font(.title)
                            .fontWeight(.bold)
                            .foregroundColor(.white)
                            .multilineTextAlignment(.center)
                        Text(isArabic ? "للبقاء على اطلاع بسلامة المريض وأدويته" :
                            "To stay updated with your Patient's \n  safety and medications").font(.footnote).foregroundColor(Color.gray.opacity(0.8)).multilineTextAlignment(.center).padding(.horizontal, 40)
                    }
                    .padding(.top, 90)
                    
                    // Removed Spacer() here
                    
                    // زر تسجيل الدخول
                    VStack(spacing: 20) {
                        Text(isArabic ? "يرجى تسجيل الدخول باستخدام Apple" :
                            "Please sign in with Apple")
                            .foregroundColor(.white)
                            .opacity(0.8)

                        SignInWithAppleButton(
                            .signIn,
                            onRequest: { request in
                                request.requestedScopes = [.fullName, .email]
                            },
                            onCompletion: { [self] result in
                                self.handleAppleSignIn(result)
                            }
                        )
                        .frame(height: 55)
                        .frame(maxWidth: 320)
                        .clipShape(RoundedRectangle(cornerRadius: 30))
                        .background(
                            RoundedRectangle(cornerRadius: 30)
                                .fill(.ultraThickMaterial)
                                .opacity(0.4)
                        )
                        .overlay(
                            RoundedRectangle(cornerRadius: 30)
                                .stroke(Color.white.opacity(0.25), lineWidth: 0.8)
                        )
                        .shadow(color: Color.white.opacity(0.08), radius: 10, x: 0, y: 4)
                    }
                    .frame(maxWidth: .infinity)
                    .frame(maxHeight: .infinity, alignment: .center)
                    .padding(.top, 40)
                    
                    Spacer()
                    
                    Spacer()
                    HStack {
                        Spacer()
                       
                        .padding(.trailing, 20)
                    }
                    
                    .padding(.bottom, 10)
                  
                    .padding(.trailing,300)
                    Button {
                        isAuthenticated = true
                    } label: {
                        Text(isArabic ? "تخطي الآن" : "Skip for now")
                            .foregroundColor(.white)
                            .font(.subheadline)
                    }
                    
                    
                }
                .padding(.vertical,30)
                
                
                Spacer()
                // 💡 لتجربة الوضع الداكن يدوياً (للتأكد من أن الألوان المخصصة تعمل)
                // .preferredColorScheme(.dark)
            }
            
            .navigationBarBackButtonHidden(true)
            .preferredColorScheme(.dark)
            
        }
        Button {
            isArabic.toggle()
        } label: {
            Text(isArabic ? "EN" : "AR")
                .foregroundColor(.white)
                .padding(.horizontal, 20)
                .padding(.vertical, 5)
                .background(Color.white.opacity(0.18))
                .cornerRadius(8)
        }
        .padding(.top, -750)
        .padding(.trailing, 300)
    }
    
    
    // ... (دالة handleAppleSignIn كما هي) ...
    func handleAppleSignIn(_ result: Result<ASAuthorization, Error>) {
        switch result {
        case .success(let authorization):
            if let appleIDCredential = authorization.credential as? ASAuthorizationAppleIDCredential {
                let userIdentifier = appleIDCredential.user
                
                print("Successful Apple Sign In for user: \(userIdentifier)")
                fetchCloudKitUserRecordID(appleIdentifier: userIdentifier)
                
                self.isAuthenticated = true
            }
        case .failure(let error):
            print("Apple Sign In Error: \(error.localizedDescription)")
        }
    }
    
    private func fetchCloudKitUserRecordID(appleIdentifier: String) {
            
            // جلب المعرف الخاص بالمستخدم في CloudKit
            CKContainer.default().fetchUserRecordID { recordID, error in
                
                if let error = error {
                    print("CloudKit Authentication Error: \(error.localizedDescription)")
                    
                    // ⚠️ يجب هنا التعامل مع حالات عدم مصادقة CloudKit
                    // (مثل طلب إذن CloudKit أو توجيه المستخدم لإعداد iCloud)
                    return
                }
                
                guard let recordID = recordID else {
                    print("CloudKit Record ID not found.")
                    return
                }
                
                // 3. تمت المصادقة بنجاح: الآن يمكن تخزين معرف مستخدم Apple
                // مع RecordID الخاص بـ CloudKit لأغراض قاعدة البيانات.
                
                let userRecordName = recordID.recordName
                print("Successfully authenticated with CloudKit.")
                print("CloudKit User Record Name: \(userRecordName)")
                self.savedUserID = userRecordName
                
                // 4. بعد التأكد من كل شيء، قم بتحديث حالة المصادقة
                DispatchQueue.main.async {
                    self.isAuthenticated = true // الانتقال إلى PatientListView
                }
            }
        }
    }

#Preview {
    SignInView(isAuthenticated: .constant(false))
}

extension Color {
    static func fromHex(_ hex: String) -> Color {
        let scanner = Scanner(string: hex)
        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)
        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255
        return Color(red: r, green: g, blue: b)
    }
}
class ContextProvider: NSObject, ASAuthorizationControllerPresentationContextProviding {
    func presentationAnchor(for controller: ASAuthorizationController) -> ASPresentationAnchor {
        return UIApplication.shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.keyWindow }
            .first ?? UIWindow()
    }
}
