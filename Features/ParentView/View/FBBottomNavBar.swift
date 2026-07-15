import SwiftUI

struct FBBottomNavBar: View {
    @ObservedObject var viewModel: BottomNavViewModel
    
    // ফেসবুকের একদম কাছাকাছি ম্যাচিং আউটলাইন আইকন সেট
    private let systemIcons = [
        "house.fill",                // 0: Home (ফেসবুক হোমে ফিল আইকন ইউজ করে)
        "play.square.stack",         // 1: Video / Reels
        "storefront",                // 2: Marketplace / Shop
        "person.2",                  // 3: Groups / Custom Feed
        "bell",                      // 4: Notifications
        "person.crop.circle"         // 5: Profile Placeholder
    ]
    
    var body: some View {
        VStack(spacing: 0) {
            // ফেসবুকের উপরের চিকন লাইট বর্ডার
            Divider()
                .background(Color(.systemGray5))
            
            HStack(spacing: 0) {
                ForEach(0..<6, id: \.self) { index in
                    let isSelected = viewModel.selectedIndex == index
                    
                    Button(action: {
                        viewModel.updateIndex(index)
                    }) {
                        VStack(spacing: 0) {
                            // ১. একটিভ ট্যাব ইন্ডিকেটর (সিলেক্টেড ট্যাবের উপরের নীল আন্ডারলাইনটি)
                            // ফেসবুকের মতো নিচে প্লেস করতে আমরা আইকনের একদম টপে লাইনটি জিরো অপাসিটি দিয়ে হাইড/শো করব
                            Rectangle()
                                .fill(Color.blue)
                                .frame(height: 3)
                                .opacity(isSelected ? 1 : 0)
                                .padding(.horizontal, 4)
                            
                            Spacer()
                            
                            // ২. মেইন আইকন এবং নোটিফিকেশন/প্রোফাইল কাস্টমাইজেশন
                            ZStack {
                                if index == 5 {
                                    // ৬ নম্বর ট্যাব: ফেসবুক প্রোফাইল ইমেজ বাউন্ডারি
                                    Image("user_profile_placeholder") // আপনার অ্যাসেটের নাম দিন
                                        .resizable()
                                        .scaledToFill()
                                        .frame(width: 28, height: 28)
                                        .clipShape(Circle())
                                        .overlay(
                                            Circle()
                                                .stroke(isSelected ? Color.blue : Color.gray.opacity(0.3), lineWidth: isSelected ? 2 : 1)
                                        )
                                } else {
                                    // ১ থেকে ৫ নম্বর ট্যাব: সাধারণ ফেসবুক আইকন স্ট্রাকচার
                                    Image(systemName: systemIcons[index])
                                        .font(.system(size: 23, weight: isSelected ? .medium : .regular))
                                        .foregroundColor(isSelected ? .blue : Color(.darkGray))
                                    
                                    // ৫ নম্বর ট্যাব (Index 4): ফেসবুকের নিখুঁত লাল নোটিফিকেশন ব্যাজ
                                    if index == 4 {
                                        Text("1")
                                            .font(.system(size: 11, weight: .bold))
                                            .foregroundColor(.white)
                                            .frame(width: 18, height: 18)
                                            .background(Color.red)
                                            .clipShape(Circle())
                                            .offset(x: 10, y: -10)
                                    }
                                }
                            }
                            .frame(height: 32)
                            
                            Spacer()
                        }
                    }
                    .buttonStyle(PlainButtonStyle())
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
                }
            }
            .frame(height: 52) // ফেসবুকের স্ট্যান্ডার্ড বটম বার হাইট
            .background(Color(.systemBackground))
        }
    }
}
