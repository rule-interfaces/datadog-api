public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SplitIntegration: Hashable, Sendable, JSON.Coded {
        public var credentials: Datadog.SplitAPIKey
        public let type: Datadog.SplitIntegration.TypeValue

        public init(credentials: Datadog.SplitAPIKey) {
            self.credentials = credentials
            self.type = .split
        }

        private init(credentials: Datadog.SplitAPIKey, type: Datadog.SplitIntegration.TypeValue) {
            self.credentials = credentials
            self.type = type
        }
    }
}

extension Datadog.SplitIntegration.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SplitIntegration {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case split = "Split"
    }
}
