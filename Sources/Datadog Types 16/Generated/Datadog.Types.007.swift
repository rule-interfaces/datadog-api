public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseAggregateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseAggregateRequestAttributes
        public let type: Datadog.CaseAggregateRequestData.TypeValue

        public init(attributes: Datadog.CaseAggregateRequestAttributes) {
            self.attributes = attributes
            self.type = .aggregate
        }

        private init(attributes: Datadog.CaseAggregateRequestAttributes, type: Datadog.CaseAggregateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseAggregateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseAggregateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case aggregate
    }
}
