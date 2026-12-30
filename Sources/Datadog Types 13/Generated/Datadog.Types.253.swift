public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonS3Source: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var region: String
        public let type: Datadog.ObservabilityPipelineAmazonS3Source.TypeValue
        public var auth: Datadog.ObservabilityPipelineAwsAuth?
        public var compression: Datadog.ObservabilityPipelineAmazonS3Source.Compression?
        public var tls: Datadog.ObservabilityPipelineTls?
        public var urlKey: String?

        public init(
            id: String,
            region: String,
            auth: Datadog.ObservabilityPipelineAwsAuth? = nil,
            compression: Datadog.ObservabilityPipelineAmazonS3Source.Compression? = nil,
            tls: Datadog.ObservabilityPipelineTls? = nil,
            urlKey: String? = nil
        ) {
            self.id = id
            self.region = region
            self.auth = auth
            self.compression = compression
            self.tls = tls
            self.urlKey = urlKey
            self.type = .amazonS3
        }

        private init(
            id: String,
            region: String,
            type: Datadog.ObservabilityPipelineAmazonS3Source.TypeValue,
            auth: Datadog.ObservabilityPipelineAwsAuth?,
            compression: Datadog.ObservabilityPipelineAmazonS3Source.Compression?,
            tls: Datadog.ObservabilityPipelineTls?,
            urlKey: String?
        ) {
            self.id = id
            self.region = region
            self.type = type
            self.auth = auth
            self.compression = compression
            self.tls = tls
            self.urlKey = urlKey
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3Source.Compression {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "auto": .auto
            case "none": .none
            case "gzip": .gzip
            case "zstd": .zstd
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .auto: "auto"
        case .none: "none"
        case .gzip: "gzip"
        case .zstd: "zstd"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3Source.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonS3Source {
    public enum Compression: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case auto
        case none
        case gzip
        case zstd
        case other(String)
    }
}

extension Datadog.ObservabilityPipelineAmazonS3Source {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case amazonS3 = "amazon_s3"
    }
}
