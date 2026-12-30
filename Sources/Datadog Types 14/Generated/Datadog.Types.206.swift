public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceMapWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var filters: [String]
        public var service: String
        public let type: Datadog.ServiceMapWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var title: String?
        public var titleAlign: Datadog.ServiceMapWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            filters: [String],
            service: String,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            title: String? = nil,
            titleAlign: Datadog.ServiceMapWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.filters = filters
            self.service = service
            self.customLinks = customLinks
            self.description = description
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .servicemap
        }

        private init(
            filters: [String],
            service: String,
            type: Datadog.ServiceMapWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            title: String?,
            titleAlign: Datadog.ServiceMapWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.filters = filters
            self.service = service
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.ServiceMapWidgetDefinition.TitleAlign {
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

extension Datadog.ServiceMapWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ServiceMapWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.ServiceMapWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case servicemap
    }
}
