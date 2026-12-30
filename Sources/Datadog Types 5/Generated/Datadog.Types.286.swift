public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineAmazonS3GenericEncodingJson: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ObservabilityPipelineAmazonS3GenericEncodingJson.TypeValue

        public init() {
            self.type = .json
        }

        private init(type: Datadog.ObservabilityPipelineAmazonS3GenericEncodingJson.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericEncodingJson.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ObservabilityPipelineAmazonS3GenericEncodingJson {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case json
    }
}
