public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFindingsSearchRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityFindingsSearchRequestDataAttributes?

        public init(attributes: Datadog.SecurityFindingsSearchRequestDataAttributes? = nil) {
            self.attributes = attributes
        }
    }
}
