//
//  CloudKitManager.swift
//  awn app
//
//  Created by aisha alh on 14/06/1447 AH.
//


import CloudKit

class CloudKitManager {
    let container = CKContainer.default() // استخدم الـ Container الافتراضي

    func saveUserRecord(userIdentifier: String, fullName: String?) {
        // نستخدم الـ userIdentifier كمعرف للسجل (recordName) لربطه بـ CloudKit
        let recordID = CKRecord.ID(recordName: userIdentifier)
        let userRecord = CKRecord(recordType: "UserAccount", recordID: recordID)

        // يمكنك حفظ المزيد من البيانات (مثل الاسم الكامل الذي يتم الحصول عليه في أول مرة)
        if let name = fullName {
            userRecord["fullName"] = name as CKRecordValue
        }

        container.publicCloudDatabase.save(userRecord) { (savedRecord, error) in
            if let error = error {
                print("CloudKit Save Error: \(error.localizedDescription)")
            } else {
                print("User record saved successfully to CloudKit.")
            }
        }
    }
}