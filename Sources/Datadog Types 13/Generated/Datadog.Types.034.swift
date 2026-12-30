public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinkCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.RUMOperationStrongLinkCreateRequestAttributes
        public let type: Datadog.RUMOperationStrongLinkCreateRequestData.TypeValue

        public init(attributes: Datadog.RUMOperationStrongLinkCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .strongLinks
        }

        private init(attributes: Datadog.RUMOperationStrongLinkCreateRequestAttributes, type: Datadog.RUMOperationStrongLinkCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.RUMOperationStrongLinkCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RUMOperationStrongLinkCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case strongLinks = "strong_links"
    }
}
