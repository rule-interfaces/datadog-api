public import Coder
public import Datadog_Types_1
public import Datadog_Types_17
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsMetricV2DTOData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.ExperimentsMetricV2DTOData.TypeValue
        public var attributes: Datadog.ExperimentsMetricV2DTODataAttributes?

        @inline(never)
        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, attributes: Datadog.ExperimentsMetricV2DTODataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .metrics
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.ExperimentsMetricV2DTOData.TypeValue, attributes: Datadog.ExperimentsMetricV2DTODataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.ExperimentsMetricV2DTOData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ExperimentsMetricV2DTOData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case metrics
    }
}
