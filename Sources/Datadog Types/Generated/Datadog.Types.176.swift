public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_21
public import Datadog_Types_23
public import Datadog_Types_3
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetDefinitionRequests: Hashable, Sendable, JSON.Coded {
        public var child: Datadog.HostMapWidgetInfrastructureRequest?
        public var conditionalFormats: [Datadog.WidgetConditionalFormat]?
        public var enrichments: [Datadog.HostMapWidgetScalarRequest]?
        public var fill: Datadog.HostMapRequest?
        public var filter: String?
        public var groupBy: [Datadog.HostMapWidgetGroupBy]?
        public var limit: Int64?
        public var noGroupHosts: Bool?
        public var noMetricHosts: Bool?
        public var nodeType: Datadog.HostMapWidgetDefinitionRequests.NodeType?
        public var projection: Datadog.HostMapWidgetProjection?
        public var query: Datadog.DatasetListQuery?
        public var requestType: Datadog.HostMapWidgetDefinitionRequests.RequestType?
        public var size: Datadog.HostMapRequest?
        public var style: Datadog.HostMapWidgetInfrastructureStyle?

        @inline(never)
        public init(
            child: Datadog.HostMapWidgetInfrastructureRequest? = nil,
            conditionalFormats: [Datadog.WidgetConditionalFormat]? = nil,
            enrichments: [Datadog.HostMapWidgetScalarRequest]? = nil,
            fill: Datadog.HostMapRequest? = nil,
            filter: String? = nil,
            groupBy: [Datadog.HostMapWidgetGroupBy]? = nil,
            limit: Int64? = nil,
            noGroupHosts: Bool? = nil,
            noMetricHosts: Bool? = nil,
            nodeType: Datadog.HostMapWidgetDefinitionRequests.NodeType? = nil,
            projection: Datadog.HostMapWidgetProjection? = nil,
            query: Datadog.DatasetListQuery? = nil,
            requestType: Datadog.HostMapWidgetDefinitionRequests.RequestType? = nil,
            size: Datadog.HostMapRequest? = nil,
            style: Datadog.HostMapWidgetInfrastructureStyle? = nil
        ) {
            self.child = child
            self.conditionalFormats = conditionalFormats
            self.enrichments = enrichments
            self.fill = fill
            self.filter = filter
            self.groupBy = groupBy
            self.limit = limit
            self.noGroupHosts = noGroupHosts
            self.noMetricHosts = noMetricHosts
            self.nodeType = nodeType
            self.projection = projection
            self.query = query
            self.requestType = requestType
            self.size = size
            self.style = style
        }
    }
}

extension Datadog.HostMapWidgetDefinitionRequests.NodeType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "host": .host
            case "container": .container
            case "pod": .pod
            case "cluster": .cluster
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "host"
        case .container: "container"
        case .pod: "pod"
        case .cluster: "cluster"
        case .other(let value): value
        }
    }
}

extension Datadog.HostMapWidgetDefinitionRequests.RequestType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "infrastructure_hostmap": .infrastructureHostmap
            case "data_projection": .dataProjection
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .infrastructureHostmap: "infrastructure_hostmap"
        case .dataProjection: "data_projection"
        case .other(let value): value
        }
    }
}

extension Datadog.HostMapWidgetDefinitionRequests {
    public enum NodeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case container
        case pod
        case cluster
        case other(String)
    }
}

extension Datadog.HostMapWidgetDefinitionRequests {
    public enum RequestType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case infrastructureHostmap
        case dataProjection
        case other(String)
    }
}
