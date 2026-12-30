public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OwnershipInferenceListAttributes: Hashable, Sendable, JSON.Coded {
        public var items: [Datadog.OwnershipInferenceItem]

        public init(items: [Datadog.OwnershipInferenceItem]) {
            self.items = items
        }
    }
}
