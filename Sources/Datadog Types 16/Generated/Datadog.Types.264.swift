public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventTimelineWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var query: String
        public let type: Datadog.EventTimelineWidgetDefinition.TypeValue
        public var description: String?
        public var tagsExecution: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.EventTimelineWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            query: String,
            description: String? = nil,
            tagsExecution: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.EventTimelineWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.query = query
            self.description = description
            self.tagsExecution = tagsExecution
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .eventTimeline
        }

        private init(
            query: String,
            type: Datadog.EventTimelineWidgetDefinition.TypeValue,
            description: String?,
            tagsExecution: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.EventTimelineWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.query = query
            self.type = type
            self.description = description
            self.tagsExecution = tagsExecution
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.EventTimelineWidgetDefinition.TitleAlign {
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

extension Datadog.EventTimelineWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventTimelineWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.EventTimelineWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventTimeline = "event_timeline"
    }
}
