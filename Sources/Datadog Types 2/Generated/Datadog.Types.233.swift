public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountPrivateActionRunnerAuthUpdate: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthUpdate.AuthType
        public var connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var secretPath: String?
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil, secretPath: String? = nil, userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.connectionId = connectionId
            self.secretPath = secretPath
            self.userUuid = userUuid
            self.authType = .privateActionRunner
        }

        private init(
            authType: Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthUpdate.AuthType,
            connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?,
            secretPath: String?,
            userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        ) {
            self.authType = authType
            self.connectionId = connectionId
            self.secretPath = secretPath
            self.userUuid = userUuid
        }
    }
}

extension Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthUpdate.AuthType {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthUpdate {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case privateActionRunner = "private_action_runner"
    }
}
