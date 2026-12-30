public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOListWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.SLOListWidgetRequest]
        public let type: Datadog.SLOListWidgetDefinition.TypeValue
        public var description: String?
        public var title: String?
        public var titleAlign: Datadog.SLOListWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.SLOListWidgetRequest],
            description: String? = nil,
            title: String? = nil,
            titleAlign: Datadog.SLOListWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.description = description
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .sloList
        }

        private init(
            requests: [Datadog.SLOListWidgetRequest],
            type: Datadog.SLOListWidgetDefinition.TypeValue,
            description: String?,
            title: String?,
            titleAlign: Datadog.SLOListWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.description = description
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.SLOListWidgetDefinition.TitleAlign {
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

extension Datadog.SLOListWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SLOListWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.SLOListWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sloList = "slo_list"
    }
}
