public import Coder
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TimelineCell: Hashable, Sendable, JSON.Coded {
        public var actionMetadata: JSON?
        public var author: Datadog.TimelineCellAuthorUser?
        public var canReply: Bool?
        public var cellContent: Datadog.TimelineCellContent?
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var deletedBy: String?
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var parentCellId: String?
        public var replyCount: Int64?
        public var type: Datadog.TimelineCell.TypeValue?

        public init(
            actionMetadata: JSON? = nil,
            author: Datadog.TimelineCellAuthorUser? = nil,
            canReply: Bool? = nil,
            cellContent: Datadog.TimelineCellContent? = nil,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            deletedBy: String? = nil,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            parentCellId: String? = nil,
            replyCount: Int64? = nil,
            type: Datadog.TimelineCell.TypeValue? = nil
        ) {
            self.actionMetadata = actionMetadata
            self.author = author
            self.canReply = canReply
            self.cellContent = cellContent
            self.createdAt = createdAt
            self.deletedAt = deletedAt
            self.deletedBy = deletedBy
            self.modifiedAt = modifiedAt
            self.parentCellId = parentCellId
            self.replyCount = replyCount
            self.type = type
        }
    }
}

extension Datadog.TimelineCell.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMMENT": .comment
            case "ATTRIBUTE_UPDATE": .attributeUpdate
            case "CASE_LIFECYCLE": .caseLifecycle
            case "CASE_CREATED": .caseCreated
            case "INTEGRATION": .integration
            case "NOTEBOOK_ADDED": .notebookAdded
            case "AUTO_CLOSED": .autoClosed
            case "PROJECT_UPDATED": .projectUpdated
            case "EC_SIGNALS_DELETED": .ecSignalsDeleted
            case "CUSTOM": .custom
            case "RECOMMENDATION_ERROR_TRACKING_FIX": .recommendationErrorTrackingFix
            case "CASE_LINK_AFFECTED": .caseLinkAffected
            case "CASE_MERGED": .caseMerged
            case "CUSTOM_ATTRIBUTE_UPDATED": .customAttributeUpdated
            case "ATTACHMENT": .attachment
            case "REVIEW_DECISIONS_REQUESTED": .reviewDecisionsRequested
            case "REVIEW_DECISION_RESOLVED": .reviewDecisionResolved
            case "REVIEW_DELETED": .reviewDeleted
            case "REVIEW_UPDATED": .reviewUpdated
            case "AGENT_SESSION_STARTED": .agentSessionStarted
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comment: "COMMENT"
        case .attributeUpdate: "ATTRIBUTE_UPDATE"
        case .caseLifecycle: "CASE_LIFECYCLE"
        case .caseCreated: "CASE_CREATED"
        case .integration: "INTEGRATION"
        case .notebookAdded: "NOTEBOOK_ADDED"
        case .autoClosed: "AUTO_CLOSED"
        case .projectUpdated: "PROJECT_UPDATED"
        case .ecSignalsDeleted: "EC_SIGNALS_DELETED"
        case .custom: "CUSTOM"
        case .recommendationErrorTrackingFix: "RECOMMENDATION_ERROR_TRACKING_FIX"
        case .caseLinkAffected: "CASE_LINK_AFFECTED"
        case .caseMerged: "CASE_MERGED"
        case .customAttributeUpdated: "CUSTOM_ATTRIBUTE_UPDATED"
        case .attachment: "ATTACHMENT"
        case .reviewDecisionsRequested: "REVIEW_DECISIONS_REQUESTED"
        case .reviewDecisionResolved: "REVIEW_DECISION_RESOLVED"
        case .reviewDeleted: "REVIEW_DELETED"
        case .reviewUpdated: "REVIEW_UPDATED"
        case .agentSessionStarted: "AGENT_SESSION_STARTED"
        case .other(let value): value
        }
    }
}

extension Datadog.TimelineCell {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comment
        case attributeUpdate
        case caseLifecycle
        case caseCreated
        case integration
        case notebookAdded
        case autoClosed
        case projectUpdated
        case ecSignalsDeleted
        case custom
        case recommendationErrorTrackingFix
        case caseLinkAffected
        case caseMerged
        case customAttributeUpdated
        case attachment
        case reviewDecisionsRequested
        case reviewDecisionResolved
        case reviewDeleted
        case reviewUpdated
        case agentSessionStarted
        case other(String)
    }
}
