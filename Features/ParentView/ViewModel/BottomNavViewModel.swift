import Combine
import Foundation

class BottomNavViewModel: ObservableObject {
    @Published var selectedIndex: Int = 0 // ডিফল্ট হোম সিলেক্ট থাকবে
    
    func updateIndex(_ index: Int) {
        selectedIndex = index
    }
}
