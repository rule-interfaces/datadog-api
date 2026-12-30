public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GeneralInvestigationAttributesWithoutTimeBounds: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var tags: [String]?

        public init(description: String, tags: [String]? = nil) {
            self.description = description
            self.tags = tags
        }
    }
}
