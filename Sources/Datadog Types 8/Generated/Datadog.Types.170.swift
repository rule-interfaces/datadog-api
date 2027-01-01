public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TenancyConfigDataAttributesGraceResource: Hashable, Sendable, JSON.Coded {
        public var resourceId: String?
        public var userCanEdit: Bool?

        public init(resourceId: String? = nil, userCanEdit: Bool? = nil) {
            self.resourceId = resourceId
            self.userCanEdit = userCanEdit
        }
    }
}
