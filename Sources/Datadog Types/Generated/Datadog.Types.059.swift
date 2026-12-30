public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.RUMOperationResponseData

        public init(data: Datadog.RUMOperationResponseData) {
            self.data = data
        }
    }
}
