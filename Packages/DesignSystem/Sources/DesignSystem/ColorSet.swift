import SwiftUI

public let availableColorsSets: [ColorSetCouple] =
  [
    .init(light: MerinoLight(), dark: MerinoDark()),
    .init(light: AlpineMilk(), dark: AbyssalTrench()),
    .init(light: ButtercreamDiner(), dark: CathodeAmber()),
    .init(light: CoastalLinen(), dark: BasaltShore()),
    .init(light: GlacierMint(), dark: PetrolLagoon()),
    .init(light: LavenderPostcard(), dark: VelvetDusk()),
    .init(light: PeachVeranda(), dark: EmberHollow()),
    .init(light: NewsprintFog(), dark: CharcoalAtelier()),
  ]

public protocol ColorSet: Sendable {
  var name: ColorSetName { get }
  var scheme: ColorScheme { get }
  var tintColor: Color { get set }
  var primaryBackgroundColor: Color { get set }
  var secondaryBackgroundColor: Color { get set }
  var labelColor: Color { get set }
}

public enum ColorScheme: String, Sendable {
  case dark, light
}

public enum ColorSetName: String, Sendable {
  case merinoDark = "Merino Dark"
  case merinoLight = "Merino Light"
  case alpineMilk = "Alpine Milk"
  case abyssalTrench = "Abyssal Trench"
  case buttercreamDiner = "Buttercream Diner"
  case cathodeAmber = "Cathode Amber"
  case coastalLinen = "Coastal Linen"
  case basaltShore = "Basalt Shore"
  case glacierMint = "Glacier Mint"
  case petrolLagoon = "Petrol Lagoon"
  case lavenderPostcard = "Lavender Postcard"
  case velvetDusk = "Velvet Dusk"
  case peachVeranda = "Peach Veranda"
  case emberHollow = "Ember Hollow"
  case newsprintFog = "Newsprint Fog"
  case charcoalAtelier = "Charcoal Atelier"

  public static func replacingLegacy(_ raw: String) -> ColorSetName? {
    switch raw {
    case "Ice Cube - Dark", "Bluesky - Dark":
      .merinoDark
    case "Ice Cube - Light", "Bluesky - Light":
      .merinoLight
    case "Ice Cube Neon - Dark":
      .velvetDusk
    case "Ice Cube Neon - Light":
      .lavenderPostcard
    case "Desert - Dark":
      .cathodeAmber
    case "Desert - Light":
      .buttercreamDiner
    case "Nemesis - Dark":
      .abyssalTrench
    case "Nemesis - Light":
      .alpineMilk
    case "Medium - Dark":
      .petrolLagoon
    case "Medium - Light":
      .glacierMint
    case "Constellation - Dark":
      .basaltShore
    case "Constellation - Light":
      .coastalLinen
    case "Threads - Dark":
      .charcoalAtelier
    case "Threads - Light":
      .newsprintFog
    default:
      nil
    }
  }
}

public struct ColorSetCouple: Identifiable, Sendable {
  public var id: String {
    dark.name.rawValue + light.name.rawValue
  }

  public let light: ColorSet
  public let dark: ColorSet
}

public struct MerinoDark: ColorSet {
  public var name: ColorSetName = .merinoDark
  public var scheme: ColorScheme = .dark
  public var tintColor: Color = .init(hex: 0x3485FA)
  public var primaryBackgroundColor: Color = .init(hex: 0x0D1117)
  public var secondaryBackgroundColor: Color = .init(hex: 0x131519)
  public var labelColor: Color = .init(hex: 0xE6EDF3)

  public init() {}
}

public struct MerinoLight: ColorSet {
  public var name: ColorSetName = .merinoLight
  public var scheme: ColorScheme = .light
  public var tintColor: Color = .init(hex: 0x0667D8)
  public var primaryBackgroundColor: Color = .init(hex: 0xFFFFFF)
  public var secondaryBackgroundColor: Color = .init(hex: 0xECEEF2)
  public var labelColor: Color = .init(hex: 0x1F2328)

  public init() {}
}

public struct AlpineMilk: ColorSet {
  public var name: ColorSetName = .alpineMilk
  public var scheme: ColorScheme = .light
  public var tintColor: Color = .init(hex: 0x2D6FB1)
  public var primaryBackgroundColor: Color = .init(hex: 0xFAFAFA)
  public var secondaryBackgroundColor: Color = .init(hex: 0xF0F0F0)
  public var labelColor: Color = .init(hex: 0x333940)

  public init() {}
}

public struct AbyssalTrench: ColorSet {
  public var name: ColorSetName = .abyssalTrench
  public var scheme: ColorScheme = .dark
  public var tintColor: Color = .init(hex: 0x4FE3C1)
  public var primaryBackgroundColor: Color = .init(hex: 0x06101A)
  public var secondaryBackgroundColor: Color = .init(hex: 0x0D1720)
  public var labelColor: Color = .init(hex: 0xB8CDD9)

  public init() {}
}

public struct ButtercreamDiner: ColorSet {
  public var name: ColorSetName = .buttercreamDiner
  public var scheme: ColorScheme = .light
  public var tintColor: Color = .init(hex: 0xB04827)
  public var primaryBackgroundColor: Color = .init(hex: 0xFBF3DD)
  public var secondaryBackgroundColor: Color = .init(hex: 0xF0E9D6)
  public var labelColor: Color = .init(hex: 0x4D3F33)

