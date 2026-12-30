public import Datadog_Types_1
public import Datadog_Types_16
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFrameworkData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CustomFrameworkDataAttributes
        public let type: Datadog.CustomFrameworkData.TypeValue

        public init(attributes: Datadog.CustomFrameworkDataAttributes) {
            self.attributes = attributes
            self.type = .customFramework
        }

        private init(attributes: Datadog.CustomFrameworkDataAttributes, type: Datadog.CustomFrameworkData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CustomFrameworkData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomFrameworkData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customFramework = "custom_framework"
    }
}
