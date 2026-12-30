public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSNewExternalIDResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AWSNewExternalIDResponseData.TypeValue
        public var attributes: Datadog.AWSNewExternalIDResponseAttributes?

        public init(id: String, attributes: Datadog.AWSNewExternalIDResponseAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .externalId
        }

        private init(id: String, type: Datadog.AWSNewExternalIDResponseData.TypeValue, attributes: Datadog.AWSNewExternalIDResponseAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AWSNewExternalIDResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSNewExternalIDResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case externalId = "external_id"
    }
}
