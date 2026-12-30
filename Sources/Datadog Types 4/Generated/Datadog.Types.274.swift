public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationJiraInboundCreation: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var workTypeId: String?

        public init(enabled: Bool? = nil, workTypeId: String? = nil) {
            self.enabled = enabled
            self.workTypeId = workTypeId
        }
    }
}
