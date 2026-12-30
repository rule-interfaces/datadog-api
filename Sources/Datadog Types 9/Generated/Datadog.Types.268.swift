public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WidgetConditionalFormat: Hashable, Sendable, JSON.Coded {
        public var comparator: String
        public var palette: Datadog.WidgetConditionalFormat.Palette
        public var value: Double
        public var customBgColor: String?
        public var customFgColor: String?
        public var hideValue: Bool?
        public var imageUrl: String?
        public var metric: String?
        public var timeframe: String?

        public init(
            comparator: String,
            palette: Datadog.WidgetConditionalFormat.Palette,
            value: Double,
            customBgColor: String? = nil,
            customFgColor: String? = nil,
            hideValue: Bool? = nil,
            imageUrl: String? = nil,
            metric: String? = nil,
            timeframe: String? = nil
        ) {
            self.comparator = comparator
            self.palette = palette
            self.value = value
            self.customBgColor = customBgColor
            self.customFgColor = customFgColor
            self.hideValue = hideValue
            self.imageUrl = imageUrl
            self.metric = metric
            self.timeframe = timeframe
        }
    }
}

extension Datadog.WidgetConditionalFormat.Palette {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "blue": .blue
            case "custom_bg": .customBg
            case "custom_image": .customImage
            case "custom_text": .customText
            case "gray_on_white": .grayOnWhite
            case "grey": .grey
            case "green": .green
            case "orange": .orange
            case "red": .red
            case "red_on_white": .redOnWhite
            case "white_on_gray": .whiteOnGray
            case "white_on_green": .whiteOnGreen
            case "green_on_white": .greenOnWhite
            case "white_on_red": .whiteOnRed
            case "white_on_yellow": .whiteOnYellow
            case "yellow_on_white": .yellowOnWhite
            case "black_on_light_yellow": .blackOnLightYellow
            case "black_on_light_green": .blackOnLightGreen
            case "black_on_light_red": .blackOnLightRed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .blue: "blue"
        case .customBg: "custom_bg"
        case .customImage: "custom_image"
        case .customText: "custom_text"
        case .grayOnWhite: "gray_on_white"
        case .grey: "grey"
        case .green: "green"
        case .orange: "orange"
        case .red: "red"
        case .redOnWhite: "red_on_white"
        case .whiteOnGray: "white_on_gray"
        case .whiteOnGreen: "white_on_green"
        case .greenOnWhite: "green_on_white"
        case .whiteOnRed: "white_on_red"
        case .whiteOnYellow: "white_on_yellow"
        case .yellowOnWhite: "yellow_on_white"
        case .blackOnLightYellow: "black_on_light_yellow"
        case .blackOnLightGreen: "black_on_light_green"
        case .blackOnLightRed: "black_on_light_red"
        case .other(let value): value
        }
    }
}

extension Datadog.WidgetConditionalFormat {
    public enum Palette: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case blue
        case customBg
        case customImage
        case customText
        case grayOnWhite
        case grey
        case green
        case orange
        case red
        case redOnWhite
        case whiteOnGray
        case whiteOnGreen
        case greenOnWhite
        case whiteOnRed
        case whiteOnYellow
        case yellowOnWhite
        case blackOnLightYellow
        case blackOnLightGreen
        case blackOnLightRed
        case other(String)
    }
}
