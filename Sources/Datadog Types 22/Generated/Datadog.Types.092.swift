import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SpansAggregateData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SpansAggregateData.TypeValue.aggregateRequest)
        public let type: Datadog.SpansAggregateData.TypeValue
        public var attributes: Datadog.SpansAggregateRequestAttributes?

        public init(attributes: Datadog.SpansAggregateRequestAttributes? = nil) {
            self.attributes = attributes
            self.type = .aggregateRequest
        }

        private init(type: Datadog.SpansAggregateData.TypeValue, attributes: Datadog.SpansAggregateRequestAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.SpansAggregateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SpansAggregateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregateRequest = "aggregate_request"
    }
}
