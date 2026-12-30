public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSCcmConfigResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AWSCcmConfigResponseData

        public init(data: Datadog.AWSCcmConfigResponseData) {
            self.data = data
        }
    }
}
