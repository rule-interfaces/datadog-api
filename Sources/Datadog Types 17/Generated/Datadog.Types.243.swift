public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum IssueStateChangeAttributes: Hashable, Sendable, JSON.Coded {
        indirect case issueStateChangeByUnknownAttributes(Datadog.IssueStateChangeByUnknownAttributes)
        indirect case issueStateChangeByUserAttributes(Datadog.IssueStateChangeByUserAttributes)
        indirect case issueStateChangeByPublicApiAttributes(Datadog.IssueStateChangeByPublicApiAttributes)
        indirect case issueStateChangeByBitsErrorTrackingAttributes(Datadog.IssueStateChangeByBitsErrorTrackingAttributes)
        indirect case issueStateChangeByAssignmentAttributes(Datadog.IssueStateChangeByAssignmentAttributes)
        indirect case issueStateChangeByCaseCreationAttributes(Datadog.IssueStateChangeByCaseCreationAttributes)
        indirect case issueStateChangeByCaseSyncAttributes(Datadog.IssueStateChangeByCaseSyncAttributes)
        indirect case issueStateChangeByAutoResolveUndetectedRecommendationsAttributes(Datadog.IssueStateChangeByAutoResolveUndetectedRecommendationsAttributes)
        indirect case issueStateChangeByAutoResolveNaiveAttributes(Datadog.IssueStateChangeByAutoResolveNaiveAttributes)
        indirect case issueStateChangeByAutoResolveVersionAwareAttributes(Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes)
        indirect case issueStateChangeByRegressionNaiveAttributes(Datadog.IssueStateChangeByRegressionNaiveAttributes)
        indirect case issueStateChangeByRegressionVersionAwareAttributes(Datadog.IssueStateChangeByRegressionVersionAwareAttributes)
        indirect case issueStateChangeByIssueWatchAttributes(Datadog.IssueStateChangeByIssueWatchAttributes)
        indirect case issueStateChangeByPullRequestLinkAttributes(Datadog.IssueStateChangeByPullRequestLinkAttributes)
        case other(JSON)
    }
}

extension Datadog.IssueStateChangeAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["reason"] == .string("UNKNOWN") { return .issueStateChangeByUnknownAttributes(try Datadog.IssueStateChangeByUnknownAttributes.coder.parse(json: json)) }
                if json.isObject && json["reason"] == .string("USER") { return .issueStateChangeByUserAttributes(try Datadog.IssueStateChangeByUserAttributes.coder.parse(json: json)) }
                if json.isObject && json["reason"] == .string("PUBLIC_API") {
                    return .issueStateChangeByPublicApiAttributes(try Datadog.IssueStateChangeByPublicApiAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("BITS_ERROR_TRACKING") {
                    return .issueStateChangeByBitsErrorTrackingAttributes(try Datadog.IssueStateChangeByBitsErrorTrackingAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("ASSIGNMENT") {
                    return .issueStateChangeByAssignmentAttributes(try Datadog.IssueStateChangeByAssignmentAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("CASE_CREATION") {
                    return .issueStateChangeByCaseCreationAttributes(try Datadog.IssueStateChangeByCaseCreationAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("CASE_SYNC") { return .issueStateChangeByCaseSyncAttributes(try Datadog.IssueStateChangeByCaseSyncAttributes.coder.parse(json: json)) }
                if json.isObject && json["reason"] == .string("AUTO_RESOLVE_UNDETECTED_RECOMMENDATIONS") {
                    return .issueStateChangeByAutoResolveUndetectedRecommendationsAttributes(try Datadog.IssueStateChangeByAutoResolveUndetectedRecommendationsAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("AUTO_RESOLVE_NAIVE") {
                    return .issueStateChangeByAutoResolveNaiveAttributes(try Datadog.IssueStateChangeByAutoResolveNaiveAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("AUTO_RESOLVE_VERSION_AWARE") {
                    return .issueStateChangeByAutoResolveVersionAwareAttributes(try Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("REGRESSION_NAIVE") {
                    return .issueStateChangeByRegressionNaiveAttributes(try Datadog.IssueStateChangeByRegressionNaiveAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("REGRESSION_VERSION_AWARE") {
                    return .issueStateChangeByRegressionVersionAwareAttributes(try Datadog.IssueStateChangeByRegressionVersionAwareAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("ISSUE_WATCH") {
                    return .issueStateChangeByIssueWatchAttributes(try Datadog.IssueStateChangeByIssueWatchAttributes.coder.parse(json: json))
                }
                if json.isObject && json["reason"] == .string("PULL_REQUEST_LINK") {
                    return .issueStateChangeByPullRequestLinkAttributes(try Datadog.IssueStateChangeByPullRequestLinkAttributes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .issueStateChangeByUnknownAttributes(let value): try Datadog.IssueStateChangeByUnknownAttributes.coder.json(value)
                case .issueStateChangeByUserAttributes(let value): try Datadog.IssueStateChangeByUserAttributes.coder.json(value)
                case .issueStateChangeByPublicApiAttributes(let value): try Datadog.IssueStateChangeByPublicApiAttributes.coder.json(value)
                case .issueStateChangeByBitsErrorTrackingAttributes(let value): try Datadog.IssueStateChangeByBitsErrorTrackingAttributes.coder.json(value)
                case .issueStateChangeByAssignmentAttributes(let value): try Datadog.IssueStateChangeByAssignmentAttributes.coder.json(value)
                case .issueStateChangeByCaseCreationAttributes(let value): try Datadog.IssueStateChangeByCaseCreationAttributes.coder.json(value)
                case .issueStateChangeByCaseSyncAttributes(let value): try Datadog.IssueStateChangeByCaseSyncAttributes.coder.json(value)
                case .issueStateChangeByAutoResolveUndetectedRecommendationsAttributes(let value): try Datadog.IssueStateChangeByAutoResolveUndetectedRecommendationsAttributes.coder.json(value)
                case .issueStateChangeByAutoResolveNaiveAttributes(let value): try Datadog.IssueStateChangeByAutoResolveNaiveAttributes.coder.json(value)
                case .issueStateChangeByAutoResolveVersionAwareAttributes(let value): try Datadog.IssueStateChangeByAutoResolveVersionAwareAttributes.coder.json(value)
                case .issueStateChangeByRegressionNaiveAttributes(let value): try Datadog.IssueStateChangeByRegressionNaiveAttributes.coder.json(value)
                case .issueStateChangeByRegressionVersionAwareAttributes(let value): try Datadog.IssueStateChangeByRegressionVersionAwareAttributes.coder.json(value)
                case .issueStateChangeByIssueWatchAttributes(let value): try Datadog.IssueStateChangeByIssueWatchAttributes.coder.json(value)
                case .issueStateChangeByPullRequestLinkAttributes(let value): try Datadog.IssueStateChangeByPullRequestLinkAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
