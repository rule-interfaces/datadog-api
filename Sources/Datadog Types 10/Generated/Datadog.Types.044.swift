public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateEnvironmentData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CreateEnvironmentAttributes
        public let type: Datadog.CreateEnvironmentData.TypeValue

        public init(attributes: Datadog.CreateEnvironmentAttributes) {
            self.attributes = attributes
            self.type = .environments
        }

        private init(attributes: Datadog.CreateEnvironmentAttributes, type: Datadog.CreateEnvironmentData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CreateEnvironmentData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CreateEnvironmentData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case environments
    }
}
