public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FullCustomFrameworkData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FullCustomFrameworkDataAttributes
        public var id: String
        public let type: Datadog.FullCustomFrameworkData.TypeValue

        public init(attributes: Datadog.FullCustomFrameworkDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .customFramework
        }

        private init(attributes: Datadog.FullCustomFrameworkDataAttributes, id: String, type: Datadog.FullCustomFrameworkData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FullCustomFrameworkData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FullCustomFrameworkData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customFramework = "custom_framework"
    }
}
