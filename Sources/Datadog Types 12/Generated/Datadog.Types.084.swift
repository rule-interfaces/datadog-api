import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MicrosoftTeamsWorkflowsWebhookHandleResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData.TypeValue.workflowsWebhookHandle)
        public let type: Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData.TypeValue
        public var attributes: Datadog.MicrosoftTeamsWorkflowsWebhookResponseAttributes?
        public var id: String?

        public init(attributes: Datadog.MicrosoftTeamsWorkflowsWebhookResponseAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .workflowsWebhookHandle
        }

        private init(type: Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData.TypeValue, attributes: Datadog.MicrosoftTeamsWorkflowsWebhookResponseAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MicrosoftTeamsWorkflowsWebhookHandleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case workflowsWebhookHandle = "workflows-webhook-handle"
    }
}
