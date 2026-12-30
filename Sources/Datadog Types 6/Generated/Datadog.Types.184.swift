public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SLOHistoryResponseErrorWithType: Hashable, Sendable, JSON.Coded {
        public var errorMessage: String
        public var errorType: String

        public init(errorMessage: String, errorType: String) {
            self.errorMessage = errorMessage
            self.errorType = errorType
        }
    }
}
