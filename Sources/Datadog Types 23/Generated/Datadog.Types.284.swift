public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigAttributes: Hashable, Sendable, JSON.Coded {
        public var rum: Datadog.RUMSdkConfigRUMAttributes

        public init(rum: Datadog.RUMSdkConfigRUMAttributes) {
            self.rum = rum
        }
    }
}
