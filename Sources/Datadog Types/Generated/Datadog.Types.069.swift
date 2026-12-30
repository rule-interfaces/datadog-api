public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsFastTestResult: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.SyntheticsFastTestResultData?

        @inline(never)
        public init(data: Datadog.SyntheticsFastTestResultData? = nil) {
            self.data = data
        }
    }
}
