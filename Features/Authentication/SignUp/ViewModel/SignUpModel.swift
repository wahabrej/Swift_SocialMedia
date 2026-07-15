//
//  SignUpFormModel.swift
//  Features/Authentication/SignUp/Model
//
//  Lives in: Features/Authentication/SignUp/Model/SignUpFormModel.swift
//
//  Pure data — zero UI, zero business logic. The ViewModel owns an
//  instance of this struct; the View never touches it directly.
//

import Foundation

/// Facebook's sign-up screen offers exactly these three gender options.
enum Gender: String, CaseIterable, Identifiable {
    case female = "Female"
    case male = "Male"
    case custom = "Custom"

    var id: String { rawValue }
}

struct SignUpFormModel {
    var firstName: String = ""
    var lastName: String = ""
    var emailOrPhone: String = ""
    var password: String = ""

    // Defaulted to a plausible birthdate so the date field never starts empty,
    // matching Facebook's real picker which always shows a valid date.
    var birthday: Date = Calendar.current.date(byAdding: .year, value: -18, to: Date()) ?? Date()

    var gender: Gender = .female

    /// Facebook requires: names filled in, a valid-looking contact field,
    /// and a password of at least 6 characters.
    var isValid: Bool {
        !firstName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !lastName.trimmingCharacters(in: .whitespaces).isEmpty &&
        !emailOrPhone.trimmingCharacters(in: .whitespaces).isEmpty &&
        password.count >= 6
    }

    /// Formats the birthday exactly like Facebook's row does: "1 January 2000".
    var formattedBirthday: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "d MMMM yyyy"
        return formatter.string(from: birthday)
    }
}
