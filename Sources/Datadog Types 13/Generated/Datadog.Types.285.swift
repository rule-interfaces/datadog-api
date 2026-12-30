public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineAmazonS3DestinationCompression: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineAmazonS3DestinationCompressionZstd(Datadog.ObservabilityPipelineAmazonS3DestinationCompressionZstd)
        indirect case observabilityPipelineAmazonS3DestinationCompressionGzip(Datadog.ObservabilityPipelineAmazonS3DestinationCompressionGzip)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineAmazonS3DestinationCompression {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["algorithm"] == .string("zstd") {
                    return .observabilityPipelineAmazonS3DestinationCompressionZstd(try Datadog.ObservabilityPipelineAmazonS3DestinationCompressionZstd.coder.parse(json: json))
                }
                if json.isObject && json["algorithm"] == .string("gzip") {
                    return .observabilityPipelineAmazonS3DestinationCompressionGzip(try Datadog.ObservabilityPipelineAmazonS3DestinationCompressionGzip.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineAmazonS3DestinationCompressionZstd(let value): try Datadog.ObservabilityPipelineAmazonS3DestinationCompressionZstd.coder.json(value)
                case .observabilityPipelineAmazonS3DestinationCompressionGzip(let value): try Datadog.ObservabilityPipelineAmazonS3DestinationCompressionGzip.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
