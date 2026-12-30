import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CustomFrameworkMetadata: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.CustomFrameworkMetadata.TypeValue.customFramework)
        public let type: Datadog.CustomFrameworkMetadata.TypeValue
        public var attributes: Datadog.CustomFrameworkWithoutRequirements?
        public var id: String?

        public init(attributes: Datadog.CustomFrameworkWithoutRequirements? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .customFramework
        }

        private init(type: Datadog.CustomFrameworkMetadata.TypeValue, attributes: Datadog.CustomFrameworkWithoutRequirements?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.CustomFrameworkMetadata.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CustomFrameworkMetadata {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case customFramework = "custom_framework"
    }
}
