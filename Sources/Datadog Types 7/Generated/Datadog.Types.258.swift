public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesVulnerabilitiesItemsAffectsItems: Hashable, Sendable, JSON.Coded {
        public var ref: String?

        public init(ref: String? = nil) {
            self.ref = ref
        }
    }
}
