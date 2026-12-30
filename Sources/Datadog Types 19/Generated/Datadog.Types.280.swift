public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapWidgetDefinitionServiceMap: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.TopologyRequestServiceMap]
        public let type: Datadog.TopologyMapWidgetDefinitionServiceMap.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.TopologyMapWidgetDefinitionServiceMap.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.TopologyRequestServiceMap],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.TopologyMapWidgetDefinitionServiceMap.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.requests = requests
            self.customLinks = customLinks
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .topologyMap
        }

        private init(
            requests: [Datadog.TopologyRequestServiceMap],
            type: Datadog.TopologyMapWidgetDefinitionServiceMap.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.TopologyMapWidgetDefinitionServiceMap.TitleAlign?,
            titleSize: String?
        ) {
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.TopologyMapWidgetDefinitionServiceMap.TitleAlign {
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

extension Datadog.TopologyMapWidgetDefinitionServiceMap.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapWidgetDefinitionServiceMap {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.TopologyMapWidgetDefinitionServiceMap {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topologyMap = "topology_map"
    }
}
