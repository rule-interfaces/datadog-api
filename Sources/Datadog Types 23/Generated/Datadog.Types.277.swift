public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArchiveAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var query: String
        public var compressionMethod: Datadog.LogsArchiveAttributes.CompressionMethod?
        public var destination: Datadog.LogsArchiveDestination?
        public var includeTags: Bool?
        public var lookupAttributes: [String]?
        public var partitioningAttributes: [String]?
        public var rehydrationMaxScanSizeInGb: Int64?
        public var rehydrationTags: [String]?
        public var state: Datadog.LogsArchiveAttributes.State?

        public init(
            name: String,
            query: String,
            compressionMethod: Datadog.LogsArchiveAttributes.CompressionMethod? = nil,
            destination: Datadog.LogsArchiveDestination? = nil,
            includeTags: Bool? = nil,
            lookupAttributes: [String]? = nil,
            partitioningAttributes: [String]? = nil,
            rehydrationMaxScanSizeInGb: Int64? = nil,
            rehydrationTags: [String]? = nil,
            state: Datadog.LogsArchiveAttributes.State? = nil
        ) {
            self.name = name
            self.query = query
            self.compressionMethod = compressionMethod
            self.destination = destination
            self.includeTags = includeTags
            self.lookupAttributes = lookupAttributes
            self.partitioningAttributes = partitioningAttributes
            self.rehydrationMaxScanSizeInGb = rehydrationMaxScanSizeInGb
            self.rehydrationTags = rehydrationTags
            self.state = state
        }
    }
}

extension Datadog.LogsArchiveAttributes.CompressionMethod {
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

extension Datadog.LogsArchiveAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "UNKNOWN": .unknown
            case "WORKING": .working
            case "FAILING": .failing
            case "WORKING_AUTH_LEGACY": .workingAuthLegacy
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unknown: "UNKNOWN"
        case .working: "WORKING"
        case .failing: "FAILING"
        case .workingAuthLegacy: "WORKING_AUTH_LEGACY"
        case .other(let value): value
        }
    }
}

extension Datadog.LogsArchiveAttributes {
    public enum CompressionMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case gzip
        case zstd
        case other(String)
    }
}

extension Datadog.LogsArchiveAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unknown
        case working
        case failing
        case workingAuthLegacy
        case other(String)
    }
}
