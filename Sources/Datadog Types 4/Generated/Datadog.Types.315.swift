public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveEncryptionS3: Hashable, Sendable, JSON.Coded {
        public var type: Datadog.LogsArchiveEncryptionS3.TypeValue
        public var key: String?

        public init(type: Datadog.LogsArchiveEncryptionS3.TypeValue, key: String? = nil) {
            self.type = type
            self.key = key
        }
    }
}

extension Datadog.LogsArchiveEncryptionS3.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "NO_OVERRIDE": .noOverride
            case "SSE_S3": .sseS3
            case "SSE_KMS": .sseKms
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .noOverride: "NO_OVERRIDE"
        case .sseS3: "SSE_S3"
        case .sseKms: "SSE_KMS"
        case .other(let value): value
        }
    }
}

extension Datadog.LogsArchiveEncryptionS3 {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case noOverride
        case sseS3
        case sseKms
        case other(String)
    }
}
