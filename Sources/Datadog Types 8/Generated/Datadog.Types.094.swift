public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingBatchOperationDataAttributes: Hashable, Sendable, JSON.Coded {
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var matchType: Datadog.TeamsOwnershipMappingBatchOperationDataAttributes.MatchType?
        public var service: String?
        public var teamHandle: String?
        public var viewName: String?

        public init(
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            matchType: Datadog.TeamsOwnershipMappingBatchOperationDataAttributes.MatchType? = nil,
            service: String? = nil,
            teamHandle: String? = nil,
            viewName: String? = nil
        ) {
            self.applicationId = applicationId
            self.matchType = matchType
            self.service = service
            self.teamHandle = teamHandle
            self.viewName = viewName
        }
    }
}

extension Datadog.TeamsOwnershipMappingBatchOperationDataAttributes.MatchType {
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

extension Datadog.TeamsOwnershipMappingBatchOperationDataAttributes {
    public enum MatchType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exact
        case prefix
        case other(String)
    }
}
