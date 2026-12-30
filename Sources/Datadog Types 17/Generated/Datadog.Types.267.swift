public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveDestinationS3: Hashable, Sendable, JSON.Coded {
        public var bucket: String
        public var integration: Datadog.LogsArchiveIntegrationS3
        public let type: Datadog.LogsArchiveDestinationS3.TypeValue
        public var encryption: Datadog.LogsArchiveEncryptionS3?
        public var path: String?
        public var storageClass: Datadog.LogsArchiveDestinationS3.StorageClass?

        public init(
            bucket: String,
            integration: Datadog.LogsArchiveIntegrationS3,
            encryption: Datadog.LogsArchiveEncryptionS3? = nil,
            path: String? = nil,
            storageClass: Datadog.LogsArchiveDestinationS3.StorageClass? = nil
        ) {
            self.bucket = bucket
            self.integration = integration
            self.encryption = encryption
            self.path = path
            self.storageClass = storageClass
            self.type = .s3
        }

        private init(
            bucket: String,
            integration: Datadog.LogsArchiveIntegrationS3,
            type: Datadog.LogsArchiveDestinationS3.TypeValue,
            encryption: Datadog.LogsArchiveEncryptionS3?,
            path: String?,
            storageClass: Datadog.LogsArchiveDestinationS3.StorageClass?
        ) {
            self.bucket = bucket
            self.integration = integration
            self.type = type
            self.encryption = encryption
            self.path = path
            self.storageClass = storageClass
        }
    }
}

extension Datadog.LogsArchiveDestinationS3.StorageClass {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "STANDARD": .standard
            case "STANDARD_IA": .standardIa
            case "ONEZONE_IA": .onezoneIa
            case "INTELLIGENT_TIERING": .intelligentTiering
            case "GLACIER_IR": .glacierIr
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .standard: "STANDARD"
        case .standardIa: "STANDARD_IA"
        case .onezoneIa: "ONEZONE_IA"
        case .intelligentTiering: "INTELLIGENT_TIERING"
        case .glacierIr: "GLACIER_IR"
        case .other(let value): value
        }
    }
}

extension Datadog.LogsArchiveDestinationS3.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArchiveDestinationS3 {
    public enum StorageClass: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case standard
        case standardIa
        case onezoneIa
        case intelligentTiering
        case glacierIr
        case other(String)
    }
}

extension Datadog.LogsArchiveDestinationS3 {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case s3
    }
}
