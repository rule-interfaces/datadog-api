public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeDeleteResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSEventBridgeDeleteResponseAttributes
        public let type: Datadog.AWSEventBridgeDeleteResponseData.TypeValue
        public var id: String?

        public init(attributes: Datadog.AWSEventBridgeDeleteResponseAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .eventBridge
        }

        private init(attributes: Datadog.AWSEventBridgeDeleteResponseAttributes, type: Datadog.AWSEventBridgeDeleteResponseData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AWSEventBridgeDeleteResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSEventBridgeDeleteResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventBridge = "event_bridge"
    }
}
