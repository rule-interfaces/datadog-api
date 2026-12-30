public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonS3GenericDestination: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var compression: Datadog.ObservabilityPipelineAmazonS3GenericCompression
        public var encoding: Datadog.ObservabilityPipelineAmazonS3GenericEncoding
        public var id: String
        public var inputs: [String]
        public var region: String
        public var storageClass: Datadog.ObservabilityPipelineAmazonS3GenericDestination.StorageClass
        public let type: Datadog.ObservabilityPipelineAmazonS3GenericDestination.TypeValue
        public var auth: Datadog.ObservabilityPipelineAwsAuth?
        public var batchSettings: Datadog.ObservabilityPipelineAmazonS3GenericBatchSettings?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var keyPrefix: String?
        public var serverSideEncryption: Datadog.ObservabilityPipelineAmazonS3GenericDestination.ServerSideEncryption?
        public var ssekmsKeyId: String?

        public init(
            bucket: String,
            compression: Datadog.ObservabilityPipelineAmazonS3GenericCompression,
            encoding: Datadog.ObservabilityPipelineAmazonS3GenericEncoding,
            id: String,
            inputs: [String],
            region: String,
            storageClass: Datadog.ObservabilityPipelineAmazonS3GenericDestination.StorageClass,
            auth: Datadog.ObservabilityPipelineAwsAuth? = nil,
            batchSettings: Datadog.ObservabilityPipelineAmazonS3GenericBatchSettings? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            keyPrefix: String? = nil,
            serverSideEncryption: Datadog.ObservabilityPipelineAmazonS3GenericDestination.ServerSideEncryption? = nil,
            ssekmsKeyId: String? = nil
        ) {
            self.bucket = bucket
            self.compression = compression
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.region = region
            self.storageClass = storageClass
            self.auth = auth
            self.batchSettings = batchSettings
            self.buffer = buffer
            self.keyPrefix = keyPrefix
            self.serverSideEncryption = serverSideEncryption
            self.ssekmsKeyId = ssekmsKeyId
            self.type = .amazonS3Generic
        }

        private init(
            bucket: String,
            compression: Datadog.ObservabilityPipelineAmazonS3GenericCompression,
            encoding: Datadog.ObservabilityPipelineAmazonS3GenericEncoding,
            id: String,
            inputs: [String],
            region: String,
            storageClass: Datadog.ObservabilityPipelineAmazonS3GenericDestination.StorageClass,
            type: Datadog.ObservabilityPipelineAmazonS3GenericDestination.TypeValue,
            auth: Datadog.ObservabilityPipelineAwsAuth?,
            batchSettings: Datadog.ObservabilityPipelineAmazonS3GenericBatchSettings?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            keyPrefix: String?,
            serverSideEncryption: Datadog.ObservabilityPipelineAmazonS3GenericDestination.ServerSideEncryption?,
            ssekmsKeyId: String?
        ) {
            self.bucket = bucket
            self.compression = compression
            self.encoding = encoding
            self.id = id
            self.inputs = inputs
            self.region = region
            self.storageClass = storageClass
            self.type = type
            self.auth = auth
            self.batchSettings = batchSettings
            self.buffer = buffer
            self.keyPrefix = keyPrefix
            self.serverSideEncryption = serverSideEncryption
            self.ssekmsKeyId = ssekmsKeyId
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericDestination.ServerSideEncryption {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws:kms": .awsKms
            case "AES256": .aes256
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsKms: "aws:kms"
        case .aes256: "AES256"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericDestination.StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "REDUCED_REDUNDANCY": .reducedRedundancy
            case "INTELLIGENT_TIERING": .intelligentTiering
            case "STANDARD_IA": .standardIa
            case "EXPRESS_ONEZONE": .expressOnezone
            case "ONEZONE_IA": .onezoneIa
            case "GLACIER": .glacier
            case "GLACIER_IR": .glacierIr
            case "DEEP_ARCHIVE": .deepArchive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .reducedRedundancy: "REDUCED_REDUNDANCY"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .standardIa: "STANDARD_IA"
        case .expressOnezone: "EXPRESS_ONEZONE"
        case .onezoneIa: "ONEZONE_IA"
        case .glacier: "GLACIER"
        case .glacierIr: "GLACIER_IR"
        case .deepArchive: "DEEP_ARCHIVE"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericDestination {
    public enum ServerSideEncryption: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsKms
        case aes256
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericDestination {
    public enum StorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case reducedRedundancy
        case intelligentTiering
        case standardIa
        case expressOnezone
        case onezoneIa
        case glacier
        case glacierIr
        case deepArchive
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonS3Generic = "amazon_s3_generic"
    }
}
