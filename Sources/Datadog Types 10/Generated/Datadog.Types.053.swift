public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreatePageResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.CreatePageResponseData?

        public init(data: Datadog.CreatePageResponseData? = nil) {
            self.data = data
        }
    }
}
