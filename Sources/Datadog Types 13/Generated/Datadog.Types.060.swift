public import Coder
public import Datadog_Types_1
public import Datadog_Types_5
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OrgData.TypeValue

        public init(attributes: Datadog.OrgAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .orgs
        }

        private init(attributes: Datadog.OrgAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.OrgData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OrgData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgs
    }
}
