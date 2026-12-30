public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var destination: Datadog.LogsArchiveCreateRequestDestination
        public var name: String
        public var query: String
        public var compressionMethod: Datadog.LogsArchiveCreateRequestAttributes.CompressionMethod?
        public var includeTags: Bool?
        public var lookupAttributes: [String]?
        public var partitioningAttributes: [String]?
        public var rehydrationMaxScanSizeInGb: Int64?
        public var rehydrationTags: [String]?

        public init(
            destination: Datadog.LogsArchiveCreateRequestDestination,
            name: String,
            query: String,
            compressionMethod: Datadog.LogsArchiveCreateRequestAttributes.CompressionMethod? = nil,
            includeTags: Bool? = nil,
            lookupAttributes: [String]? = nil,
            partitioningAttributes: [String]? = nil,
            rehydrationMaxScanSizeInGb: Int64? = nil,
            rehydrationTags: [String]? = nil
        ) {
            self.destination = destination
            self.name = name
            self.query = query
            self.compressionMethod = compressionMethod
            self.includeTags = includeTags
            self.lookupAttributes = lookupAttributes
            self.partitioningAttributes = partitioningAttributes
            self.rehydrationMaxScanSizeInGb = rehydrationMaxScanSizeInGb
            self.rehydrationTags = rehydrationTags
        }
    }
}

extension Datadog.LogsArchiveCreateRequestAttributes.CompressionMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "GZIP": .gzip
            case "ZSTD": .zstd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .gzip: "GZIP"
        case .zstd: "ZSTD"
        case .other(let value): value
        }
    }
}

extension Datadog.LogsArchiveCreateRequestAttributes {
    public enum CompressionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case zstd
        case other(String)
    }
}
