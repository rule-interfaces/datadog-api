public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAssertionMCPRespectsSpecification: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.SyntheticsAssertionMCPRespectsSpecification.TypeValue

        public init() {
            self.type = .mcpRespectsSpecification
        }

        private init(type: Datadog.SyntheticsAssertionMCPRespectsSpecification.TypeValue) {
            self.type = type
        }
    }
}

extension Datadog.SyntheticsAssertionMCPRespectsSpecification.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsAssertionMCPRespectsSpecification {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mcpRespectsSpecification
    }
}
