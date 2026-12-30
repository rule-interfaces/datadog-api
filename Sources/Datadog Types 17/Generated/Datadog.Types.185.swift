public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import Datadog_Types_3
public import IETF_RFC_3339
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FormVersionAttributes: Hashable, Sendable, JSON.Coded {
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var dataDefinition: Datadog.FormDataDefinition
        public var definitionSignature: String
        public var modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: Datadog.FormVersionAttributes.State
        public var uiDefinition: Datadog.FormUiDefinition
        public var userId: Int64
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var version: Int64
        public var etag: String?
        public var id: String?

        public init(
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            dataDefinition: Datadog.FormDataDefinition,
            definitionSignature: String,
            modifiedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: Datadog.FormVersionAttributes.State,
            uiDefinition: Datadog.FormUiDefinition,
            userId: Int64,
            userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            version: Int64,
            etag: String? = nil,
            id: String? = nil
        ) {
            self.createdAt = createdAt
            self.dataDefinition = dataDefinition
            self.definitionSignature = definitionSignature
            self.modifiedAt = modifiedAt
            self.state = state
            self.uiDefinition = uiDefinition
            self.userId = userId
            self.userUuid = userUuid
            self.version = version
            self.etag = etag
            self.id = id
        }
    }
}

extension Datadog.FormVersionAttributes.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "draft": .draft
            case "frozen": .frozen
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "draft"
        case .frozen: "frozen"
        case .other(let value): value
        }
    }
}

extension Datadog.FormVersionAttributes {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case frozen
        case other(String)
    }
}
