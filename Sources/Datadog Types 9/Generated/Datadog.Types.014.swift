public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationKeyUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ApplicationKeyUpdateAttributes
        public var id: String
        public let type: Datadog.ApplicationKeyUpdateData.TypeValue

        public init(attributes: Datadog.ApplicationKeyUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .applicationKeys
        }

        private init(attributes: Datadog.ApplicationKeyUpdateAttributes, id: String, type: Datadog.ApplicationKeyUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ApplicationKeyUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ApplicationKeyUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationKeys = "application_keys"
    }
}
