public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinkResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMOperationStrongLinkResponseAttributes
        public var id: String
        public let type: Datadog.RUMOperationStrongLinkResponseData.TypeValue

        public init(attributes: Datadog.RUMOperationStrongLinkResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .strongLinks
        }

        private init(attributes: Datadog.RUMOperationStrongLinkResponseAttributes, id: String, type: Datadog.RUMOperationStrongLinkResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.RUMOperationStrongLinkResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMOperationStrongLinkResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strongLinks = "strong_links"
    }
}
