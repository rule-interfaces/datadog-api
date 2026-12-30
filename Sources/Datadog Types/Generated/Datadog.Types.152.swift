public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JourneyMapWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.JourneyMapWidgetRequest]
        public let type: Datadog.JourneyMapWidgetDefinition.TypeValue
        public var description: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.JourneyMapWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.JourneyMapWidgetRequest],
            description: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.JourneyMapWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .journeyMap
        }

        private init(
            requests: [Datadog.JourneyMapWidgetRequest],
            type: Datadog.JourneyMapWidgetDefinition.TypeValue,
            description: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.JourneyMapWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.JourneyMapWidgetDefinition.TitleAlign {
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

extension Datadog.JourneyMapWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.JourneyMapWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.JourneyMapWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case journeyMap = "journey_map"
    }
}
