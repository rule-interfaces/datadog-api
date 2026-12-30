public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetAppKeyRegistrationResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.AppKeyRegistrationData?

        public init(data: Datadog.AppKeyRegistrationData? = nil) {
            self.data = data
        }
    }
}
