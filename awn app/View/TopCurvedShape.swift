//
//  TopCurvedShape.swift
//  awn app
//
//  Created by aisha alh on 14/06/1447 AH.
//


import SwiftUI

// الهيكل الذي يرسم الشكل المنحني في الأعلى
struct TopCurvedShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        let curveDepth: CGFloat = 80 // عمق الانحناء للتحكم بالشكل
        
        path.move(to: CGPoint(x: rect.minX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.minY))
        path.addLine(to: CGPoint(x: rect.maxX, y: rect.maxY - curveDepth))
        
        // إنشاء المنحنى باستخدام Quad Curve ليكون ناعماً
        path.addQuadCurve(
            to: CGPoint(x: rect.minX, y: rect.maxY - curveDepth / 2),
            control: CGPoint(x: rect.midX, y: rect.maxY + 30) // نقطة التحكم لسحب الانحناء للأعلى قليلاً
        )
        
        path.closeSubpath()
        return path
    }
}
let colorDeepest = Color(red: 0.54, green: 0.36, blue: 0.96) // #8B5CF6
let colorMedium = Color(red: 0.42, green: 0.49, blue: 0.82)  // #6C7CD1
let colorLightest = Color(red: 0.52, green: 0.58, blue: 0.91) // #8595E9
