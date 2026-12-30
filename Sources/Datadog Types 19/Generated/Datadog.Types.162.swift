public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SloStatusData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SloStatusDataAttributes
        public var id: String
        public let type: Datadog.SloStatusData.TypeValue

        public init(attributes: Datadog.SloStatusDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sloStatus
        }

        private init(attributes: Datadog.SloStatusDataAttributes, id: String, type: Datadog.SloStatusData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SloStatusData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SloStatusData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sloStatus = "slo_status"
    }
}
