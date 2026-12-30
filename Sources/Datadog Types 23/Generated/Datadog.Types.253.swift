import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_22
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsNetworkTestResponseData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.SyntheticsNetworkTestResponseData.TypeValue.networkTest)
        public let type: Datadog.SyntheticsNetworkTestResponseData.TypeValue
        public var attributes: Datadog.SyntheticsNetworkTest?
        public var id: String?

        public init(attributes: Datadog.SyntheticsNetworkTest? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .networkTest
        }

        private init(type: Datadog.SyntheticsNetworkTestResponseData.TypeValue, attributes: Datadog.SyntheticsNetworkTest?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.SyntheticsNetworkTestResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsNetworkTestResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case networkTest = "network_test"
    }
}
