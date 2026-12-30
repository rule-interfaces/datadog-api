public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricAssetResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MetricAssetResponseData.TypeValue
        public var relationships: Datadog.MetricAssetResponseRelationships?

        public init(id: String, relationships: Datadog.MetricAssetResponseRelationships? = nil) {
            self.id = id
            self.relationships = relationships
            self.type = .metrics
        }

        private init(id: String, type: Datadog.MetricAssetResponseData.TypeValue, relationships: Datadog.MetricAssetResponseRelationships?) {
            self.id = id
            self.type = type
            self.relationships = relationships
        }
    }
}

extension Datadog.MetricAssetResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MetricAssetResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metrics
    }
}
