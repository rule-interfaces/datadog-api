public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateEnvironmentData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpdateEnvironmentAttributes
        public let type: Datadog.UpdateEnvironmentData.TypeValue

        public init(attributes: Datadog.UpdateEnvironmentAttributes) {
            self.attributes = attributes
            self.type = .environments
        }

        private init(attributes: Datadog.UpdateEnvironmentAttributes, type: Datadog.UpdateEnvironmentData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.UpdateEnvironmentData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateEnvironmentData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case environments
    }
}
