import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateOutcomesAsyncRequestData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UpdateOutcomesAsyncRequestData.TypeValue.batchedOutcome)
        public let type: Datadog.UpdateOutcomesAsyncRequestData.TypeValue
        public var attributes: Datadog.UpdateOutcomesAsyncAttributes?

        public init(attributes: Datadog.UpdateOutcomesAsyncAttributes? = nil) {
            self.attributes = attributes
            self.type = .batchedOutcome
        }

        private init(type: Datadog.UpdateOutcomesAsyncRequestData.TypeValue, attributes: Datadog.UpdateOutcomesAsyncAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.UpdateOutcomesAsyncRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateOutcomesAsyncRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case batchedOutcome = "batched-outcome"
    }
}
