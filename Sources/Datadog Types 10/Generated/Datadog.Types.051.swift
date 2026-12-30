public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentResourceRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ConfluentResourceRequestAttributes
        public var id: String
        public let type: Datadog.ConfluentResourceRequestData.TypeValue

        public init(attributes: Datadog.ConfluentResourceRequestAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .confluentCloudResources
        }

        private init(attributes: Datadog.ConfluentResourceRequestAttributes, id: String, type: Datadog.ConfluentResourceRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ConfluentResourceRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfluentResourceRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case confluentCloudResources = "confluent-cloud-resources"
    }
}
