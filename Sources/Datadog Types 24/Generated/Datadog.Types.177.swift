public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON

extension Datadog {
    public enum IssuesSearchResultIncluded: Hashable, Sendable, JSON.Coded {
        indirect case issue(Datadog.Issue)
        indirect case issueCase(Datadog.IssueCase)
        indirect case issueUser(Datadog.IssueUser)
        indirect case issueTeam(Datadog.IssueTeam)
        indirect case issuePullRequest(Datadog.IssuePullRequest)
        indirect case issueWatch(Datadog.IssueWatch)
        case other(JSON)
    }
}

extension Datadog.IssuesSearchResultIncluded {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("issue") { return .issue(try Datadog.Issue.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("case") { return .issueCase(try Datadog.IssueCase.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("user") { return .issueUser(try Datadog.IssueUser.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("team") { return .issueTeam(try Datadog.IssueTeam.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error_tracking_pull_request") { return .issuePullRequest(try Datadog.IssuePullRequest.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("error_tracking_issue_watch") { return .issueWatch(try Datadog.IssueWatch.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .issue(let value): try Datadog.Issue.coder.json(value)
                case .issueCase(let value): try Datadog.IssueCase.coder.json(value)
                case .issueUser(let value): try Datadog.IssueUser.coder.json(value)
                case .issueTeam(let value): try Datadog.IssueTeam.coder.json(value)
                case .issuePullRequest(let value): try Datadog.IssuePullRequest.coder.json(value)
                case .issueWatch(let value): try Datadog.IssueWatch.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}
