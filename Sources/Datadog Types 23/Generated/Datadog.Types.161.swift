public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkTestEdit: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SyntheticsNetworkTest
        public let type: Datadog.SyntheticsNetworkTestEdit.TypeValue

        public init(attributes: Datadog.SyntheticsNetworkTest) {
            self.attributes = attributes
            self.type = .network
        }

        private init(attributes: Datadog.SyntheticsNetworkTest, type: Datadog.SyntheticsNetworkTestEdit.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SyntheticsNetworkTestEdit.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsNetworkTestEdit {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case network
    }
}
