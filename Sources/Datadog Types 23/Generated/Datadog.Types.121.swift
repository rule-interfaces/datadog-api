public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FindingCaseResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FindingCaseResponseData?

        @inline(never)
        public init(data: Datadog.FindingCaseResponseData? = nil) {
            self.data = data
        }
    }
}
