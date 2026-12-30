import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SingleAggregatedConnectionResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SingleAggregatedConnectionResponseData.TypeValue.aggregatedConnection)
        public let type: Datadog.SingleAggregatedConnectionResponseData.TypeValue
        public var attributes: Datadog.SingleAggregatedConnectionResponseDataAttributes?
        public var id: String?

        public init(attributes: Datadog.SingleAggregatedConnectionResponseDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .aggregatedConnection
        }

        private init(type: Datadog.SingleAggregatedConnectionResponseData.TypeValue, attributes: Datadog.SingleAggregatedConnectionResponseDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SingleAggregatedConnectionResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SingleAggregatedConnectionResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregatedConnection = "aggregated_connection"
    }
}
