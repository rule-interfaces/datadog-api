public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineDatabricksZerobusDestination: Hashable, Sendable, JSON.Coded {
        public var auth: Datadog.ObservabilityPipelineDatabricksZerobusDestinationAuth
        public var id: String
        public var inputs: [String]
        public var tableName: String
        public let type: Datadog.ObservabilityPipelineDatabricksZerobusDestination.TypeValue
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var ingestionEndpointKey: String?
        public var unityCatalogEndpointKey: String?

        public init(
            auth: Datadog.ObservabilityPipelineDatabricksZerobusDestinationAuth,
            id: String,
            inputs: [String],
            tableName: String,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            ingestionEndpointKey: String? = nil,
            unityCatalogEndpointKey: String? = nil
        ) {
            self.auth = auth
            self.id = id
            self.inputs = inputs
            self.tableName = tableName
            self.buffer = buffer
            self.ingestionEndpointKey = ingestionEndpointKey
            self.unityCatalogEndpointKey = unityCatalogEndpointKey
            self.type = .databricksZerobus
        }

        private init(
            auth: Datadog.ObservabilityPipelineDatabricksZerobusDestinationAuth,
            id: String,
            inputs: [String],
            tableName: String,
            type: Datadog.ObservabilityPipelineDatabricksZerobusDestination.TypeValue,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            ingestionEndpointKey: String?,
            unityCatalogEndpointKey: String?
        ) {
            self.auth = auth
            self.id = id
            self.inputs = inputs
            self.tableName = tableName
            self.type = type
            self.buffer = buffer
            self.ingestionEndpointKey = ingestionEndpointKey
            self.unityCatalogEndpointKey = unityCatalogEndpointKey
        }
    }
}

extension Datadog.ObservabilityPipelineDatabricksZerobusDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineDatabricksZerobusDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case databricksZerobus = "databricks_zerobus"
    }
}
