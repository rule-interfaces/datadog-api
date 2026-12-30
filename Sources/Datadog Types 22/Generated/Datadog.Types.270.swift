public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTestVersionChangeMetadataItem: Hashable, Sendable, JSON.Coded {
        public var action: String?
        public var actionMetadata: Datadog.SyntheticsTestVersionActionMetadata?

        public init(action: String? = nil, actionMetadata: Datadog.SyntheticsTestVersionActionMetadata? = nil) {
            self.action = action
            self.actionMetadata = actionMetadata
        }
    }
}
