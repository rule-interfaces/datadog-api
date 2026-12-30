public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagChangeEventEnvironment: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var isProduction: Bool
        public var name: String

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, isProduction: Bool, name: String) {
            self.id = id
            self.isProduction = isProduction
            self.name = name
        }
    }
}
