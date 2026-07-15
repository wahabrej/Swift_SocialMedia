import SwiftUI

// MARK: - Data Model
// A simple struct to hold all the form data the user types in.
// Using a single source of truth keeps the View clean and easy to reason about.
struct SignUpFormData {
    var firstName: String = ""
    var lastName: String = ""
    var emailOrPhone: String = ""
    var password: String = ""
    var day: Int = 1
    var month: Int = 1
    var year: Int = 2000
    var gender: Gender = .female
}

// MARK: - Gender Enum
// Facebook's sign-up screen offers Female / Male / Custom.
// An enum keeps this type-safe instead of using raw strings.
enum Gender: String, CaseIterable, Identifiable {
    case female = "Female"
    case male = "Male"
    case custom = "Custom"

    var id: String { self.rawValue }
}

// MARK: - Main Content View
struct ContentView: View {

    // @State lets SwiftUI automatically refresh the UI whenever this value changes.
    @State private var formData = SignUpFormData()

    // Controls whether the password is hidden (dots) or visible (plain text).
    @State private var isPasswordVisible: Bool = false

    // Used to show a loading spinner while "creating" the account.
    @State private var isLoading: Bool = false

    // Drives the birthday picker sheet presentation.
    @State private var showDatePicker: Bool = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {

                    // FEATURE 1: Header / Branding
                    headerSection

                    // FEATURE 2: First & Last Name fields
                    nameFieldsSection

                    // FEATURE 3: Email or Phone field
                    emailOrPhoneSection

                    // FEATURE 4: Password field with show/hide toggle
                    passwordSection

                    // FEATURE 5: Date of Birth picker
                    dateOfBirthSection

                    // FEATURE 6: Gender selector
                    genderSection

                    // FEATURE 7: Terms & Privacy disclaimer text
                    termsSection

                    // FEATURE 8: Sign Up button with loading state
                    signUpButtonSection

                    // FEATURE 9: "Already have an account?" login link
                    loginRedirectSection
                }
                .padding(.horizontal, 20)
                .padding(.top, 12)
            }
            .navigationBarHidden(true)
        }
    }

    // MARK: - FEATURE 1: Header Section
    // A short intro block: app logo + title + subtitle.
    // In a real app this is where your brand identity lives.
    private var headerSection: some View {
        VStack(spacing: 8) {
            Text("facebook")
                .font(.system(size: 34, weight: .bold))
                .foregroundColor(Color(red: 0.09, green: 0.47, blue: 0.95))

            Text("Create a new account")
                .font(.title3)
                .fontWeight(.semibold)

            Text("It's quick and easy.")
                .font(.subheadline)
                .foregroundColor(.gray)
        }
        .padding(.bottom, 8)
    }

    // MARK: - FEATURE 2: Name Fields Section
    // Two text fields side-by-side using an HStack.
    // Splitting first/last name is standard practice for sign-up forms
    // because it makes backend user records easier to search & sort.
    private var nameFieldsSection: some View {
        HStack(spacing: 12) {
            TextField("First name", text: $formData.firstName)
                .textFieldStyle(RoundedFieldStyle())

            TextField("Last name", text: $formData.lastName)
                .textFieldStyle(RoundedFieldStyle())
        }
    }

    // MARK: - FEATURE 3: Email or Phone Section
    // A single field that accepts either an email or a phone number,
    // just like Facebook does — reduces friction during sign-up.
    private var emailOrPhoneSection: some View {
        TextField("Mobile number or email", text: $formData.emailOrPhone)
            .textFieldStyle(RoundedFieldStyle())
            .keyboardType(.emailAddress)
            .autocapitalization(.none)
    }

    // MARK: - FEATURE 4: Password Section
    // Uses a conditional to switch between SecureField (hidden dots)
    // and a normal TextField (visible), controlled by an eye icon button.
    private var passwordSection: some View {
        HStack {
            if isPasswordVisible {
                TextField("New password", text: $formData.password)
            } else {
                SecureField("New password", text: $formData.password)
            }

            // Eye icon toggles password visibility — a small UX detail
            // that makes the form far more user-friendly.
            Button(action: {
                isPasswordVisible.toggle()
            }) {
                Image(systemName: isPasswordVisible ? "eye.slash.fill" : "eye.fill")
                    .foregroundColor(.gray)
            }
        }
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(6)
    }

    // MARK: - FEATURE 5: Date of Birth Section
    // Facebook requires a birthday for age verification.
    // Tapping this row opens a wheel-style date picker sheet.
    private var dateOfBirthSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Date of birth")
                .font(.caption)
                .foregroundColor(.gray)

            Button(action: { showDatePicker = true }) {
                HStack {
                    Text("\(formData.day) / \(formData.month) / \(formData.year)")
                        .foregroundColor(.primary)
                    Spacer()
                    Image(systemName: "chevron.down")
                        .foregroundColor(.gray)
                }
                .padding()
                .background(Color(.systemGray6))
                .cornerRadius(6)
            }
        }
        .sheet(isPresented: $showDatePicker) {
            birthdayPickerSheet
        }
    }

    // A simple wheel picker sheet used by FEATURE 5.
    // Kept separate for readability — the main body stays uncluttered.
    private var birthdayPickerSheet: some View {
        VStack {
            Text("Select your birthday")
                .font(.headline)
                .padding()

            DatePicker(
                "Birthday",
                selection: Binding(
                    get: {
                        Calendar.current.date(from: DateComponents(
                            year: formData.year,
                            month: formData.month,
                            day: formData.day
                        )) ?? Date()
                    },
                    set: { newDate in
                        let comps = Calendar.current.dateComponents([.year, .month, .day], from: newDate)
                        formData.year = comps.year ?? 2000
                        formData.month = comps.month ?? 1
                        formData.day = comps.day ?? 1
                    }
                ),
                displayedComponents: .date
            )
            .datePickerStyle(WheelDatePickerStyle())
            .labelsHidden()

            Button("Done") { showDatePicker = false }
                .padding()
        }
    }

    // MARK: - FEATURE 6: Gender Section
    // A segmented picker matching Facebook's Female / Male / Custom choice.
    private var genderSection: some View {
        VStack(alignment: .leading, spacing: 6) {
            Text("Gender")
                .font(.caption)
                .foregroundColor(.gray)

            Picker("Gender", selection: $formData.gender) {
                ForEach(Gender.allCases) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            .pickerStyle(SegmentedPickerStyle())
        }
    }

    // MARK: - FEATURE 7: Terms & Privacy Section
    // Legal disclaimer text shown above the Sign Up button.
    // Using smaller, gray, secondary-styled text keeps the visual hierarchy correct —
    // the button should stand out, not the fine print.
    private var termsSection: some View {
        Text("By tapping Sign Up, you agree to our Terms, Data Policy and Cookie Policy. You may receive SMS notifications and can opt out at any time.")
            .font(.caption2)
            .foregroundColor(.gray)
            .multilineTextAlignment(.center)
    }

    // MARK: - FEATURE 8: Sign Up Button Section
    // Shows a ProgressView while the (simulated) network call runs,
    // and disables the button so users can't double-submit the form.
    private var signUpButtonSection: some View {
        Button(action: handleSignUp) {
            if isLoading {
                ProgressView()
                    .progressViewStyle(CircularProgressViewStyle(tint: .white))
            } else {
                Text("Sign Up")
                    .fontWeight(.bold)
                    .frame(maxWidth: .infinity)
            }
        }
        .padding()
        .background(Color(red: 0.31, green: 0.65, blue: 0.32)) // Facebook's green CTA color
        .foregroundColor(.white)
        .cornerRadius(8)
        .disabled(isLoading || !isFormValid)
        .opacity(isFormValid ? 1.0 : 0.5)
    }

    // MARK: - FEATURE 9: Login Redirect Section
    // A simple text + button row for users who already have an account.
    private var loginRedirectSection: some View {
        HStack {
            Text("Already have an account?")
                .foregroundColor(.gray)
            Button("Log In") {
                // Navigate back to the login screen here.
                print("Navigate to Login screen")
            }
            .fontWeight(.semibold)
        }
        .font(.footnote)
        .padding(.bottom, 24)
    }

    // MARK: - Validation Helper
    // Very basic validation: every required field must be non-empty
    // and the password must be at least 6 characters, matching
    // Facebook's minimum password length rule.
    private var isFormValid: Bool {
        !formData.firstName.isEmpty &&
        !formData.lastName.isEmpty &&
        !formData.emailOrPhone.isEmpty &&
        formData.password.count >= 6
    }

    // MARK: - Sign Up Action
    // Simulates a network request with a 1.5 second delay.
    // In a real app, this is where you'd call your AuthAPI / Firebase / backend.
    private func handleSignUp() {
        isLoading = true

        DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) {
            isLoading = false
            print("Account created for \(formData.firstName) \(formData.lastName)")
        }
    }
}

// MARK: - Reusable Rounded TextField Style
// Extracted into its own style so every text field in the form
// looks consistent without repeating modifiers everywhere.
struct RoundedFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding()
            .background(Color(.systemGray6))
            .cornerRadius(6)
    }
}

#Preview {
    ContentView()
}
