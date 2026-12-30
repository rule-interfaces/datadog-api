public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamSyncSelectionStateItem: Hashable, Sendable, JSON.Coded {
        public var externalId: Datadog.TeamSyncSelectionStateExternalId
        public var operation: String?
        public var scope: String?

        public init(externalId: Datadog.TeamSyncSelectionStateExternalId, operation: String? = nil, scope: String? = nil) {
            self.externalId = externalId
            self.operation = operation
            self.scope = scope
        }
    }
}
