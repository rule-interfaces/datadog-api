#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_6
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.CcmConfig.Get.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.CcmConfig.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.CcmConfig.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.CcmConfig.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.CcmConfig.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.CcmConfig.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.CcmConfig.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.CcmConfig.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.MetricNameFilterPreview.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.Update.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Accounts.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.AvailableNamespaces.List.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.AvailableNamespaces.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.EventBridge.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.EventBridge.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.EventBridge.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.EventBridge.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.EventBridge.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.EventBridge.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.GenerateNewExternalId.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.GenerateNewExternalId.Run.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Aws.IamPermissions.ResourceCollection.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.IamPermissions.ResourceCollection.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Aws.IamPermissions.Standard.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.IamPermissions.Standard.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Aws.IamPermissions.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.IamPermissions.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.Logs.Services.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.Logs.Services.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.ValidateCcmConfig.Run.route", expected: 3) { Benchmark.consume(DatadogContracts6.V2.Integration.Aws.ValidateCcmConfig.Run.route) }
            Self.record("DatadogContracts6.V2.Integration.Aws.ValidateManagedPolicy.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Aws.ValidateManagedPolicy.Run.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Gcp.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Gcp.Accounts.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Gcp.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Gcp.Accounts.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Gcp.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Gcp.Accounts.Update.route) }
            Self.record("DatadogContracts6.V2.Integration.Gcp.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Gcp.Accounts.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Gcp.StsDelegate.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Gcp.StsDelegate.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Gcp.StsDelegate.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Gcp.StsDelegate.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.App.NamedSpaces.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.App.NamedSpaces.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.DelegatedUser.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.DelegatedUser.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.DelegatedUser.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.DelegatedUser.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.List.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.OrganizationHandles.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.List.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.TargetAudiences.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.List.route)
            }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.GoogleChat.Organizations.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.GoogleChat.Organizations.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Jira.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Jira.Accounts.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Jira.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Jira.Accounts.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Jira.IssueTemplates.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Jira.IssueTemplates.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Jira.IssueTemplates.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Jira.IssueTemplates.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Jira.IssueTemplates.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Jira.IssueTemplates.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Jira.IssueTemplates.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Jira.IssueTemplates.Update.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts6.V2.Integration.Jira.IssueTemplates.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Jira.IssueTemplates.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.Channel.Get.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.Channel.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.List.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.TenantBasedHandles.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.UserBinding.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.UserBinding.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.List.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.MsTeams.Configuration.WorkflowsWebhookHandles.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Oci.Products.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Oci.Products.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Oci.Tenancies.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Oci.Tenancies.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Oci.Tenancies.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Oci.Tenancies.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Oci.Tenancies.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Oci.Tenancies.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Oci.Tenancies.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Oci.Tenancies.Update.route) }
            Self.record("DatadogContracts6.V2.Integration.Oci.Tenancies.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Oci.Tenancies.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Accounts.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Accounts.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Accounts.Update.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Accounts.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Services.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Services.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Services.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Services.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Services.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Services.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Services.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Services.Update.route) }
            Self.record("DatadogContracts6.V2.Integration.Opsgenie.Services.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Opsgenie.Services.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.AssignmentGroups.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.AssignmentGroups.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.BusinessServices.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.BusinessServices.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.Handles.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.Handles.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.Handles.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.Handles.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.Handles.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.Handles.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.Handles.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.Handles.Replace.route) }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.Handles.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.Handles.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.Instances.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.Instances.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Servicenow.Users.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Servicenow.Users.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Slack.UserBindings.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Slack.UserBindings.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Statuspage.Account.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Statuspage.Account.Get.route) }
            Self.record("DatadogContracts6.V2.Integration.Statuspage.Account.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Statuspage.Account.Create.route) }
            Self.record("DatadogContracts6.V2.Integration.Statuspage.Account.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Statuspage.Account.Update.route) }
            Self.record("DatadogContracts6.V2.Integration.Statuspage.Account.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Statuspage.Account.Delete.route) }
            Self.record("DatadogContracts6.V2.Integration.Statuspage.UrlSettings.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integration.Statuspage.UrlSettings.List.route) }
            Self.record("DatadogContracts6.V2.Integration.Statuspage.UrlSettings.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Statuspage.UrlSettings.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Statuspage.UrlSettings.Update.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Statuspage.UrlSettings.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Statuspage.UrlSettings.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Statuspage.UrlSettings.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.Oauth2ClientCredentials.Delete.route)
            }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integration.Webhooks.Configuration.AuthMethod.List.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.Cloudflare.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Cloudflare.Accounts.List.route) }
            Self.record("DatadogContracts6.V2.Integrations.Cloudflare.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Cloudflare.Accounts.Create.route) }
            Self.record("DatadogContracts6.V2.Integrations.Cloudflare.Accounts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Cloudflare.Accounts.Get.route) }
            Self.record("DatadogContracts6.V2.Integrations.Cloudflare.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Cloudflare.Accounts.Update.route) }
            Self.record("DatadogContracts6.V2.Integrations.Cloudflare.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Cloudflare.Accounts.Delete.route) }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.List.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Resources.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.List.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.List.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Create.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Get.route) }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Update.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Delete.route", expected: 2) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.ConfluentCloud.Accounts.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.List.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.Create.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.Get.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.Update.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Services.Delete.route)
            }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.List.route) }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Create.route) }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Get.route) }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Update.route) }
            Self.record("DatadogContracts6.V2.Integrations.Fastly.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Fastly.Accounts.Delete.route) }
            Self.record("DatadogContracts6.V2.Integrations.Okta.Accounts.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Okta.Accounts.List.route) }
            Self.record("DatadogContracts6.V2.Integrations.Okta.Accounts.Create.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Okta.Accounts.Create.route) }
            Self.record("DatadogContracts6.V2.Integrations.Okta.Accounts.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Okta.Accounts.Get.route) }
            Self.record("DatadogContracts6.V2.Integrations.Okta.Accounts.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Okta.Accounts.Update.route) }
            Self.record("DatadogContracts6.V2.Integrations.Okta.Accounts.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.Okta.Accounts.Delete.route) }
            Self.record("DatadogContracts6.V2.Integrations.List.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.Integrations.List.route) }
            Self.record("DatadogContracts6.V2.IpAllowlist.Get.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.IpAllowlist.Get.route) }
            Self.record("DatadogContracts6.V2.IpAllowlist.Update.route", expected: 2) { Benchmark.consume(DatadogContracts6.V2.IpAllowlist.Update.route) }
            Self.record("DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts6.V2.Kubernetes.Autoscaling.Clusters.Recommendations.Periodic.List.route)
            }
        }
    }
#endif
