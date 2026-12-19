import SwiftUI

public enum cornerRad {
    public static var component: CGFloat { 18 }
    public static var platter: CGFloat { 26 }
    public static var sPlatter: CGFloat { 16 }
    public static var terminal: CGFloat { 24 }
}

public enum spacing {
    public static var creditCell: CGFloat { 14 }
}

public enum width {
    public static var headerIcon: CGFloat { 24 }
}

public extension EdgeInsets {
    static let sectionInsets = EdgeInsets(top: 6, leading: 15, bottom: 6, trailing: 15)
}

public extension Animation {
    static let iconUpdate = Animation.spring(response: 0.3, dampingFraction: 0.82)
}

enum RKStyle {
    static let cyan = Color(red: 0.0, green: 0.88, blue: 0.96)
    static let green = Color(red: 0.20, green: 0.88, blue: 0.48)
    static let background = Color(red: 0.035, green: 0.043, blue: 0.065)
    static let panel = Color.white.opacity(0.065)
}
