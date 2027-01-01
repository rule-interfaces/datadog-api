public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingBatchResultDataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdBy: String
        public var matchType: Datadog.TeamsOwnershipMappingBatchResultDataAttributes.MatchType
        public var orgId: Int64
        public var teamHandle: String
        public var viewName: String
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var service: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdBy: String,
            matchType: Datadog.TeamsOwnershipMappingBatchResultDataAttributes.MatchType,
            orgId: Int64,
            teamHandle: String,
            viewName: String,
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            service: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdBy = createdBy
            self.matchType = matchType
            self.orgId = orgId
            self.teamHandle = teamHandle
            self.viewName = viewName
            self.applicationId = applicationId
            self.service = service
        }
    }
}

extension Datadog.TeamsOwnershipMappingBatchResultDataAttributes.MatchType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exact": .exact
            case "prefix": .prefix
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exact: "exact"
        case .prefix: "prefix"
        case .other(let value): value
        }
    }
}

extension Datadog.TeamsOwnershipMappingBatchResultDataAttributes {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case prefix
        case other(String)
    }
}
