public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImpactFieldChoice: Hashable, Sendable, JSON.Coded {
        public var displayName: String
        public var value: String
        public var description: String?

        public init(displayName: String, value: String, description: String? = nil) {
            self.displayName = displayName
            self.value = value
            self.description = description
        }
    }
}
