public import Datadog_Types_1
public import Datadog_Types_3
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HostMapWidgetInfrastructureRequest: Hashable, Sendable, JSON.Coded {
        public var enrichments: [Datadog.HostMapWidgetScalarRequest]
        public var nodeType: Datadog.HostMapWidgetInfrastructureRequest.NodeType
        public let requestType: Datadog.HostMapWidgetInfrastructureRequest.RequestType
        public var child: Datadog.HostMapWidgetInfrastructureRequestLeaf?
        public var conditionalFormats: [Datadog.WidgetConditionalFormat]?
        public var filter: String?
        public var groupBy: [Datadog.HostMapWidgetGroupBy]?
        public var noGroupHosts: Bool?
        public var noMetricHosts: Bool?
        public var style: Datadog.HostMapWidgetInfrastructureStyle?

        public init(
            enrichments: [Datadog.HostMapWidgetScalarRequest],
            nodeType: Datadog.HostMapWidgetInfrastructureRequest.NodeType,
            child: Datadog.HostMapWidgetInfrastructureRequestLeaf? = nil,
            conditionalFormats: [Datadog.WidgetConditionalFormat]? = nil,
            filter: String? = nil,
            groupBy: [Datadog.HostMapWidgetGroupBy]? = nil,
            noGroupHosts: Bool? = nil,
            noMetricHosts: Bool? = nil,
            style: Datadog.HostMapWidgetInfrastructureStyle? = nil
        ) {
            self.enrichments = enrichments
            self.nodeType = nodeType
            self.child = child
            self.conditionalFormats = conditionalFormats
            self.filter = filter
            self.groupBy = groupBy
            self.noGroupHosts = noGroupHosts
            self.noMetricHosts = noMetricHosts
            self.style = style
            self.requestType = .infrastructureHostmap
        }

        private init(
            enrichments: [Datadog.HostMapWidgetScalarRequest],
            nodeType: Datadog.HostMapWidgetInfrastructureRequest.NodeType,
            requestType: Datadog.HostMapWidgetInfrastructureRequest.RequestType,
            child: Datadog.HostMapWidgetInfrastructureRequestLeaf?,
            conditionalFormats: [Datadog.WidgetConditionalFormat]?,
            filter: String?,
            groupBy: [Datadog.HostMapWidgetGroupBy]?,
            noGroupHosts: Bool?,
            noMetricHosts: Bool?,
            style: Datadog.HostMapWidgetInfrastructureStyle?
        ) {
            self.enrichments = enrichments
            self.nodeType = nodeType
            self.requestType = requestType
            self.child = child
            self.conditionalFormats = conditionalFormats
            self.filter = filter
            self.groupBy = groupBy
            self.noGroupHosts = noGroupHosts
            self.noMetricHosts = noMetricHosts
            self.style = style
        }
    }
}

extension Datadog.HostMapWidgetInfrastructureRequest.NodeType {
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

extension Datadog.HostMapWidgetInfrastructureRequest.RequestType {
    public var description: String { rawValue }
}

extension Datadog.HostMapWidgetInfrastructureRequest {
    public enum NodeType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case container
        case pod
        case cluster
        case other(String)
    }
}

extension Datadog.HostMapWidgetInfrastructureRequest {
    public enum RequestType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case infrastructureHostmap = "infrastructure_hostmap"
    }
}
