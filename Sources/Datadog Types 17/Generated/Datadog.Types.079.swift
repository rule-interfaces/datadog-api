public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestsSearchRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FlakyTestsSearchRequestAttributes?
        public var type: String?

        public init(attributes: Datadog.FlakyTestsSearchRequestAttributes? = nil, type: String? = nil) {
            self.attributes = attributes
            self.type = type
        }
    }
}
