public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAppResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.UpdateAppResponseData?
        public var included: [Datadog.Deployment]?
        public var meta: Datadog.AppMeta?
        public var relationship: Datadog.AppRelationship?

        public init(data: Datadog.UpdateAppResponseData? = nil, included: [Datadog.Deployment]? = nil, meta: Datadog.AppMeta? = nil, relationship: Datadog.AppRelationship? = nil) {
            self.data = data
            self.included = included
            self.meta = meta
            self.relationship = relationship
        }
    }
}
