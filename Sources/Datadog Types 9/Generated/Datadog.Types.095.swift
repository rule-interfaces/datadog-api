public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AWSNamespacesResponseData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.AWSNamespacesResponseData.TypeValue
        public var attributes: Datadog.AWSNamespacesResponseAttributes?

        public init(id: String, attributes: Datadog.AWSNamespacesResponseAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .namespaces
        }

        private init(id: String, type: Datadog.AWSNamespacesResponseData.TypeValue, attributes: Datadog.AWSNamespacesResponseAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.AWSNamespacesResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AWSNamespacesResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case namespaces
    }
}
