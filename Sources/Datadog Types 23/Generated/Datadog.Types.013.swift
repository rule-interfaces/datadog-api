public import Datadog_Types_1
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.DowntimeUpdateRequestAttributes
        public var id: String
        public let type: Datadog.DowntimeUpdateRequestData.TypeValue

        public init(attributes: Datadog.DowntimeUpdateRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .downtime
        }

        private init(attributes: Datadog.DowntimeUpdateRequestAttributes, id: String, type: Datadog.DowntimeUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DowntimeUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DowntimeUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case downtime
    }
}
