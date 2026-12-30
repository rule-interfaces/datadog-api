public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricCollectionV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsMetricCollectionV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsMetricCollectionV2DTODataAttributes?

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsMetricCollectionV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .metricCollections
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsMetricCollectionV2DTOData.TypeValue, attributes: Datadog.ExperimentsMetricCollectionV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsMetricCollectionV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsMetricCollectionV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metricCollections = "metric-collections"
    }
}
