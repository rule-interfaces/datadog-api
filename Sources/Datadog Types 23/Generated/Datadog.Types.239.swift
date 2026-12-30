public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMSdkConfigUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var rum: Datadog.RUMSdkConfigRUMUpdateAttributes

        public init(rum: Datadog.RUMSdkConfigRUMUpdateAttributes) {
            self.rum = rum
        }
    }
}
