public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlDetectionUpdateAttributes: Hashable, Sendable, JSON.Coded {
        public var assignedTeam: String?
        public var assignedTo: String?
        public var mitigateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var state: Datadog.GovernanceControlDetectionUpdateAttributes.State?

        public init(
            assignedTeam: String? = nil,
            assignedTo: String? = nil,
            mitigateAfter: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            state: Datadog.GovernanceControlDetectionUpdateAttributes.State? = nil
        ) {
            self.assignedTeam = assignedTeam
            self.assignedTo = assignedTo
            self.mitigateAfter = mitigateAfter
            self.state = state
        }
    }
}

extension Datadog.GovernanceControlDetectionUpdateAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "exception": .exception
            case "active": .active
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .exception: "exception"
        case .active: "active"
        case .other(let value): value
        }
    }
}

extension Datadog.GovernanceControlDetectionUpdateAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case exception
        case active
        case other(String)
    }
}
