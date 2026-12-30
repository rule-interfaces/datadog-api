public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableWidgetTextFormatRule: Hashable, Sendable, JSON.Coded {
        public var match: Datadog.TableWidgetTextFormatMatch
        public var customBgColor: String?
        public var customFgColor: String?
        public var palette: Datadog.TableWidgetTextFormatRule.Palette?
        public var replace: Datadog.TableWidgetTextFormatReplace?

        public init(
            match: Datadog.TableWidgetTextFormatMatch,
            customBgColor: String? = nil,
            customFgColor: String? = nil,
            palette: Datadog.TableWidgetTextFormatRule.Palette? = nil,
            replace: Datadog.TableWidgetTextFormatReplace? = nil
        ) {
            self.match = match
            self.customBgColor = customBgColor
            self.customFgColor = customFgColor
            self.palette = palette
            self.replace = replace
        }
    }
}

extension Datadog.TableWidgetTextFormatRule.Palette {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "white_on_red": .whiteOnRed
            case "white_on_yellow": .whiteOnYellow
            case "white_on_green": .whiteOnGreen
            case "black_on_light_red": .blackOnLightRed
            case "black_on_light_yellow": .blackOnLightYellow
            case "black_on_light_green": .blackOnLightGreen
            case "red_on_white": .redOnWhite
            case "yellow_on_white": .yellowOnWhite
            case "green_on_white": .greenOnWhite
            case "custom_bg": .customBg
            case "custom_text": .customText
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .whiteOnRed: "white_on_red"
        case .whiteOnYellow: "white_on_yellow"
        case .whiteOnGreen: "white_on_green"
        case .blackOnLightRed: "black_on_light_red"
        case .blackOnLightYellow: "black_on_light_yellow"
        case .blackOnLightGreen: "black_on_light_green"
        case .redOnWhite: "red_on_white"
        case .yellowOnWhite: "yellow_on_white"
        case .greenOnWhite: "green_on_white"
        case .customBg: "custom_bg"
        case .customText: "custom_text"
        case .other(let value): value
        }
    }
}

extension Datadog.TableWidgetTextFormatRule {
    public enum Palette: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case whiteOnRed
        case whiteOnYellow
        case whiteOnGreen
        case blackOnLightRed
        case blackOnLightYellow
        case blackOnLightGreen
        case redOnWhite
        case yellowOnWhite
        case greenOnWhite
        case customBg
        case customText
        case other(String)
    }
}
