public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsAPIWaitStep: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let subtype: Datadog.SyntheticsAPIWaitStep.Subtype
        public var value: Int32
        public var id: String?

        public init(name: String, value: Int32, id: String? = nil) {
            self.name = name
            self.value = value
            self.id = id
            self.subtype = .wait
        }

        private init(name: String, subtype: Datadog.SyntheticsAPIWaitStep.Subtype, value: Int32, id: String?) {
            self.name = name
            self.subtype = subtype
            self.value = value
            self.id = id
        }
    }
}

extension Datadog.SyntheticsAPIWaitStep.Subtype {
    public var description: String { rawValue }
}

extension Datadog.SyntheticsAPIWaitStep {
    public enum Subtype: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case wait
    }
}
