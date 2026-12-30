public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var color: Datadog.AnnotationCreateAttributes.Color
        public var description: String
        public var pageId: String
        public var startTime: Int64
        public var type: Datadog.AnnotationCreateAttributes.TypeValue
        public var endTime: Int64?
        public var widgetIds: [String]?

        public init(
            color: Datadog.AnnotationCreateAttributes.Color,
            description: String,
            pageId: String,
            startTime: Int64,
            type: Datadog.AnnotationCreateAttributes.TypeValue,
            endTime: Int64? = nil,
            widgetIds: [String]? = nil
        ) {
            self.color = color
            self.description = description
            self.pageId = pageId
            self.startTime = startTime
            self.type = type
            self.endTime = endTime
            self.widgetIds = widgetIds
        }
    }
}

extension Datadog.AnnotationCreateAttributes.Color {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "gray": .gray
            case "blue": .blue
            case "purple": .purple
            case "green": .green
            case "yellow": .yellow
            case "red": .red
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gray: "gray"
        case .blue: "blue"
        case .purple: "purple"
        case .green: "green"
        case .yellow: "yellow"
        case .red: "red"
        case .other(let value): value
        }
    }
}

extension Datadog.AnnotationCreateAttributes.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pointInTime": .pointInTime
            case "timeRegion": .timeRegion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pointInTime: "pointInTime"
        case .timeRegion: "timeRegion"
        case .other(let value): value
        }
    }
}

extension Datadog.AnnotationCreateAttributes {
    public enum Color: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gray
        case blue
        case purple
        case green
        case yellow
        case red
        case other(String)
    }
}

extension Datadog.AnnotationCreateAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointInTime
        case timeRegion
        case other(String)
    }
}
