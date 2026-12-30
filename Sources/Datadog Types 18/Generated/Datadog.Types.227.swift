public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClickhouseDestination: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var inputs: [String]
        public var table: String
        public let type: Datadog.ObservabilityPipelineClickhouseDestination.TypeValue
        public var auth: Datadog.ObservabilityPipelineClickhouseDestinationAuth?
        public var batch: Datadog.ObservabilityPipelineClickhouseDestinationBatch?
        public var batchEncoding: Datadog.ObservabilityPipelineClickhouseDestinationBatchEncoding?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineClickhouseDestinationCompression?
        public var database: String?
        public var dateTimeBestEffort: Bool?
        public var endpointUrlKey: String?
        public var format: Datadog.ObservabilityPipelineClickhouseDestination.Format?
        public var skipUnknownFields: Bool?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(
            id: String,
            inputs: [String],
            table: String,
            auth: Datadog.ObservabilityPipelineClickhouseDestinationAuth? = nil,
            batch: Datadog.ObservabilityPipelineClickhouseDestinationBatch? = nil,
            batchEncoding: Datadog.ObservabilityPipelineClickhouseDestinationBatchEncoding? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineClickhouseDestinationCompression? = nil,
            database: String? = nil,
            dateTimeBestEffort: Bool? = nil,
            endpointUrlKey: String? = nil,
            format: Datadog.ObservabilityPipelineClickhouseDestination.Format? = nil,
            skipUnknownFields: Bool? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil
        ) {
            self.id = id
            self.inputs = inputs
            self.table = table
            self.auth = auth
            self.batch = batch
            self.batchEncoding = batchEncoding
            self.buffer = buffer
            self.compression = compression
            self.database = database
            self.dateTimeBestEffort = dateTimeBestEffort
            self.endpointUrlKey = endpointUrlKey
            self.format = format
            self.skipUnknownFields = skipUnknownFields
            self.tls = tls
            self.type = .clickhouse
        }

        private init(
            id: String,
            inputs: [String],
            table: String,
            type: Datadog.ObservabilityPipelineClickhouseDestination.TypeValue,
            auth: Datadog.ObservabilityPipelineClickhouseDestinationAuth?,
            batch: Datadog.ObservabilityPipelineClickhouseDestinationBatch?,
            batchEncoding: Datadog.ObservabilityPipelineClickhouseDestinationBatchEncoding?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineClickhouseDestinationCompression?,
            database: String?,
            dateTimeBestEffort: Bool?,
            endpointUrlKey: String?,
            format: Datadog.ObservabilityPipelineClickhouseDestination.Format?,
            skipUnknownFields: Bool?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.id = id
            self.inputs = inputs
            self.table = table
            self.type = type
            self.auth = auth
            self.batch = batch
            self.batchEncoding = batchEncoding
            self.buffer = buffer
            self.compression = compression
            self.database = database
            self.dateTimeBestEffort = dateTimeBestEffort
            self.endpointUrlKey = endpointUrlKey
            self.format = format
            self.skipUnknownFields = skipUnknownFields
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestination.Format {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json_each_row": .jsonEachRow
            case "json_as_object": .jsonAsObject
            case "json_as_string": .jsonAsString
            case "arrow_stream": .arrowStream
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .jsonEachRow: "json_each_row"
        case .jsonAsObject: "json_as_object"
        case .jsonAsString: "json_as_string"
        case .arrowStream: "arrow_stream"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineClickhouseDestination {
    public enum Format: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case jsonEachRow
        case jsonAsObject
        case jsonAsString
        case arrowStream
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineClickhouseDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case clickhouse
    }
}
