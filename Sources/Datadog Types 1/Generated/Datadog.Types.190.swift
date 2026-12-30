public import Coder
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnnotationInPage: Hashable, Sendable, JSON.Coded {
        public var authorId: String
        public var color: Datadog.AnnotationInPage.Color
        public var createdAt: Int64
        public var description: String
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var modifiedAt: Int64
        public var pageId: String
        public var startTime: Int64
        public var type: Datadog.AnnotationInPage.TypeValue
        public var endTime: Int64?
        public var widgetIds: [String]?

        public init(
            authorId: String,
            color: Datadog.AnnotationInPage.Color,
            createdAt: Int64,
            description: String,
            id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            modifiedAt: Int64,
            pageId: String,
            startTime: Int64,
            type: Datadog.AnnotationInPage.TypeValue,
            endTime: Int64? = nil,
            widgetIds: [String]? = nil
        ) {
            self.authorId = authorId
            self.color = color
            self.createdAt = createdAt
            self.description = description
            self.id = id
            self.modifiedAt = modifiedAt
            self.pageId = pageId
            self.startTime = startTime
            self.type = type
            self.endTime = endTime
            self.widgetIds = widgetIds
        }
    }
}

extension Datadog.AnnotationInPage.Color {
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

extension Datadog.AnnotationInPage.TypeValue {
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

extension Datadog.AnnotationInPage {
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

extension Datadog.AnnotationInPage {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pointInTime
        case timeRegion
        case other(String)
    }
}
