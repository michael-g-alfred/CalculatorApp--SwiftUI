// MARK: - Color Assets Reference
// Add these colors to Assets.xcassets > Colors:
//
// Background     : #0D0D0D  (very dark, near black)
// AccentOrange   : #FF7A2F  (vibrant orange, Any appearance)
//                  Light: #FF9555
// NumberGray     : #1C1C1E  (elevated dark surface)
// UtilityGray    : #D4D4D2  (light gray, like Apple Calculator)
// DarkText       : #1C1C1E  (dark text for utility buttons)
//
// MARK: - Usage in Assets.xcassets
// Create a "New Color Set" for each name above.
// Set appearance to "Any, Dark" and input the hex values.
//
// MARK: - Alternative: Programmatic Colors
// If you prefer not to use asset catalog, replace Color("AccentOrange") etc.
// with these literals in the source files:
//
// extension Color {
//     static let background    = Color(hex: "0D0D0D")
//     static let accentOrange  = Color(hex: "FF7A2F")
//     static let numberGray    = Color(hex: "1C1C1E")
//     static let utilityGray   = Color(hex: "D4D4D2")
//     static let darkText      = Color(hex: "1C1C1E")
// }
//
// extension Color {
//     init(hex: String) {
//         let hex = hex.trimmingCharacters(in: CharacterSet.alphanumerics.inverted)
//         var int: UInt64 = 0
//         Scanner(string: hex).scanHexInt64(&int)
//         let a, r, g, b: UInt64
//         switch hex.count {
//         case 3: (a,r,g,b) = (255,(int>>8)*17,(int>>4&0xF)*17,(int&0xF)*17)
//         case 6: (a,r,g,b) = (255,int>>16,int>>8&0xFF,int&0xFF)
//         case 8: (a,r,g,b) = (int>>24,int>>16&0xFF,int>>8&0xFF,int&0xFF)
//         default:(a,r,g,b) = (255,0,0,0)
//         }
//         self.init(.sRGB,red:Double(r)/255,green:Double(g)/255,blue:Double(b)/255,opacity:Double(a)/255)
//     }
// }
