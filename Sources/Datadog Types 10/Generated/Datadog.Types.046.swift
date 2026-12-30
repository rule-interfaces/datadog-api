public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeleteFormResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.DeleteFormData?

        public init(data: Datadog.DeleteFormData? = nil) {
            self.data = data
        }
    }
}
