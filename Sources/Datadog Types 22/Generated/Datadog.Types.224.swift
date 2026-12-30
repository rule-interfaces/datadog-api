public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CIAppCreatePipelineEventRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var resource: Datadog.CIAppCreatePipelineEventRequestAttributesResource
        public var env: String?
        public var providerName: String?
        public var service: String?

        public init(resource: Datadog.CIAppCreatePipelineEventRequestAttributesResource, env: String? = nil, providerName: String? = nil, service: String? = nil) {
            self.resource = resource
            self.env = env
            self.providerName = providerName
            self.service = service
        }
    }
}
