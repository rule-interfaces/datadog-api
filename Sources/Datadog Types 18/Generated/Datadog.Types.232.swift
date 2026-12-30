public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineGoogleCloudStorageDestination: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var id: String
        public var inputs: [String]
        public var storageClass: Datadog.ObservabilityPipelineGoogleCloudStorageDestination.StorageClass
        public let type: Datadog.ObservabilityPipelineGoogleCloudStorageDestination.TypeValue
        public var acl: Datadog.ObservabilityPipelineGoogleCloudStorageDestination.Acl?
        public var auth: Datadog.ObservabilityPipelineGcpAuth?
        public var buffer: Datadog.ObservabilityPipelineBufferOptions?
        public var compression: Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompression?
        public var keyPrefix: String?
        public var metadata: [Datadog.ObservabilityPipelineMetadataEntry]?

        public init(
            bucket: String,
            id: String,
            inputs: [String],
            storageClass: Datadog.ObservabilityPipelineGoogleCloudStorageDestination.StorageClass,
            acl: Datadog.ObservabilityPipelineGoogleCloudStorageDestination.Acl? = nil,
            auth: Datadog.ObservabilityPipelineGcpAuth? = nil,
            buffer: Datadog.ObservabilityPipelineBufferOptions? = nil,
            compression: Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompression? = nil,
            keyPrefix: String? = nil,
            metadata: [Datadog.ObservabilityPipelineMetadataEntry]? = nil
        ) {
            self.bucket = bucket
            self.id = id
            self.inputs = inputs
            self.storageClass = storageClass
            self.acl = acl
            self.auth = auth
            self.buffer = buffer
            self.compression = compression
            self.keyPrefix = keyPrefix
            self.metadata = metadata
            self.type = .googleCloudStorage
        }

        private init(
            bucket: String,
            id: String,
            inputs: [String],
            storageClass: Datadog.ObservabilityPipelineGoogleCloudStorageDestination.StorageClass,
            type: Datadog.ObservabilityPipelineGoogleCloudStorageDestination.TypeValue,
            acl: Datadog.ObservabilityPipelineGoogleCloudStorageDestination.Acl?,
            auth: Datadog.ObservabilityPipelineGcpAuth?,
            buffer: Datadog.ObservabilityPipelineBufferOptions?,
            compression: Datadog.ObservabilityPipelineGoogleCloudStorageDestinationCompression?,
            keyPrefix: String?,
            metadata: [Datadog.ObservabilityPipelineMetadataEntry]?
        ) {
            self.bucket = bucket
            self.id = id
            self.inputs = inputs
            self.storageClass = storageClass
            self.type = type
            self.acl = acl
            self.auth = auth
            self.buffer = buffer
            self.compression = compression
            self.keyPrefix = keyPrefix
            self.metadata = metadata
        }
    }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestination.Acl {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "private": .`private`
            case "project-private": .projectPrivate
            case "public-read": .publicRead
            case "authenticated-read": .authenticatedRead
            case "bucket-owner-read": .bucketOwnerRead
            case "bucket-owner-full-control": .bucketOwnerFullControl
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`private`: "private"
        case .projectPrivate: "project-private"
        case .publicRead: "public-read"
        case .authenticatedRead: "authenticated-read"
        case .bucketOwnerRead: "bucket-owner-read"
        case .bucketOwnerFullControl: "bucket-owner-full-control"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestination.StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "NEARLINE": .nearline
            case "COLDLINE": .coldline
            case "ARCHIVE": .archive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .nearline: "NEARLINE"
        case .coldline: "COLDLINE"
        case .archive: "ARCHIVE"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestination.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestination {
    public enum Acl: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `private`
        case projectPrivate
        case publicRead
        case authenticatedRead
        case bucketOwnerRead
        case bucketOwnerFullControl
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestination {
    public enum StorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case nearline
        case coldline
        case archive
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineGoogleCloudStorageDestination {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case googleCloudStorage = "google_cloud_storage"
    }
}
