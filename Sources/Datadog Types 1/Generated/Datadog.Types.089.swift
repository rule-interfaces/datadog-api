public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationAttributes: Hashable, Sendable, JSON.Coded {
        public var authorId: String
        public var color: Datadog.AnnotationAttributes.Color
        public var createdAt: Int64
        public var description: String
        public var modifiedAt: Int64
        public var pageId: String
        public var startTime: Int64
        public var type: Datadog.AnnotationAttributes.TypeValue
        public var endTime: Int64?
        public var widgetIds: [String]?

        public init(
            authorId: String,
            color: Datadog.AnnotationAttributes.Color,
            createdAt: Int64,
            description: String,
            modifiedAt: Int64,
            pageId: String,
            startTime: Int64,
            type: Datadog.AnnotationAttributes.TypeValue,
            endTime: Int64? = nil,
            widgetIds: [String]? = nil
        ) {
            self.authorId = authorId
            self.color = color
            self.createdAt = createdAt
            self.description = description
            self.modifiedAt = modifiedAt
            self.pageId = pageId
            self.startTime = startTime
            self.type = type
            self.endTime = endTime
            self.widgetIds = widgetIds
        }
    }
}

extension Datadog.AnnotationAttributes.Color {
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

extension Datadog.AnnotationAttributes.TypeValue {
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

extension Datadog.AnnotationAttributes {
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

extension Datadog.AnnotationAttributes {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointInTime
        case timeRegion
        case other(String)
    }
}
