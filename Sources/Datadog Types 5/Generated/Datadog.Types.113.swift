public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OIDCCloudAuthClaimMatcherCreate: Hashable, Sendable, JSON.Coded {
        public var claim: String
        public var values: [String]
        public var mode: Datadog.OIDCCloudAuthClaimMatcherCreate.Mode?

        public init(claim: String, values: [String], mode: Datadog.OIDCCloudAuthClaimMatcherCreate.Mode? = nil) {
            self.claim = claim
            self.values = values
            self.mode = mode
        }
    }
}

extension Datadog.OIDCCloudAuthClaimMatcherCreate.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "glob": .glob
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .glob: "glob"
        case .other(let value): value
        }
    }
}

extension Datadog.OIDCCloudAuthClaimMatcherCreate {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case glob
        case other(String)
    }
}
