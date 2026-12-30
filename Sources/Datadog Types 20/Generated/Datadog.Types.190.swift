public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSEventBridgeListResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSEventBridgeListResponseAttributes
        public var id: String
        public let type: Datadog.AWSEventBridgeListResponseData.TypeValue

        public init(attributes: Datadog.AWSEventBridgeListResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .eventBridge
        }

        private init(attributes: Datadog.AWSEventBridgeListResponseAttributes, id: String, type: Datadog.AWSEventBridgeListResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AWSEventBridgeListResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSEventBridgeListResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case eventBridge = "event_bridge"
    }
}
