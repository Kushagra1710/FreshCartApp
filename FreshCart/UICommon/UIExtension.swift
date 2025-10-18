

import SwiftUI

enum Gilroy: String {
    case regular = "Gilroy-Regular"
    case medium = "Gilroy-Medium"
    case semibold = "Gilroy-SemiBold"
    case bold = "Gilroy-Bold"
}

extension Font {
    static func customfont(_ font: Gilroy, fontSize: CGFloat) -> Font {
        custom(font.rawValue, size: fontSize)
    }
}

extension CGFloat {
    
    /// Safely retrieves the current screen via connected scenes (no deprecation)
    private static var currentScreen: UIScreen? {
        UIApplication.shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.screen }
            .first
    }
    
    /// Safely retrieves the current key window for insets (no deprecation)
    private static var keyWindow: UIWindow? {
        UIApplication.shared.connectedScenes
            .compactMap { ($0 as? UIWindowScene)?.windows.first(where: { $0.isKeyWindow }) }
            .first
    }

    static var screenWidth: CGFloat {
        currentScreen?.bounds.width ?? 0
    }

    static var screenHeight: CGFloat {
        currentScreen?.bounds.height ?? 0
    }

    static func widthPer(per: Double) -> Double {
        Double(screenWidth) * per
    }

    static func heightPer(per: Double) -> Double {
        Double(screenHeight) * per
    }

    static var topInsets: Double {
        Double(keyWindow?.safeAreaInsets.top ?? 0)
    }

    static var bottomInsets: Double {
        Double(keyWindow?.safeAreaInsets.bottom ?? 0)
    }

    static var horizontalInsets: Double {
        let insets = keyWindow?.safeAreaInsets ?? .zero
        return Double(insets.left + insets.right)
    }

    static var verticalInsets: Double {
        let insets = keyWindow?.safeAreaInsets ?? .zero
        return Double(insets.top + insets.bottom)
    }
}

extension Color {
    
    static var primaryApp: Color { Color(hex: "53B175") }
    static var primaryText: Color { Color(hex: "030303") }
    static var secondaryText: Color { Color(hex: "828282") }
    static var textTitle: Color { Color(hex: "7C7C7C") }
    static var placeholder: Color { Color(hex: "B1B1B1") }
    static var darkGray: Color { Color(hex: "4C4F4D") }

    init(hex: String) {
        let hex = hex.trimmingCharacters(in: .alphanumerics.inverted)
        var int: UInt64 = 0
        Scanner(string: hex).scanHexInt64(&int)
        let a, r, g, b: UInt64
        switch hex.count {
            case 3: (a, r, g, b) = (255, (int >> 8) * 17,
                                    (int >> 4 & 0xF) * 17,
                                    (int & 0xF) * 17)
            case 6: (a, r, g, b) = (255, int >> 16,
                                    int >> 8 & 0xFF,
                                    int & 0xFF)
            case 8: (a, r, g, b) = (int >> 24,
                                    int >> 16 & 0xFF,
                                    int >> 8 & 0xFF,
                                    int & 0xFF)
            default: (a, r, g, b) = (1, 1, 1, 0)
        }

        self.init(
            .sRGB,
            red: Double(r) / 255,
            green: Double(g) / 255,
            blue:  Double(b) / 255,
            opacity: Double(a) / 255
        )
    }
}

struct ShowButton: ViewModifier {
    @Binding var isShow: Bool

    func body(content: Content) -> some View {
        HStack {
            content
            Button {
                isShow.toggle()
            } label: {
                Image(systemName: !isShow ? "eye.fill" : "eye.slash.fill")
                    .foregroundColor(.textTitle)
            }
        }
    }
}

extension View {
    func cornerRadius(_ radius: CGFloat, corner: UIRectCorner) -> some View {
        clipShape(RoundedCorner(radius: radius, corners: corner))
    }
}

struct RoundedCorner: Shape {
    var radius: CGFloat = .infinity
    var corners: UIRectCorner = .allCorners

    func path(in rect: CGRect) -> Path {
        let path = UIBezierPath(
            roundedRect: rect,
            byRoundingCorners: corners,
            cornerRadii: CGSize(width: radius, height: radius)
        )
        return Path(path.cgPath)
    }
}
