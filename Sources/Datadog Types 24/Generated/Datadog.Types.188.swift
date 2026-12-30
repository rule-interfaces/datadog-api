public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccountResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AWSAccountResponseData.TypeValue
        public var attributes: Datadog.AWSAccountResponseAttributes?

        public init(id: String, attributes: Datadog.AWSAccountResponseAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .account
        }

        private init(id: String, type: Datadog.AWSAccountResponseData.TypeValue, attributes: Datadog.AWSAccountResponseAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AWSAccountResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSAccountResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}
