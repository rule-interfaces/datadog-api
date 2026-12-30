public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertFormVersionUpsertParams: Hashable, Sendable, JSON.Coded {
        public var matchPolicy: Datadog.UpsertFormVersionUpsertParams.MatchPolicy
        public var etag: String?
        public var insertOnly: Bool?

        public init(matchPolicy: Datadog.UpsertFormVersionUpsertParams.MatchPolicy, etag: String? = nil, insertOnly: Bool? = nil) {
            self.matchPolicy = matchPolicy
            self.etag = etag
            self.insertOnly = insertOnly
        }
    }
}

extension Datadog.UpsertFormVersionUpsertParams.MatchPolicy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "if_etag_match": .ifEtagMatch
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .ifEtagMatch: "if_etag_match"
        case .other(let value): value
        }
    }
}

extension Datadog.UpsertFormVersionUpsertParams {
    public enum MatchPolicy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case ifEtagMatch
        case other(String)
    }
}
