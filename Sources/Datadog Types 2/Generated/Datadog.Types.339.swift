public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DatabricksIntegrationAccountPrivateActionRunnerAuthResponse: Hashable, Sendable, JSON.Coded {
        public let authType: Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthResponse.AuthType
        public var connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var secretPath: String?

        public init(connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, secretPath: String? = nil) {
            self.connectionId = connectionId
            self.userUuid = userUuid
            self.secretPath = secretPath
            self.authType = .privateActionRunner
        }

        private init(
            authType: Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthResponse.AuthType,
            connectionId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            userUuid: Coder::Coder.Text<IETF.RFC.`9562`.UUID>,
            secretPath: String?
        ) {
            self.authType = authType
            self.connectionId = connectionId
            self.userUuid = userUuid
            self.secretPath = secretPath
        }
    }
}

extension Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthResponse.AuthType {
    public var description: String { rawValue }
}

extension Datadog.DatabricksIntegrationAccountPrivateActionRunnerAuthResponse {
    public enum AuthType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case privateActionRunner = "private_action_runner"
    }
}
