public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineAmazonS3GenericCompression: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineAmazonS3GenericCompressionZstd(Datadog.ObservabilityPipelineAmazonS3GenericCompressionZstd)
        indirect case observabilityPipelineAmazonS3GenericCompressionGzip(Datadog.ObservabilityPipelineAmazonS3GenericCompressionGzip)
        indirect case observabilityPipelineAmazonS3GenericCompressionSnappy(Datadog.ObservabilityPipelineAmazonS3GenericCompressionSnappy)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericCompression {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["algorithm"] == .string("zstd") {
                    return .observabilityPipelineAmazonS3GenericCompressionZstd(try Datadog.ObservabilityPipelineAmazonS3GenericCompressionZstd.coder.parse(json: json))
                }
                if json.isObject && json["algorithm"] == .string("gzip") {
                    return .observabilityPipelineAmazonS3GenericCompressionGzip(try Datadog.ObservabilityPipelineAmazonS3GenericCompressionGzip.coder.parse(json: json))
                }
                if json.isObject && json["algorithm"] == .string("snappy") {
                    return .observabilityPipelineAmazonS3GenericCompressionSnappy(try Datadog.ObservabilityPipelineAmazonS3GenericCompressionSnappy.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineAmazonS3GenericCompressionZstd(let value): try Datadog.ObservabilityPipelineAmazonS3GenericCompressionZstd.coder.json(value)
                case .observabilityPipelineAmazonS3GenericCompressionGzip(let value): try Datadog.ObservabilityPipelineAmazonS3GenericCompressionGzip.coder.json(value)
                case .observabilityPipelineAmazonS3GenericCompressionSnappy(let value): try Datadog.ObservabilityPipelineAmazonS3GenericCompressionSnappy.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
