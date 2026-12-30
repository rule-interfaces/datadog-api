public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceDetailsData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.DeviceDetailsData.TypeValue
        public var attributes: Datadog.DeviceDetailsDataAttributes?

        @inline(never)
        public init(id: String, attributes: Datadog.DeviceDetailsDataAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .devices
        }

        private init(id: String, type: Datadog.DeviceDetailsData.TypeValue, attributes: Datadog.DeviceDetailsDataAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.DeviceDetailsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DeviceDetailsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case devices
    }
}
