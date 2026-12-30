public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigDynamicOptionPair: Hashable, Sendable, JSON.Coded {
        public var key: String
        public var value: Datadog.RUMSdkConfigDynamicOption

        public init(key: String, value: Datadog.RUMSdkConfigDynamicOption) {
            self.key = key
            self.value = value
        }
    }
}
