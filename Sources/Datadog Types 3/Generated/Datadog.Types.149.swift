public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FreeTextWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var text: String
        public let type: Datadog.FreeTextWidgetDefinition.TypeValue
        public var backgroundColor: String?
        public var color: String?
        public var fontSize: String?
        public var textAlign: Datadog.FreeTextWidgetDefinition.TextAlign?

        public init(text: String, backgroundColor: String? = nil, color: String? = nil, fontSize: String? = nil, textAlign: Datadog.FreeTextWidgetDefinition.TextAlign? = nil) {
            self.text = text
            self.backgroundColor = backgroundColor
            self.color = color
            self.fontSize = fontSize
            self.textAlign = textAlign
            self.type = .freeText
        }

        private init(
            text: String,
            type: Datadog.FreeTextWidgetDefinition.TypeValue,
            backgroundColor: String?,
            color: String?,
            fontSize: String?,
            textAlign: Datadog.FreeTextWidgetDefinition.TextAlign?
        ) {
            self.text = text
            self.type = type
            self.backgroundColor = backgroundColor
            self.color = color
            self.fontSize = fontSize
            self.textAlign = textAlign
        }
    }
}

extension Datadog.FreeTextWidgetDefinition.TextAlign {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "center": .center
            case "left": .left
            case "right": .right
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .center: "center"
        case .left: "left"
        case .right: "right"
        case .other(let value): value
        }
    }
}

extension Datadog.FreeTextWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FreeTextWidgetDefinition {
    public enum TextAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.FreeTextWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case freeText = "free_text"
    }
}
