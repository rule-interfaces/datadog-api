public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsPatchMetricCollectionV2RequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ExperimentsPatchMetricCollectionV2RequestData.TypeValue
        public var attributes: Datadog.ExperimentsPatchMetricCollectionV2RequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ExperimentsPatchMetricCollectionV2RequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .metricCollections
        }

        private init(type: Datadog.ExperimentsPatchMetricCollectionV2RequestData.TypeValue, attributes: Datadog.ExperimentsPatchMetricCollectionV2RequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ExperimentsPatchMetricCollectionV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsPatchMetricCollectionV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricCollections = "metric-collections"
    }
}
