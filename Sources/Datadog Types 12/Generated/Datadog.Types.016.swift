public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsWorkflowsWebhookHandleRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestAttributes
        public let type: Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestData.TypeValue

        public init(attributes: Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestAttributes) {
            self.attributes = attributes
            self.type = .workflowsWebhookHandle
        }

        private init(attributes: Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestAttributes, type: Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftTeamsWorkflowsWebhookHandleRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflowsWebhookHandle = "workflows-webhook-handle"
    }
}
