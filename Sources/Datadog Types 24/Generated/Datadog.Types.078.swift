public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccountUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSAccountUpdateRequestAttributes
        public let type: Datadog.AWSAccountUpdateRequestData.TypeValue
        public var id: String?

        public init(attributes: Datadog.AWSAccountUpdateRequestAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .account
        }

        private init(attributes: Datadog.AWSAccountUpdateRequestAttributes, type: Datadog.AWSAccountUpdateRequestData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AWSAccountUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSAccountUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}
