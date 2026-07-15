import SwiftUI


struct ParentView: View {
    @StateObject private var navViewModel = BottomNavViewModel()
    
    var body: some View {
        VStack(spacing: 0) {
            ZStack {
                switch navViewModel.selectedIndex {
                case 0:
                    FBHomeView()
                case 1:
                    FBVideoView()
                case 2:
                    FBMarketplaceView()
                case 3:
                    FBGroupsView()
                case 4:
                    FBNotificationsView()
                case 5:
                    FBMenuView()
                default:
                    FBHomeView()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
            
            FBBottomNavBar(viewModel: navViewModel)
        }
        .edgesIgnoringSafeArea(.top)
    }
}
// ১. Home Screen
struct FBHomeView: View {
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            Text("Facebook Home Feed")
                .font(.title2)
                .bold()
                .foregroundColor(.white)
        }
    }
}

// ২. Video / Watch Screen
struct FBVideoView: View {
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            Text("Reels & Videos")
                .font(.title2)
                .bold()
                .foregroundColor(.white)
        }
    }
}

// ৩. Marketplace Screen
struct FBMarketplaceView: View {
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            Text("Marketplace / Shop")
                .font(.title2)
                .bold()
                .foregroundColor(.white)
        }
    }
}

// ৪. Groups / Custom Feed Screen
struct FBGroupsView: View {
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            Text("Groups & Communities")
                .font(.title2)
                .bold()
                .foregroundColor(.white)
        }
    }
}

// ৫. Notifications Screen
struct FBNotificationsView: View {
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            Text("Notifications")
                .font(.title2)
                .bold()
                .foregroundColor(.white)
        }
    }
}

// ৬. Menu / Personal Profile Screen
struct FBMenuView: View {
    var body: some View {
        ZStack {
            Color.black.edgesIgnoringSafeArea(.all)
            Text("Menu & Settings")
                .font(.title2)
                .bold()
                .foregroundColor(.white)
        }
    }
}
#Preview {
    ParentView()
}
