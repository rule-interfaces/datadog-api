public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceBaseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.DeviceBaseData.TypeValue
        public var attributes: Datadog.DeviceBaseDataAttributes?

        @inline(never)
        public init(id: String, attributes: Datadog.DeviceBaseDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .devices
        }

        private init(id: String, type: Datadog.DeviceBaseData.TypeValue, attributes: Datadog.DeviceBaseDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.DeviceBaseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeviceBaseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case devices
    }
}
