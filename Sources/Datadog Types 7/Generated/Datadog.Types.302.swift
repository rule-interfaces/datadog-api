public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct StatusPageEmailAccessPolicyDataRelationshipsStatusPageData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.StatusPageEmailAccessPolicyDataRelationshipsStatusPageData.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
            self.type = .statusPages
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.StatusPageEmailAccessPolicyDataRelationshipsStatusPageData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.StatusPageEmailAccessPolicyDataRelationshipsStatusPageData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.StatusPageEmailAccessPolicyDataRelationshipsStatusPageData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusPages = "status_pages"
    }
}
