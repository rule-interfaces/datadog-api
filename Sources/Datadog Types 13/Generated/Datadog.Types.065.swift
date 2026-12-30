public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgGroupData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgGroupAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.OrgGroupData.TypeValue

        public init(attributes: Datadog.OrgGroupAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .orgGroups
        }

        private init(attributes: Datadog.OrgGroupAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.OrgGroupData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.OrgGroupData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgGroupData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgGroups = "org_groups"
    }
}
