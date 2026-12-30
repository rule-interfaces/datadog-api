public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineAmazonS3GenericEncoding: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineAmazonS3GenericEncodingJson(Datadog.ObservabilityPipelineAmazonS3GenericEncodingJson)
        indirect case observabilityPipelineAmazonS3GenericEncodingParquet(Datadog.ObservabilityPipelineAmazonS3GenericEncodingParquet)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericEncoding {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("json") {
                    return .observabilityPipelineAmazonS3GenericEncodingJson(try Datadog.ObservabilityPipelineAmazonS3GenericEncodingJson.coder.parse(json: json))
                }
                if json.isObject && json["type"] == .string("parquet") {
                    return .observabilityPipelineAmazonS3GenericEncodingParquet(try Datadog.ObservabilityPipelineAmazonS3GenericEncodingParquet.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineAmazonS3GenericEncodingJson(let value): try Datadog.ObservabilityPipelineAmazonS3GenericEncodingJson.coder.json(value)
                case .observabilityPipelineAmazonS3GenericEncodingParquet(let value): try Datadog.ObservabilityPipelineAmazonS3GenericEncodingParquet.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
