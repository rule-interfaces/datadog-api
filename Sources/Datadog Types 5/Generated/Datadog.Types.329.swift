public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClientIdentityWithAllowlistFile: Hashable, Sendable, JSON.Coded {
        public var allowlistFile: String
        public var mode: Datadog.ObservabilityPipelineClientIdentityWithAllowlistFile.Mode?

        public init(allowlistFile: String, mode: Datadog.ObservabilityPipelineClientIdentityWithAllowlistFile.Mode? = nil) {
            self.allowlistFile = allowlistFile
            self.mode = mode
        }
    }
}

extension Datadog.ObservabilityPipelineClientIdentityWithAllowlistFile.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enforce": .enforce
            case "audit": .audit
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enforce: "enforce"
        case .audit: "audit"
        case .other(let value): value
        }
    }
}

extension Datadog.ObservabilityPipelineClientIdentityWithAllowlistFile {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforce
        case audit
        case other(String)
    }
}
