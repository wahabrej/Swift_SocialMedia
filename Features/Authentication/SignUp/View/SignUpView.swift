//
//  SignUpView.swift
//  Features/Authentication/SignUp/View
//
//  Lives in: Features/Authentication/SignUp/View/SignUpView.swift
//
//  Same classic Facebook radial blue-gradient background and white
//  rounded fields as LoginView / ForgotPasswordView, so the whole
//  Authentication flow feels like one consistent app instead of
//  three different design languages stitched together.
//

import SwiftUI

struct SignUpView: View {

    @StateObject private var viewModel = SignUpViewModel()
    @EnvironmentObject private var router: AuthRouter
    @EnvironmentObject private var coordinator: AppCoordinator

    // Drives the staggered entrance animation — starts false, flips
    // to true right after the screen appears.
    @State private var contentVisible: Bool = false

    var body: some View {
        ZStack {

            // MARK: - Background
            // Identical gradient to LoginView / ForgotPasswordView —
            // this is what makes the whole Auth flow feel like one app.
            RadialGradient(
                colors: [
                    Color(red: 0.35, green: 0.47, blue: 0.75),
                    Color(red: 0.20, green: 0.29, blue: 0.55)
                ],
                center: .top,
                startRadius: 40,
                endRadius: 520
            )
            .ignoresSafeArea()

            ScrollView {
                VStack(alignment: .leading, spacing: AppSpacing.large) {

                    // FEATURE 1: Header (headline + subheadline)
                    headerSection
                        .offset(y: contentVisible ? 0 : 12)
                        .opacity(contentVisible ? 1 : 0)

                    // FEATURE 2: First & Last Name
                    nameFieldsSection
                        .offset(y: contentVisible ? 0 : 12)
                        .opacity(contentVisible ? 1 : 0)

                    // FEATURE 3: Mobile number or email
                    plainField(
                        placeholder: "Mobile number or email",
                        text: $viewModel.form.emailOrPhone,
                        isSecure: false
                    )
                    .keyboardType(.emailAddress)
                    .offset(y: contentVisible ? 0 : 12)
                    .opacity(contentVisible ? 1 : 0)

                    // FEATURE 4: New password
                    plainSecureField(
                        placeholder: "New password",
                        text: $viewModel.form.password
                    )
                    .offset(y: contentVisible ? 0 : 12)
                    .opacity(contentVisible ? 1 : 0)

                    // FEATURE 5: Date of Birth
                    dateOfBirthSection
                        .offset(y: contentVisible ? 0 : 12)
                        .opacity(contentVisible ? 1 : 0)

                    // FEATURE 6: Gender
                    genderSection
                        .offset(y: contentVisible ? 0 : 12)
                        .opacity(contentVisible ? 1 : 0)

                    // FEATURE 7: Legal / Terms text
                    termsSection
                        .offset(y: contentVisible ? 0 : 12)
                        .opacity(contentVisible ? 1 : 0)

                    // FEATURE 8: Sign Up button
                    CommonButton(
                        title: "Sign Up",
                        style: .secondary,
                        isLoading: viewModel.isLoading,
                        isEnabled: viewModel.isFormValid
                    ) {
                        viewModel.signUp {
                            coordinator.completeAuthentication()
                        }
                    }
                    .offset(y: contentVisible ? 0 : 12)
                    .opacity(contentVisible ? 1 : 0)

                    // FEATURE 9: Already have an account
                    loginRedirectSection
                        .offset(y: contentVisible ? 0 : 12)
                        .opacity(contentVisible ? 1 : 0)
                }
                .padding(.horizontal, AppSpacing.large)
                .padding(.top, AppSpacing.medium)
                .padding(.bottom, AppSpacing.xLarge)
            }
            .scrollDismissesKeyboard(.interactively)
        }
        .navigationBarBackButtonHidden(true)
        .toolbar {
            ToolbarItem(placement: .navigationBarLeading) {
                Button {
                    router.pop()
                } label: {
                    HStack(spacing: 4) {
                        Image(systemName: "chevron.left")
                        Text("Back")
                    }
                    .foregroundColor(.white)
                }
            }
        }
        .sheet(isPresented: $viewModel.showDatePickerSheet) {
            birthdayPickerSheet
        }
        .onAppear {
            withAnimation(AppAnimation.spring.delay(0.05)) {
                contentVisible = true
            }
        }
    }

