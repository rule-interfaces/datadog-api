public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SankeyWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.SankeyWidgetRequest]
        public let type: Datadog.SankeyWidgetDefinition.TypeValue
        public var showOtherLinks: Bool?
        public var sortNodes: Bool?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.SankeyWidgetDefinition.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.SankeyWidgetRequest],
            showOtherLinks: Bool? = nil,
            sortNodes: Bool? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.SankeyWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.showOtherLinks = showOtherLinks
            self.sortNodes = sortNodes
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .sankey
        }

        private init(
            requests: [Datadog.SankeyWidgetRequest],
            type: Datadog.SankeyWidgetDefinition.TypeValue,
            showOtherLinks: Bool?,
            sortNodes: Bool?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.SankeyWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.showOtherLinks = showOtherLinks
            self.sortNodes = sortNodes
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.SankeyWidgetDefinition.TitleAlign {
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

extension Datadog.SankeyWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SankeyWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.SankeyWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sankey
    }
}
