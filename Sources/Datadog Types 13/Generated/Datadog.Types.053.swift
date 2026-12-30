public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchAttachmentRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var attachment: Datadog.PatchAttachmentRequestDataAttributesAttachment?

        public init(attachment: Datadog.PatchAttachmentRequestDataAttributesAttachment? = nil) {
            self.attachment = attachment
        }
    }
}
