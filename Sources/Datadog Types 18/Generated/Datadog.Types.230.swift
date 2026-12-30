public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatadogLogsDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public let type: Datadog.ObservabilityPipelineDatadogLogsDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var routes: [Datadog.ObservabilityPipelineDatadogLogsDestinationRoute]?

        public init(id: String, inputs: [String], buffer: Datadog.ObservabilityPipelineBufferOptions? = nil, routes: [Datadog.ObservabilityPipelineDatadogLogsDestinationRoute]? = nil) {
            self.id = id
            self.inputs = inputs
            self.buffer = buffer
            self.routes = routes
            self.type = .datadogLogs
        }

        private init(
            id: String,
            inputs: [String],
            type: Datadog.ObservabilityPipelineDatadogLogsDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            routes: [Datadog.ObservabilityPipelineDatadogLogsDestinationRoute]?
        ) {
            self.id = id
            self.inputs = inputs
            self.type = type
            self.buffer = buffer
            self.routes = routes
        }
    }
}

extension Datadog.ObservabilityPipelineDatadogLogsDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDatadogLogsDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case datadogLogs = "datadog_logs"
    }
}
