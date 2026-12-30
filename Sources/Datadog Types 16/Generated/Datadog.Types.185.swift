public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateBackfilledMaintenanceRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var title: String
        public var updates: [Datadog.CreateBackfilledMaintenanceRequestDataAttributesUpdatesItems]

        public init(title: String, updates: [Datadog.CreateBackfilledMaintenanceRequestDataAttributesUpdatesItems]) {
            self.title = title
            self.updates = updates
        }
    }
}
