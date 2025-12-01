//
//  String+Localization.swift
//  awn app
//
//  Created by aisha alh on 17/06/1447 AH.
//

import Foundation
import Foundation

// MARK: - Extension for easy localized strings
extension String {
    var localized: String {
        NSLocalizedString(self, comment: "")
    }
}

// MARK: - Bundle Extension for Dynamic Language Switching
private var bundleKey: UInt8 = 0

class LanguageBundle: Bundle, @unchecked Sendable {
    override func localizedString(forKey key: String,
                                  value: String?,
                                  table tableName: String?) -> String {
        guard let path = objc_getAssociatedObject(self, &bundleKey) as? String,
              let langBundle = Bundle(path: path) else {
            return super.localizedString(forKey: key, value: value, table: tableName)
        }
        return langBundle.localizedString(forKey: key, value: value, table: tableName)
    }
}

extension Bundle {
    static func setLanguage(_ language: String) {
        defer { object_setClass(Bundle.main, LanguageBundle.self) }

        let path = Bundle.main.path(forResource: language, ofType: "lproj")
        objc_setAssociatedObject(Bundle.main, &bundleKey, path, .OBJC_ASSOCIATION_RETAIN_NONATOMIC)
    }
}
