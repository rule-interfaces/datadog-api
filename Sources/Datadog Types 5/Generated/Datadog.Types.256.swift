public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineKafkaSasl: Hashable, Sendable, JSON.Coded {
        public var mechanism: Datadog.ObservabilityPipelineKafkaSasl.Mechanism?
        public var passwordKey: String?
        public var usernameKey: String?

        public init(mechanism: Datadog.ObservabilityPipelineKafkaSasl.Mechanism? = nil, passwordKey: String? = nil, usernameKey: String? = nil) {
            self.mechanism = mechanism
            self.passwordKey = passwordKey
            self.usernameKey = usernameKey
        }
    }
}

extension Datadog.ObservabilityPipelineKafkaSasl.Mechanism {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "PLAIN": .plain
            case "SCRAM-SHA-256": .scramSha256
            case "SCRAM-SHA-512": .scramSha512
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .plain: "PLAIN"
        case .scramSha256: "SCRAM-SHA-256"
        case .scramSha512: "SCRAM-SHA-512"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineKafkaSasl {
    public enum Mechanism: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case plain
        case scramSha256
        case scramSha512
        case other(String)
    }
}
