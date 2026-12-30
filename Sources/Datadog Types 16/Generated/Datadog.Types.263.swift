public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventStreamWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var query: String
        public let type: Datadog.EventStreamWidgetDefinition.TypeValue
        public var description: String?
        public var eventSize: Datadog.EventStreamWidgetDefinition.EventSize?
        public var tagsExecution: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.EventStreamWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            query: String,
            description: String? = nil,
            eventSize: Datadog.EventStreamWidgetDefinition.EventSize? = nil,
            tagsExecution: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.EventStreamWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.query = query
            self.description = description
            self.eventSize = eventSize
            self.tagsExecution = tagsExecution
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .eventStream
        }

        private init(
            query: String,
            type: Datadog.EventStreamWidgetDefinition.TypeValue,
            description: String?,
            eventSize: Datadog.EventStreamWidgetDefinition.EventSize?,
            tagsExecution: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.EventStreamWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.query = query
            self.type = type
            self.description = description
            self.eventSize = eventSize
            self.tagsExecution = tagsExecution
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.EventStreamWidgetDefinition.EventSize {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "s": .s
            case "l": .l
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .s: "s"
        case .l: "l"
        case .other(let value): value
        }
    }
}

extension Datadog.EventStreamWidgetDefinition.TitleAlign {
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

extension Datadog.EventStreamWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventStreamWidgetDefinition {
    public enum EventSize: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case s
        case l
        case other(String)
    }
}

extension Datadog.EventStreamWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.EventStreamWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventStream = "event_stream"
    }
}
