public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HTTPTokenResponse: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var value: Datadog.HTTPTokenResponseValue

        public init(name: String, value: Datadog.HTTPTokenResponseValue) {
            self.name = name
            self.value = value
        }
    }
}
