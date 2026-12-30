public import Coder
public import Datadog_Types_1
public import Datadog_Types_6
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchStatusPageRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.PatchStatusPageRequestDataAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.PatchStatusPageRequestData.TypeValue

        public init(attributes: Datadog.PatchStatusPageRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .statusPages
        }

        private init(attributes: Datadog.PatchStatusPageRequestDataAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.PatchStatusPageRequestData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.PatchStatusPageRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.PatchStatusPageRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusPages = "status_pages"
    }
}
