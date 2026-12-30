public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinkUpdateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMOperationStrongLinkUpdateRequestAttributes
        public let type: Datadog.RUMOperationStrongLinkUpdateRequestData.TypeValue

        public init(attributes: Datadog.RUMOperationStrongLinkUpdateRequestAttributes) {
            self.attributes = attributes
            self.type = .strongLinks
        }

        private init(attributes: Datadog.RUMOperationStrongLinkUpdateRequestAttributes, type: Datadog.RUMOperationStrongLinkUpdateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RUMOperationStrongLinkUpdateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMOperationStrongLinkUpdateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strongLinks = "strong_links"
    }
}
