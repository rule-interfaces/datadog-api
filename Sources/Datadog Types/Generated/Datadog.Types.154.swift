public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RetentionCurveWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.RetentionCurveWidgetRequest]
        public let type: Datadog.RetentionCurveWidgetDefinition.TypeValue
        public var description: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.RetentionCurveWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.RetentionCurveWidgetRequest],
            description: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.RetentionCurveWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .retentionCurve
        }

        private init(
            requests: [Datadog.RetentionCurveWidgetRequest],
            type: Datadog.RetentionCurveWidgetDefinition.TypeValue,
            description: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.RetentionCurveWidgetDefinition.TitleAlign?,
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

extension Datadog.RetentionCurveWidgetDefinition.TitleAlign {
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

extension Datadog.RetentionCurveWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RetentionCurveWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.RetentionCurveWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case retentionCurve = "retention_curve"
    }
}
