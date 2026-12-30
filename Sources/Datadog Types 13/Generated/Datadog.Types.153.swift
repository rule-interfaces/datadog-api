public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMPermanentRetentionFilterAttributes: Hashable, Sendable, JSON.Coded {
        public var crossProductSampling: Datadog.RUMCrossProductSampling?
        public var description: String?
        public var editability: Datadog.RUMPermanentRetentionFilterEditability?
        public var name: String?

        public init(crossProductSampling: Datadog.RUMCrossProductSampling? = nil, description: String? = nil, editability: Datadog.RUMPermanentRetentionFilterEditability? = nil, name: String? = nil) {
            self.crossProductSampling = crossProductSampling
            self.description = description
            self.editability = editability
            self.name = name
        }
    }
}
