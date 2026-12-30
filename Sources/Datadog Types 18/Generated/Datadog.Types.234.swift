public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineKafkaDestination: Hashable, Sendable, JSON.Coded {
        public var encoding: Datadog.ObservabilityPipelineKafkaDestination.Encoding
        public var id: String
        public var inputs: [String]
        public var topic: String
        public let type: Datadog.ObservabilityPipelineKafkaDestination.TypeValue
        public var bootstrapServersKey: String?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineKafkaDestination.Compression?
        public var headersKey: String?
        public var keyField: String?
        public var librdkafkaOptions: [Datadog.ObservabilityPipelineKafkaLibrdkafkaOption]?
        public var messageTimeoutMs: Int64?
        public var rateLimitDurationSecs: Int64?
        public var rateLimitNum: Int64?
        public var sasl: Datadog.ObservabilityPipelineKafkaSasl?
        public var socketTimeoutMs: Int64?
        public var tls: Datadog.ObservabilityPipelineTls?

        public init(
            encoding: Datadog.ObservabilityPipelineKafkaDestination.Encoding,
            id: String,
            inputs: [String],
            topic: String,
            bootstrapServersKey: String? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineKafkaDestination.Compression? = nil,
            headersKey: String? = nil,
            keyField: String? = nil,
            librdkafkaOptions: [Datadog.ObservabilityPipelineKafkaLibrdkafkaOption]? = nil,
            messageTimeoutMs: Int64? = nil,
            rateLimitDurationSecs: Int64? = nil,
            rateLimitNum: Int64? = nil,
            sasl: Datadog.ObservabilityPipelineKafkaSasl? = nil,
            socketTimeoutMs: Int64? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.topic = topic
            self.bootstrapServersKey = bootstrapServersKey
            self.buffer = buffer
            self.compression = compression
            self.headersKey = headersKey
            self.keyField = keyField
            self.librdkafkaOptions = librdkafkaOptions
            self.messageTimeoutMs = messageTimeoutMs
            self.rateLimitDurationSecs = rateLimitDurationSecs
            self.rateLimitNum = rateLimitNum
            self.sasl = sasl
            self.socketTimeoutMs = socketTimeoutMs
            self.tls = tls
            self.type = .kafka
        }

        private init(
            encoding: Datadog.ObservabilityPipelineKafkaDestination.Encoding,
            id: String,
            inputs: [String],
            topic: String,
            type: Datadog.ObservabilityPipelineKafkaDestination.TypeValue,
            bootstrapServersKey: String?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineKafkaDestination.Compression?,
            headersKey: String?,
            keyField: String?,
            librdkafkaOptions: [Datadog.ObservabilityPipelineKafkaLibrdkafkaOption]?,
            messageTimeoutMs: Int64?,
            rateLimitDurationSecs: Int64?,
            rateLimitNum: Int64?,
            sasl: Datadog.ObservabilityPipelineKafkaSasl?,
            socketTimeoutMs: Int64?,
            tls: Datadog.ObservabilityPipelineTls?
        ) {
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.topic = topic
            self.type = type
            self.bootstrapServersKey = bootstrapServersKey
            self.buffer = buffer
            self.compression = compression
            self.headersKey = headersKey
            self.keyField = keyField
            self.librdkafkaOptions = librdkafkaOptions
            self.messageTimeoutMs = messageTimeoutMs
            self.rateLimitDurationSecs = rateLimitDurationSecs
            self.rateLimitNum = rateLimitNum
            self.sasl = sasl
            self.socketTimeoutMs = socketTimeoutMs
            self.tls = tls
        }
    }
}

extension Datadog.ObservabilityPipelineKafkaDestination.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "gzip": .gzip
            case "snappy": .snappy
            case "lz4": .lz4
            case "zstd": .zstd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .gzip: "gzip"
        case .snappy: "snappy"
        case .lz4: "lz4"
        case .zstd: "zstd"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineKafkaDestination.Encoding {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "json": .json
            case "raw_message": .rawMessage
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .json: "json"
        case .rawMessage: "raw_message"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineKafkaDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineKafkaDestination {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case gzip
        case snappy
        case lz4
        case zstd
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineKafkaDestination {
    public enum Encoding: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case json
        case rawMessage
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineKafkaDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case kafka
    }
}
