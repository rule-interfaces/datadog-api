public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsCreateMetricCollectionV2RequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributes
        public let type: Datadog.ExperimentsCreateMetricCollectionV2RequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .metricCollections
        }

        private init(attributes: Datadog.ExperimentsCreateMetricCollectionV2RequestDataAttributes, type: Datadog.ExperimentsCreateMetricCollectionV2RequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.ExperimentsCreateMetricCollectionV2RequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsCreateMetricCollectionV2RequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricCollections = "metric-collections"
    }
}