  public init() {}
}

public struct CathodeAmber: ColorSet {
  public var name: ColorSetName = .cathodeAmber
  public var scheme: ColorScheme = .dark
  public var tintColor: Color = .init(hex: 0xFFB642)
  public var primaryBackgroundColor: Color = .init(hex: 0x140F08)
  public var secondaryBackgroundColor: Color = .init(hex: 0x1A160F)
  public var labelColor: Color = .init(hex: 0xF0C88A)

  public init() {}
}

public struct CoastalLinen: ColorSet {
  public var name: ColorSetName = .coastalLinen
  public var scheme: ColorScheme = .light
  public var tintColor: Color = .init(hex: 0x127489)
  public var primaryBackgroundColor: Color = .init(hex: 0xFAF6EE)
  public var secondaryBackgroundColor: Color = .init(hex: 0xEFECE5)
  public var labelColor: Color = .init(hex: 0x3D4652)

  public init() {}
}

public struct BasaltShore: ColorSet {
  public var name: ColorSetName = .basaltShore
  public var scheme: ColorScheme = .dark
  public var tintColor: Color = .init(hex: 0x7FD8C4)
  public var primaryBackgroundColor: Color = .init(hex: 0x14181A)
  public var secondaryBackgroundColor: Color = .init(hex: 0x1B1F21)
  public var labelColor: Color = .init(hex: 0xC8D3D3)

  public init() {}
}

public struct GlacierMint: ColorSet {
  public var name: ColorSetName = .glacierMint
  public var scheme: ColorScheme = .light
  public var tintColor: Color = .init(hex: 0x007961)
  public var primaryBackgroundColor: Color = .init(hex: 0xF0F9F6)
  public var secondaryBackgroundColor: Color = .init(hex: 0xE7EFEC)
  public var labelColor: Color = .init(hex: 0x2F4640)

  public init() {}
}

public struct PetrolLagoon: ColorSet {
  public var name: ColorSetName = .petrolLagoon
  public var scheme: ColorScheme = .dark
  public var tintColor: Color = .init(hex: 0x35D0C0)
  public var primaryBackgroundColor: Color = .init(hex: 0x0C1618)
  public var secondaryBackgroundColor: Color = .init(hex: 0x141D1F)
  public var labelColor: Color = .init(hex: 0xC2D8D8)

  public init() {}
}

public struct LavenderPostcard: ColorSet {
  public var name: ColorSetName = .lavenderPostcard
  public var scheme: ColorScheme = .light
  public var tintColor: Color = .init(hex: 0x7657B9)
  public var primaryBackgroundColor: Color = .init(hex: 0xF7F4FB)
  public var secondaryBackgroundColor: Color = .init(hex: 0xEDEAF0)
  public var labelColor: Color = .init(hex: 0x40374F)

  public init() {}
}

public struct VelvetDusk: ColorSet {
  public var name: ColorSetName = .velvetDusk
  public var scheme: ColorScheme = .dark
  public var tintColor: Color = .init(hex: 0xC9A1F0)
  public var primaryBackgroundColor: Color = .init(hex: 0x171122)
  public var secondaryBackgroundColor: Color = .init(hex: 0x1E1828)
  public var labelColor: Color = .init(hex: 0xD6CBE6)

  public init() {}
}

public struct PeachVeranda: ColorSet {
  public var name: ColorSetName = .peachVeranda
  public var scheme: ColorScheme = .light
  public var tintColor: Color = .init(hex: 0xA74F28)
  public var primaryBackgroundColor: Color = .init(hex: 0xFDF3EC)
  public var secondaryBackgroundColor: Color = .init(hex: 0xF2E9E3)
  public var labelColor: Color = .init(hex: 0x4D3A33)

  public init() {}
}

public struct EmberHollow: ColorSet {
  public var name: ColorSetName = .emberHollow
  public var scheme: ColorScheme = .dark
  public var tintColor: Color = .init(hex: 0xF0955C)
  public var primaryBackgroundColor: Color = .init(hex: 0x171210)
  public var secondaryBackgroundColor: Color = .init(hex: 0x1E1917)
  public var labelColor: Color = .init(hex: 0xE0CFC4)

  public init() {}
}

public struct NewsprintFog: ColorSet {
  public var name: ColorSetName = .newsprintFog
  public var scheme: ColorScheme = .light
  public var tintColor: Color = .init(hex: 0xB3402E)
  public var primaryBackgroundColor: Color = .init(hex: 0xF2F2F0)
  public var secondaryBackgroundColor: Color = .init(hex: 0xE8E8E6)
  public var labelColor: Color = .init(hex: 0x333331)

  public init() {}
}

public struct CharcoalAtelier: ColorSet {
  public var name: ColorSetName = .charcoalAtelier
  public var scheme: ColorScheme = .dark
  public var tintColor: Color = .init(hex: 0xE66745)
  public var primaryBackgroundColor: Color = .init(hex: 0x161616)
  public var secondaryBackgroundColor: Color = .init(hex: 0x1D1D1D)
  public var labelColor: Color = .init(hex: 0xD6D2CC)

  public init() {}
}
