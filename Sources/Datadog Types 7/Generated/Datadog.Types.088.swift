public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecureEmbedViewingPreferences: Hashable, Sendable, JSON.Coded {
        public var highDensity: Bool?
        public var theme: Datadog.SecureEmbedViewingPreferences.Theme?

        public init(highDensity: Bool? = nil, theme: Datadog.SecureEmbedViewingPreferences.Theme? = nil) {
            self.highDensity = highDensity
            self.theme = theme
        }
    }
}

extension Datadog.SecureEmbedViewingPreferences.Theme {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "system": .system
            case "light": .light
            case "dark": .dark
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .system: "system"
        case .light: "light"
        case .dark: "dark"
        case .other(let value): value
        }
    }
}

extension Datadog.SecureEmbedViewingPreferences {
    public enum Theme: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case system
        case light
        case dark
        case other(String)
    }
}
