public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WildcardWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.WildcardWidgetRequest]
        public var specification: Datadog.WildcardWidgetSpecification
        public let type: Datadog.WildcardWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.WildcardWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.WildcardWidgetRequest],
            specification: Datadog.WildcardWidgetSpecification,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.WildcardWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.specification = specification
            self.customLinks = customLinks
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .wildcard
        }

        private init(
            requests: [Datadog.WildcardWidgetRequest],
            specification: Datadog.WildcardWidgetSpecification,
            type: Datadog.WildcardWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.WildcardWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.specification = specification
            self.type = type
            self.customLinks = customLinks
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.WildcardWidgetDefinition.TitleAlign {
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

extension Datadog.WildcardWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.WildcardWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.WildcardWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wildcard
    }
}
