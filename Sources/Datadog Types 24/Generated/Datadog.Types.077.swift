public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSAccountCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AWSAccountCreateRequestAttributes
        public let type: Datadog.AWSAccountCreateRequestData.TypeValue

        public init(attributes: Datadog.AWSAccountCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .account
        }

        private init(attributes: Datadog.AWSAccountCreateRequestAttributes, type: Datadog.AWSAccountCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AWSAccountCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSAccountCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case account
    }
}
