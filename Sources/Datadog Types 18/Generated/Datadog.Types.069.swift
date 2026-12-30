import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OutcomesBatchRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.OutcomesBatchRequestData.TypeValue.batchedOutcome)
        public let type: Datadog.OutcomesBatchRequestData.TypeValue
        public var attributes: Datadog.OutcomesBatchAttributes?

        public init(attributes: Datadog.OutcomesBatchAttributes? = nil) {
            self.attributes = attributes
            self.type = .batchedOutcome
        }

        private init(type: Datadog.OutcomesBatchRequestData.TypeValue, attributes: Datadog.OutcomesBatchAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.OutcomesBatchRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OutcomesBatchRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchedOutcome = "batched-outcome"
    }
}
