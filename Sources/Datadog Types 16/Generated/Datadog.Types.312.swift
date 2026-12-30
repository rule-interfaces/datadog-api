public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AzureStorageDestination: Hashable, Sendable, JSON.Coded {
        public var containerName: String
        public var id: String
        public var inputs: [String]
        public let type: Datadog.AzureStorageDestination.TypeValue
        public var blobPrefix: String?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineAzureStorageDestinationCompression?
        public var connectionStringKey: String?

        public init(
            containerName: String,
            id: String,
            inputs: [String],
            blobPrefix: String? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineAzureStorageDestinationCompression? = nil,
            connectionStringKey: String? = nil
        ) {
            self.containerName = containerName
            self.id = id
            self.inputs = inputs
            self.blobPrefix = blobPrefix
            self.buffer = buffer
            self.compression = compression
            self.connectionStringKey = connectionStringKey
            self.type = .azureStorage
        }

        private init(
            containerName: String,
            id: String,
            inputs: [String],
            type: Datadog.AzureStorageDestination.TypeValue,
            blobPrefix: String?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineAzureStorageDestinationCompression?,
            connectionStringKey: String?
        ) {
            self.containerName = containerName
            self.id = id
            self.inputs = inputs
            self.type = type
            self.blobPrefix = blobPrefix
            self.buffer = buffer
            self.compression = compression
            self.connectionStringKey = connectionStringKey
        }
    }
}

extension Datadog.AzureStorageDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AzureStorageDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case azureStorage = "azure_storage"
    }
}
