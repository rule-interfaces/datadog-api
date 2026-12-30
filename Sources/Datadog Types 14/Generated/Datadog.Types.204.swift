public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestDataAttributesVulnerabilitiesItems: Hashable, Sendable, JSON.Coded {
        public var affects: [Datadog.ScaRequestDataAttributesVulnerabilitiesItemsAffectsItems]?
        public var bomRef: String?
        public var id: String?

        public init(affects: [Datadog.ScaRequestDataAttributesVulnerabilitiesItemsAffectsItems]? = nil, bomRef: String? = nil, id: String? = nil) {
            self.affects = affects
            self.bomRef = bomRef
            self.id = id
        }
    }
}
