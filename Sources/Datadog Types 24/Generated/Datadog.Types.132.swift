public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScaRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.ScaRequestData.TypeValue
        public var attributes: Datadog.ScaRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.ScaRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .scarequests
        }

        private init(type: Datadog.ScaRequestData.TypeValue, attributes: Datadog.ScaRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.ScaRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ScaRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case scarequests
    }
}
