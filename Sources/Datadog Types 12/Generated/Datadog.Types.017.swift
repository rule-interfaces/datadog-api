public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsUpdateWorkflowsWebhookHandleRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MicrosoftTeamsWorkflowsWebhookHandleAttributes
        public let type: Datadog.MicrosoftTeamsUpdateWorkflowsWebhookHandleRequestData.TypeValue

        public init(attributes: Datadog.MicrosoftTeamsWorkflowsWebhookHandleAttributes) {
            self.attributes = attributes
            self.type = .workflowsWebhookHandle
        }

        private init(attributes: Datadog.MicrosoftTeamsWorkflowsWebhookHandleAttributes, type: Datadog.MicrosoftTeamsUpdateWorkflowsWebhookHandleRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MicrosoftTeamsUpdateWorkflowsWebhookHandleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftTeamsUpdateWorkflowsWebhookHandleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflowsWebhookHandle = "workflows-webhook-handle"
    }
}
