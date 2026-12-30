public import Datadog_Types_1
public import Datadog_Types_3
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetDefinition: Hashable, Sendable, JSON.Coded {
        public var requests: Datadog.HostMapWidgetDefinitionRequests
        public let type: Datadog.HostMapWidgetDefinition.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var group: [String]?
        public var noGroupHosts: Bool?
        public var noMetricHosts: Bool?
        public var nodeType: Datadog.HostMapWidgetDefinition.NodeType?
        public var notes: String?
        public var scope: [String]?
        public var style: Datadog.HostMapWidgetDefinitionStyle?
        public var title: String?
        public var titleAlign: Datadog.HostMapWidgetDefinition.TitleAlign?
        public var titleSize: String?

        @inline(never)
        public init(
            requests: Datadog.HostMapWidgetDefinitionRequests,
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            group: [String]? = nil,
            noGroupHosts: Bool? = nil,
            noMetricHosts: Bool? = nil,
            nodeType: Datadog.HostMapWidgetDefinition.NodeType? = nil,
            notes: String? = nil,
            scope: [String]? = nil,
            style: Datadog.HostMapWidgetDefinitionStyle? = nil,
            title: String? = nil,
            titleAlign: Datadog.HostMapWidgetDefinition.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.group = group
            self.noGroupHosts = noGroupHosts
            self.noMetricHosts = noMetricHosts
            self.nodeType = nodeType
            self.notes = notes
            self.scope = scope
            self.style = style
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .hostmap
        }

        private init(
            requests: Datadog.HostMapWidgetDefinitionRequests,
            type: Datadog.HostMapWidgetDefinition.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            group: [String]?,
            noGroupHosts: Bool?,
            noMetricHosts: Bool?,
            nodeType: Datadog.HostMapWidgetDefinition.NodeType?,
            notes: String?,
            scope: [String]?,
            style: Datadog.HostMapWidgetDefinitionStyle?,
            title: String?,
            titleAlign: Datadog.HostMapWidgetDefinition.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.group = group
            self.noGroupHosts = noGroupHosts
            self.noMetricHosts = noMetricHosts
            self.nodeType = nodeType
            self.notes = notes
            self.scope = scope
            self.style = style
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.HostMapWidgetDefinition.NodeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "container": .container
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .container: "container"
        case .other(let value): value
        }
    }
}

extension Datadog.HostMapWidgetDefinition.TitleAlign {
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

extension Datadog.HostMapWidgetDefinition.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.HostMapWidgetDefinition {
    public enum NodeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case container
        case other(String)
    }
}

extension Datadog.HostMapWidgetDefinition {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.HostMapWidgetDefinition {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case hostmap
    }
}
