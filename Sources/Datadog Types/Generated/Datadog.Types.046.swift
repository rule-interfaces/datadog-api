public import Datadog_Types_1
public import Datadog_Types_22
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PowerpackResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.PowerpackData?
        public var included: [Datadog.User]?

        public init(data: Datadog.PowerpackData? = nil, included: [Datadog.User]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
