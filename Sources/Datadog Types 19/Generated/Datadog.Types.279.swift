public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapWidgetDefinitionDataStreams: Hashable, Sendable, JSON.Coded {
        public var requests: [Datadog.TopologyRequestDataStreams]
        public let type: Datadog.TopologyMapWidgetDefinitionDataStreams.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var description: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.TopologyMapWidgetDefinitionDataStreams.TitleAlign?
        public var titleSize: String?

        public init(
            requests: [Datadog.TopologyRequestDataStreams],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            description: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.TopologyMapWidgetDefinitionDataStreams.TitleAlign? = nil,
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
            requests: [Datadog.TopologyRequestDataStreams],
            type: Datadog.TopologyMapWidgetDefinitionDataStreams.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            description: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.TopologyMapWidgetDefinitionDataStreams.TitleAlign?,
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

extension Datadog.TopologyMapWidgetDefinitionDataStreams.TitleAlign {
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

extension Datadog.TopologyMapWidgetDefinitionDataStreams.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapWidgetDefinitionDataStreams {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.TopologyMapWidgetDefinitionDataStreams {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topologyMap = "topology_map"
    }
}
