public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeDeleteRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSEventBridgeDeleteRequestAttributes
        public let type: Datadog.AWSEventBridgeDeleteRequestData.TypeValue

        public init(attributes: Datadog.AWSEventBridgeDeleteRequestAttributes) {
            self.attributes = attributes
            self.type = .eventBridge
        }

        private init(attributes: Datadog.AWSEventBridgeDeleteRequestAttributes, type: Datadog.AWSEventBridgeDeleteRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSEventBridgeDeleteRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSEventBridgeDeleteRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventBridge = "event_bridge"
    }
}
