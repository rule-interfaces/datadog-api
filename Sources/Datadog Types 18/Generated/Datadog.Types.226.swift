public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAzureDataExplorerDestination: Hashable, Sendable, JSON.Coded {
        public var auth: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuth
        public var database: String
        public var id: String
        public var inputs: [String]
        public var table: String
        public let type: Datadog.ObservabilityPipelineAzureDataExplorerDestination.TypeValue
        public var batch: Datadog.ObservabilityPipelineAzureDataExplorerDestinationBatch?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineAzureStorageDestinationCompressionGzip?
        public var ingestionEndpointKey: String?
        public var ingestionMode: Datadog.ObservabilityPipelineAzureDataExplorerDestination.IngestionMode?
        public var mappingReference: String?
        public var tokenScope: String?

        public init(
            auth: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuth,
            database: String,
            id: String,
            inputs: [String],
            table: String,
            batch: Datadog.ObservabilityPipelineAzureDataExplorerDestinationBatch? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineAzureStorageDestinationCompressionGzip? = nil,
            ingestionEndpointKey: String? = nil,
            ingestionMode: Datadog.ObservabilityPipelineAzureDataExplorerDestination.IngestionMode? = nil,
            mappingReference: String? = nil,
            tokenScope: String? = nil
        ) {
            self.auth = auth
            self.database = database
            self.id = id
            self.inputs = inputs
            self.table = table
            self.batch = batch
            self.buffer = buffer
            self.compression = compression
            self.ingestionEndpointKey = ingestionEndpointKey
            self.ingestionMode = ingestionMode
            self.mappingReference = mappingReference
            self.tokenScope = tokenScope
            self.type = .azureDataExplorer
        }

        private init(
            auth: Datadog.ObservabilityPipelineAzureDataExplorerDestinationAuth,
            database: String,
            id: String,
            inputs: [String],
            table: String,
            type: Datadog.ObservabilityPipelineAzureDataExplorerDestination.TypeValue,
            batch: Datadog.ObservabilityPipelineAzureDataExplorerDestinationBatch?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineAzureStorageDestinationCompressionGzip?,
            ingestionEndpointKey: String?,
            ingestionMode: Datadog.ObservabilityPipelineAzureDataExplorerDestination.IngestionMode?,
            mappingReference: String?,
            tokenScope: String?
        ) {
            self.auth = auth
            self.database = database
            self.id = id
            self.inputs = inputs
            self.table = table
            self.type = type
            self.batch = batch
            self.buffer = buffer
            self.compression = compression
            self.ingestionEndpointKey = ingestionEndpointKey
            self.ingestionMode = ingestionMode
            self.mappingReference = mappingReference
            self.tokenScope = tokenScope
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestination.IngestionMode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "streaming": .streaming
            case "queue": .queue
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .streaming: "streaming"
        case .queue: "queue"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestination {
    public enum IngestionMode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case streaming
        case queue
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineAzureDataExplorerDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureDataExplorer = "azure_data_explorer"
    }
}
