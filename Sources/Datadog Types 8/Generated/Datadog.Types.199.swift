public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsStepDetailWarning: Hashable, Sendable, JSON.Coded {
        public var message: String
        public let type: Datadog.SyntheticsStepDetailWarning.TypeValue

        public init(message: String) {
            self.message = message
            self.type = .userLocator
        }

        private init(message: String, type: Datadog.SyntheticsStepDetailWarning.TypeValue) {
            self.message = message
            self.type = type
        }
    }
}

extension Datadog.SyntheticsStepDetailWarning.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsStepDetailWarning {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userLocator = "user_locator"
    }
}
