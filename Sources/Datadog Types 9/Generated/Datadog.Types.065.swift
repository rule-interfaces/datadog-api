public import Coder
import Coder_Macros
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppVersion: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.AppVersion.TypeValue.appVersions)
        public let type: Datadog.AppVersion.TypeValue
        public var attributes: Datadog.AppVersionAttributes?
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.AppVersionAttributes? = nil, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .appVersions
        }

        private init(type: Datadog.AppVersion.TypeValue, attributes: Datadog.AppVersionAttributes?, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.AppVersion.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AppVersion {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case appVersions
    }
}
