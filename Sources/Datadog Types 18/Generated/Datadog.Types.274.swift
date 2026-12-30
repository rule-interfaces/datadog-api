public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineClientIdentityWithInlineAllowlist: Hashable, Sendable, JSON.Coded {
        public var allowlist: Datadog.ObservabilityPipelineClientIdentityAllowlist
        public var mode: Datadog.ObservabilityPipelineClientIdentityWithInlineAllowlist.Mode?

        public init(allowlist: Datadog.ObservabilityPipelineClientIdentityAllowlist, mode: Datadog.ObservabilityPipelineClientIdentityWithInlineAllowlist.Mode? = nil) {
            self.allowlist = allowlist
            self.mode = mode
        }
    }
}

extension Datadog.ObservabilityPipelineClientIdentityWithInlineAllowlist.Mode {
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

extension Datadog.ObservabilityPipelineClientIdentityWithInlineAllowlist {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enforce
        case audit
        case other(String)
    }
}
