public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationJira: Hashable, Sendable, JSON.Coded {
        public var inboundCreation: Datadog.IntegrationJiraInboundCreation?
        public var templateId: String?

        public init(inboundCreation: Datadog.IntegrationJiraInboundCreation? = nil, templateId: String? = nil) {
            self.inboundCreation = inboundCreation
            self.templateId = templateId
        }
    }
}
