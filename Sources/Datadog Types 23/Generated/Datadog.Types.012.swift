public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DowntimeCreateRequestAttributes
        public let type: Datadog.DowntimeCreateRequestData.TypeValue

        public init(attributes: Datadog.DowntimeCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .downtime
        }

        private init(attributes: Datadog.DowntimeCreateRequestAttributes, type: Datadog.DowntimeCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.DowntimeCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DowntimeCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case downtime
    }
}
