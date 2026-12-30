public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfluentResourceResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ConfluentResourceResponseAttributes
        public var id: String
        public let type: Datadog.ConfluentResourceResponseData.TypeValue

        public init(attributes: Datadog.ConfluentResourceResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .confluentCloudResources
        }

        private init(attributes: Datadog.ConfluentResourceResponseAttributes, id: String, type: Datadog.ConfluentResourceResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ConfluentResourceResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ConfluentResourceResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case confluentCloudResources = "confluent-cloud-resources"
    }
}
