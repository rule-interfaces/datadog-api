public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExperimentsExperimentV2DTODataAttributesVariantsItems: Hashable, Sendable, JSON.Coded {
        public var isActive: Bool
        public var isControl: Bool
        public var key: String
        public var weight: Double
        public var featureFlagVariantId: String?
        public var name: String?

        public init(isActive: Bool, isControl: Bool, key: String, weight: Double, featureFlagVariantId: String? = nil, name: String? = nil) {
            self.isActive = isActive
            self.isControl = isControl
            self.key = key
            self.weight = weight
            self.featureFlagVariantId = featureFlagVariantId
            self.name = name
        }
    }
}
