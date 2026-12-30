import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleAggregatedDnsResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SingleAggregatedDnsResponseData.TypeValue.aggregatedDns)
        public let type: Datadog.SingleAggregatedDnsResponseData.TypeValue
        public var attributes: Datadog.SingleAggregatedDnsResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.SingleAggregatedDnsResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .aggregatedDns
        }

        private init(type: Datadog.SingleAggregatedDnsResponseData.TypeValue, attributes: Datadog.SingleAggregatedDnsResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SingleAggregatedDnsResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SingleAggregatedDnsResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregatedDns = "aggregated_dns"
    }
}