    // MARK: - FEATURE 1: Header Section
    private var headerSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xxSmall) {
            Text("Create a new account")
                .font(AppFont.title)
                .foregroundColor(.white)

            Text("It's quick and easy.")
                .font(AppFont.body)
                .foregroundColor(.white.opacity(0.85))
        }
        .padding(.top, AppSpacing.small)
    }

    // MARK: - FEATURE 2: Name Fields Section
    private var nameFieldsSection: some View {
        HStack(spacing: AppSpacing.small) {
            plainField(placeholder: "First name", text: $viewModel.form.firstName, isSecure: false)
            plainField(placeholder: "Last name", text: $viewModel.form.lastName, isSecure: false)
        }
    }

    // MARK: - Reusable plain white field (matches Login / Forgot Password style)
    private func plainField(placeholder: String, text: Binding<String>, isSecure: Bool) -> some View {
        TextField("", text: text, prompt: Text(placeholder).foregroundColor(.gray))
            .autocapitalization(.none)
            .padding(.horizontal, 14)
            .frame(height: 46)
            .background(Color.white)
            .cornerRadius(4)
    }

    private func plainSecureField(placeholder: String, text: Binding<String>) -> some View {
        SecureField("", text: text, prompt: Text(placeholder).foregroundColor(.gray))
            .padding(.horizontal, 14)
            .frame(height: 46)
            .background(Color.white)
            .cornerRadius(4)
    }

    // MARK: - FEATURE 5: Date of Birth Section
    private var dateOfBirthSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xxSmall) {
            Text("Date of birth")
                .font(AppFont.caption)
                .foregroundColor(.white.opacity(0.85))
                .padding(.leading, 2)

            Button {
                viewModel.showDatePickerSheet = true
            } label: {
                HStack {
                    Text(viewModel.form.formattedBirthday)
                        .font(AppFont.body)
                        .foregroundColor(.black.opacity(0.85))
                    Spacer()
                    Image(systemName: "chevron.down")
                        .font(.system(size: 13, weight: .semibold))
                        .foregroundColor(.gray)
                }
                .padding(.horizontal, 14)
                .frame(height: 46)
                .background(Color.white)
                .cornerRadius(4)
            }
        }
    }

    private var birthdayPickerSheet: some View {
        VStack(spacing: 0) {
            HStack {
                Button("Cancel") { viewModel.showDatePickerSheet = false }
                    .foregroundColor(AppColors.facebookBlue)
                Spacer()
                Text("Date of Birth")
                    .font(AppFont.headline)
                Spacer()
                Button("Done") { viewModel.showDatePickerSheet = false }
                    .foregroundColor(AppColors.facebookBlue)
                    .fontWeight(.semibold)
            }
            .padding()

            Divider()

            DatePicker(
                "",
                selection: $viewModel.form.birthday,
                in: ...Date(),
                displayedComponents: .date
            )
            .datePickerStyle(.wheel)
            .labelsHidden()
            .padding()

            Spacer()
        }
        .presentationDetents([.height(340)])
        .background(AppColors.secondaryBackground.ignoresSafeArea())
    }

    // MARK: - FEATURE 6: Gender Section
    private var genderSection: some View {
        VStack(alignment: .leading, spacing: AppSpacing.xxSmall) {
            Text("Gender")
                .font(AppFont.caption)
                .foregroundColor(.white.opacity(0.85))
                .padding(.leading, 2)

            Picker("Gender", selection: $viewModel.form.gender) {
                ForEach(Gender.allCases) { option in
                    Text(option.rawValue).tag(option)
                }
            }
            .pickerStyle(.segmented)
            .padding(6)
            .background(Color.white)
            .cornerRadius(4)
        }
    }

    // MARK: - FEATURE 7: Terms & Privacy Section
    private var termsSection: some View {
        Text("By tapping Sign Up, you agree to our **Terms**, **Data Policy** and **Cookie Policy**. You may receive SMS notifications from us and can opt out at any time.")
            .font(AppFont.caption)
            .foregroundColor(.white.opacity(0.85))
    }

    // MARK: - FEATURE 9: Login Redirect Section
    private var loginRedirectSection: some View {
        HStack {
            Spacer()
            Text("Already have an account?")
                .foregroundColor(.white.opacity(0.85))
            Button {
                router.pop()
            } label: {
                Text("Log In")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .underline()
            }
            Spacer()
        }
        .font(AppFont.subheadline)
        .padding(.top, AppSpacing.xSmall)
    }
}

#Preview {
    NavigationStack {
        SignUpView()
            .environmentObject(AuthRouter())
            .environmentObject(AppCoordinator())
    }
}
