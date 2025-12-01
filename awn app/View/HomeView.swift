//
//  HomeView.swift
//  awn app
//
//  Created by aisha alh on 17/06/1447 AH.
//


import SwiftUI

struct HomeView: View {
    @AppStorage("isArabic") private var isArabic = true
    var body: some View {
        ZStack {
            Color.black.ignoresSafeArea()

            VStack(alignment: .leading, spacing: 20) {

                // ---------------------------
                // HEADER
                // ---------------------------
                HStack {
                    // Notification Button
                    Button {} label: {
                        ZStack {
                            Circle()
                                .fill(Color.black.opacity(0.7))
                                .frame(width: 45, height: 45)
                                .overlay(
                                    Circle().stroke(Color.white.opacity(0.15), lineWidth: 1)
                                )

                            Image(systemName: "bell.fill")
                                .foregroundColor(Color.blue.opacity(0.8))
                                .font(.system(size: 18))
                        }
                    }

                    Spacer()

                    // Greeting
                    HStack(spacing: 6) {
                        Text(isArabic ? "اهلا مرام" : "Hello Maram")
                            .font(.title2)
                            .fontWeight(.semibold)
                            .foregroundColor(.white)

                        Text("👩🏻‍🦰") // ايموجي
                            .font(.title2)
                    }
                }
                .padding(.horizontal)
                .padding(.top, 40)


                // ---------------------------
                // LOCATION CARD
                // ---------------------------
                VStack(alignment: .leading, spacing: 10) {

                    HStack {
                        Text(isArabic ? "إضافة موقع المريض" : "Add Patient Location")
                            .font(.headline)
                            .foregroundColor(.white)

                        Image(systemName: "mappin.and.ellipse")
                            .foregroundColor(Color.blue.opacity(0.8))
                    }

                    Text(isArabic ? "لتتمكن من إضافة موقع المريض وتحديد منطقة الأمان يرجى إضافة الموقع وربطه بالساعة."
                         : "To add the patient's location and set a safe zone, please add the location and connect it to the watch.")
                        .foregroundColor(.gray.opacity(0.8))
                        .font(.footnote)
                        .fixedSize(horizontal: false, vertical: true)

                    // Plus Button
                    Button {} label: {
                        ZStack {
                            Circle()
                                .fill(
                                    LinearGradient(
                                        colors: [Color.blue.opacity(0.5), Color.blue.opacity(0.2)],
                                        startPoint: .topLeading,
                                        endPoint: .bottomTrailing
                                    )
                                )
                                .frame(width: 55, height: 55)
                                .shadow(color: Color.blue.opacity(0.4), radius: 10)

                            Image(systemName: "plus")
                                .foregroundColor(.white)
                                .font(.system(size: 24, weight: .bold))
                        }
                    }
                    .padding(.top, 10)

                }
                .padding()
                .background(Color(hex: "1A1A1F"))
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.white.opacity(0.07), lineWidth: 1)
                )
                .padding(.horizontal)


                // ---------------------------
                // MEDICATION CARD
                // ---------------------------
                VStack(alignment: .leading, spacing: 10) {

                    HStack {
                        Text(isArabic ? "إضافة أدوية المريض" : "Add Patient Medicines")
                            .font(.headline)
                            .foregroundColor(.white)

                        Image(systemName: "pills.fill")
                            .foregroundColor(Color.blue.opacity(0.8))
                    }

                    Text(isArabic ? "قم بإضافة أدوية المريض وتفعيل الإشعارات لمتابعة الجرعات."
                         : "Add the patient’s medicines and enable notifications to track doses.")
                        .foregroundColor(.gray.opacity(0.8))
                        .font(.footnote)
                        .fixedSize(horizontal: false, vertical: true)

                    Button {} label: {
                        Text(isArabic ? "إضافة الأدوية" : "Add Medicines")
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue.opacity(0.5))
                            .foregroundColor(.white)
                            .cornerRadius(25)
                    }
                    .padding(.top, 10)

                }
                .padding()
                .background(Color(hex: "1A1A1F"))
                .cornerRadius(18)
                .overlay(
                    RoundedRectangle(cornerRadius: 18)
                        .stroke(Color.white.opacity(0.07), lineWidth: 1)
                )
                .padding(.horizontal)


                Spacer()

                // ---------------------------
                // TAB BAR
                // ---------------------------
                HStack {
                    Spacer()
                    VStack(spacing: 5) {
                        Image(systemName: "house.fill")
                        Text(isArabic ? "الرئيسية" : "Home")
                            .font(.footnote)
                    }
                    .foregroundColor(.white.opacity(0.9))
                    Spacer()

                    VStack(spacing: 5) {
                        Image(systemName: "location.fill")
                        Text(isArabic ? "الموقع" : "Location")
                            .font(.footnote)
                    }
                    .foregroundColor(.gray)
                    Spacer()

                    VStack(spacing: 5) {
                        Image(systemName: "pills.fill")
                        Text(isArabic ? "الأدوية" : "Medicines")
                            .font(.footnote)
                    }
                    .foregroundColor(.gray)
                    Spacer()
                }
                .padding()
                .background(Color(hex: "1A1A1F"))
                .cornerRadius(25)
                .padding(.horizontal)
                .padding(.bottom, 10)
            }
        }
        .preferredColorScheme(.dark)
    }
}


// Hex Color Support
extension Color {
    init(hex: String) {
        let scanner = Scanner(string: hex)
        _ = scanner.scanString("#")

        var rgb: UInt64 = 0
        scanner.scanHexInt64(&rgb)

        let r = Double((rgb >> 16) & 0xFF) / 255
        let g = Double((rgb >> 8) & 0xFF) / 255
        let b = Double(rgb & 0xFF) / 255

        self.init(red: r, green: g, blue: b)
    }
}

#Preview {
    HomeView()
}
