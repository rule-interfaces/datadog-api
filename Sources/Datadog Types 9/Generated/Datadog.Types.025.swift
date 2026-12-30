public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSEventBridgeCreateRequestAttributes
        public let type: Datadog.AWSEventBridgeCreateRequestData.TypeValue

        public init(attributes: Datadog.AWSEventBridgeCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .eventBridge
        }

        private init(attributes: Datadog.AWSEventBridgeCreateRequestAttributes, type: Datadog.AWSEventBridgeCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSEventBridgeCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSEventBridgeCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventBridge = "event_bridge"
    }
}
