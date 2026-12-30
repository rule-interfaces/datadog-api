public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TopologyMapWidgetDefinitionCustom: Hashable, Sendable, JSON.Coded {
        public var layout: Datadog.TopologyMapLayout
        public var requests: [Datadog.TopologyRequestCustom]
        public let type: Datadog.TopologyMapWidgetDefinitionCustom.TypeValue
        public var customLinks: [Datadog.WidgetCustomLink]?
        public var data: Datadog.TopologyMapInlineData?
        public var description: String?
        public var time: Datadog.WidgetTime?
        public var title: String?
        public var titleAlign: Datadog.TopologyMapWidgetDefinitionCustom.TitleAlign?
        public var titleSize: String?

        public init(
            layout: Datadog.TopologyMapLayout,
            requests: [Datadog.TopologyRequestCustom],
            customLinks: [Datadog.WidgetCustomLink]? = nil,
            data: Datadog.TopologyMapInlineData? = nil,
            description: String? = nil,
            time: Datadog.WidgetTime? = nil,
            title: String? = nil,
            titleAlign: Datadog.TopologyMapWidgetDefinitionCustom.TitleAlign? = nil,
            titleSize: String? = nil
        ) {
            self.layout = layout
            self.requests = requests
            self.customLinks = customLinks
            self.data = data
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
            self.type = .topologyMap
        }

        private init(
            layout: Datadog.TopologyMapLayout,
            requests: [Datadog.TopologyRequestCustom],
            type: Datadog.TopologyMapWidgetDefinitionCustom.TypeValue,
            customLinks: [Datadog.WidgetCustomLink]?,
            data: Datadog.TopologyMapInlineData?,
            description: String?,
            time: Datadog.WidgetTime?,
            title: String?,
            titleAlign: Datadog.TopologyMapWidgetDefinitionCustom.TitleAlign?,
            titleSize: String?
        ) {
            self.layout = layout
            self.requests = requests
            self.type = type
            self.customLinks = customLinks
            self.data = data
            self.description = description
            self.time = time
            self.title = title
            self.titleAlign = titleAlign
            self.titleSize = titleSize
        }
    }
}

extension Datadog.TopologyMapWidgetDefinitionCustom.TitleAlign {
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

extension Datadog.TopologyMapWidgetDefinitionCustom.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TopologyMapWidgetDefinitionCustom {
    public enum TitleAlign: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case center
        case left
        case right
        case other(String)
    }
}

extension Datadog.TopologyMapWidgetDefinitionCustom {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case topologyMap = "topology_map"
    }
}
