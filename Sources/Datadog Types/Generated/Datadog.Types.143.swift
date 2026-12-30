public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ChangeWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.ChangeWidgetRequest]
        public let type: Datadog.ChangeWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.ChangeWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.ChangeWidgetRequest],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.ChangeWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .change
        }

        private init(
            requests: [Datadog.ChangeWidgetRequest],
            type: Datadog.ChangeWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.ChangeWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.ChangeWidgetDefinition.TitleAlign {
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

extension Datadog.ChangeWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ChangeWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.ChangeWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case change
    }
}
