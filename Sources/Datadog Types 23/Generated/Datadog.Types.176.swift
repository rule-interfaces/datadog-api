import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DowntimeResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.DowntimeResponseData.TypeValue.downtime)
        public let type: Datadog.DowntimeResponseData.TypeValue
        public var attributes: Datadog.DowntimeResponseAttributes?
        public var id: String?
        public var relationships: Datadog.DowntimeRelationships?

        public init(attributes: Datadog.DowntimeResponseAttributes? = nil, id: String? = nil, relationships: Datadog.DowntimeRelationships? = nil) {
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
            self.type = .downtime
        }

        private init(type: Datadog.DowntimeResponseData.TypeValue, attributes: Datadog.DowntimeResponseAttributes?, id: String?, relationships: Datadog.DowntimeRelationships?) {
            self.type = type
            self.attributes = attributes
            self.id = id
            self.relationships = relationships
        }
    }
}

extension Datadog.DowntimeResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DowntimeResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case downtime
    }
}
