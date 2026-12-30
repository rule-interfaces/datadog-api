public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKeyResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.FullApplicationKey?
        public var included: [Datadog.ApplicationKeyResponseIncludedItem]?

        public init(data: Datadog.FullApplicationKey? = nil, included: [Datadog.ApplicationKeyResponseIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}
