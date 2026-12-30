public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueCaseInsight: Hashable, Sendable, JSON.Coded {
        public var ref: String?
        public var resourceId: String?
        public var type: String?

        public init(ref: String? = nil, resourceId: String? = nil, type: String? = nil) {
            self.ref = ref
            self.resourceId = resourceId
            self.type = type
        }
    }
}
