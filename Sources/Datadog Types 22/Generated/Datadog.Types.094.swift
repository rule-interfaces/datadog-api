public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsSuiteResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsSuiteResponseData?

        public init(data: Datadog.SyntheticsSuiteResponseData? = nil) {
            self.data = data
        }
    }
}
