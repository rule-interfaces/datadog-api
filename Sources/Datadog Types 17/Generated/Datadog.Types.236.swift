public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogStreamWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.LogStreamWidgetDefinition.TypeValue
        public var columns: [String]?
        public var description: String?
        public var indexes: [String]?
        public var logset: String?
        public var messageDisplay: Datadog.LogStreamWidgetDefinition.MessageDisplay?
        public var query: String?
        public var showDateColumn: Bool?
        public var showMessageColumn: Bool?
        public var sort: Datadog.WidgetFieldSort?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.LogStreamWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            columns: [String]? = nil,
            description: String? = nil,
            indexes: [String]? = nil,
            logset: String? = nil,
            messageDisplay: Datadog.LogStreamWidgetDefinition.MessageDisplay? = nil,
            query: String? = nil,
            showDateColumn: Bool? = nil,
            showMessageColumn: Bool? = nil,
            sort: Datadog.WidgetFieldSort? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.LogStreamWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.columns = columns
            self.description = description
            self.indexes = indexes
            self.logset = logset
            self.messageDisplay = messageDisplay
            self.query = query
            self.showDateColumn = showDateColumn
            self.showMessageColumn = showMessageColumn
            self.sort = sort
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .logStream
        }

        private init(
            type: Datadog.LogStreamWidgetDefinition.TypeValue,
            columns: [String]?,
            description: String?,
            indexes: [String]?,
            logset: String?,
            messageDisplay: Datadog.LogStreamWidgetDefinition.MessageDisplay?,
            query: String?,
            showDateColumn: Bool?,
            showMessageColumn: Bool?,
            sort: Datadog.WidgetFieldSort?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.LogStreamWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.type = type
            self.columns = columns
            self.description = description
            self.indexes = indexes
            self.logset = logset
            self.messageDisplay = messageDisplay
            self.query = query
            self.showDateColumn = showDateColumn
            self.showMessageColumn = showMessageColumn
            self.sort = sort
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.LogStreamWidgetDefinition.MessageDisplay {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "inline": .inline
            case "expanded-md": .expandedMd
            case "expanded-lg": .expandedLg
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .inline: "inline"
        case .expandedMd: "expanded-md"
        case .expandedLg: "expanded-lg"
        case .other(let value): value
        }
    }
}

extension Datadog.LogStreamWidgetDefinition.TitleAlign {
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

extension Datadog.LogStreamWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogStreamWidgetDefinition {
    public enum MessageDisplay: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case inline
        case expandedMd
        case expandedLg
        case other(String)
    }
}

extension Datadog.LogStreamWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.LogStreamWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logStream = "log_stream"
    }
}
