{
  backups: {
    azure: {
      // Default: `""`
      withConnectionString(connectionString): { backups+: { azure+: { connectionString: connectionString } } },
      // Default: `""`
      withContainerName(containerName): { backups+: { azure+: { containerName: containerName } } },
      // Default: `false`
      withInheritFromAzureAD(inheritFromAzureAD): { backups+: { azure+: { inheritFromAzureAD: inheritFromAzureAD } } },
      // Default: `"/"`
      withPath(path): { backups+: { azure+: { path: path } } },
      // Default: `"blob"`
      withServiceName(serviceName): { backups+: { azure+: { serviceName: serviceName } } },
      // Default: `""`
      withStorageAccount(storageAccount): { backups+: { azure+: { storageAccount: storageAccount } } },
      // Default: `""`
      withStorageKey(storageKey): { backups+: { azure+: { storageKey: storageKey } } },
      // Default: `""`
      withStorageSasToken(storageSasToken): { backups+: { azure+: { storageSasToken: storageSasToken } } },
    },
    data: {
      // Data compression method. One of `` (for no compression), `gzip`, `bzip2` or `snappy`.
      //
      // Default: `"gzip"`
      withCompression(compression): { backups+: { data+: { compression: compression } } },
      // Whether to instruct the storage provider to encrypt data files. One of `` (use the storage container default), `AES256` or `aws:kms`.
      //
      // Default: `"AES256"`
      withEncryption(encryption): { backups+: { data+: { encryption: encryption } } },
      // Number of data files to be archived or restored in parallel.
      //
      // Default: `2`
      withJobs(jobs): { backups+: { data+: { jobs: jobs } } },
    },
    // Specifies a CA bundle to validate a privately signed certificate.
    endpointCA: {
      // Creates a secret with the given value if true, otherwise uses an existing secret.
      //
      // Default: `false`
      withCreate(create): { backups+: { endpointCA+: { create: create } } },
      // Default: `""`
      withKey(key): { backups+: { endpointCA+: { key: key } } },
      // Default: `""`
      withName(name): { backups+: { endpointCA+: { name: name } } },
      // Default: `""`
      withValue(value): { backups+: { endpointCA+: { value: value } } },
    },
    google: {
      // Default: `""`
      withApplicationCredentials(applicationCredentials): { backups+: { google+: { applicationCredentials: applicationCredentials } } },
      // Default: `""`
      withBucket(bucket): { backups+: { google+: { bucket: bucket } } },
      // Default: `false`
      withGkeEnvironment(gkeEnvironment): { backups+: { google+: { gkeEnvironment: gkeEnvironment } } },
      // Default: `"/"`
      withPath(path): { backups+: { google+: { path: path } } },
    },
    // Transforms each element using the function f.
    mapScheduledBackups(f): { backups+: { scheduledBackups: std.map(f, super.scheduledBackups) } },
    // Transforms the element whose `name` matches using transformFunc.
    mapScheduledBackupsByName(name, transformFunc): { backups+: { scheduledBackups: [if c.name == name then transformFunc(c) else c for c in super.scheduledBackups] } },
    objectStore: {
      // Extra annotations for the plugin `ObjectStore` resources only (unlike `cluster.annotations`, these are not applied to the Cluster). Handy for `argocd.argoproj.io/sync-wave: "-1"` when helmHook is false.
      //
      // Default: `{}`
      withAnnotations(annotations): { backups+: { objectStore+: { annotations: annotations } } },
      // Extra annotations for the plugin `ObjectStore` resources only (unlike `cluster.annotations`, these are not applied to the Cluster). Handy for `argocd.argoproj.io/sync-wave: "-1"` when helmHook is false.
      //
      // Default: `{}`
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { backups+: { objectStore+: { annotations+: annotations } } },
      // Whether to create the ObjectStore resource used by the `barman-cloud.cloudnative-pg.io` plugin. Its name comes from the plugin's `barmanObjectName` parameter (see `cluster.plugins`), defaulting to `<fullname>-backups`. Set to `false` to reference an ObjectStore managed outside of this chart, leaving it untouched.
      //
      // Default: `true`
      withCreate(create): { backups+: { objectStore+: { create: create } } },
      // Render the `ObjectStore` as a Helm hook (pre-install,pre-upgrade,pre-rollback) so it is applied before the Cluster. Set to false for GitOps tools (ArgoCD/Flux) that treat Helm hooks as ephemeral resources.
      //
      // Default: `true`
      withHelmHook(helmHook): { backups+: { objectStore+: { helmHook: helmHook } } },
    },
    s3: {
      // Default: `""`
      withAccessKey(accessKey): { backups+: { s3+: { accessKey: accessKey } } },
      // Default: `""`
      withBucket(bucket): { backups+: { s3+: { bucket: bucket } } },
      // Use the role based authentication without providing explicitly the keys
      //
      // Default: `false`
      withInheritFromIAMRole(inheritFromIAMRole): { backups+: { s3+: { inheritFromIAMRole: inheritFromIAMRole } } },
      // Default: `"/"`
      withPath(path): { backups+: { s3+: { path: path } } },
      // Default: `""`
      withRegion(region): { backups+: { s3+: { region: region } } },
      // Default: `""`
      withSecretKey(secretKey): { backups+: { s3+: { secretKey: secretKey } } },
    },
    // Helpers to construct a single item of `scheduledBackups`.
    scheduledBackups: {
      // Backup owner reference
      //
      // Default: `"self"`
      withBackupOwnerReference(backupOwnerReference): { backupOwnerReference: backupOwnerReference },
      // Backup method, can be `barmanObjectStore` (default), `volumeSnapshot` or `plugin`.
      //
      // Default: `"barmanObjectStore"`
      withMethod(method): { method: method },
      // Scheduled backup name
      //
      // Default: `"daily-backup"`
      withName(name): { name: name },
      withPluginConfiguration(pluginConfiguration): { pluginConfiguration: pluginConfiguration },
      // **Note:** This function merges passed data with existing values
      withPluginConfigurationMixin(pluginConfiguration): { pluginConfiguration+: pluginConfiguration },
      // Schedule in cron format
      //
      // Default: `"0 0 0 * * *"`
      withSchedule(schedule): { schedule: schedule },
    },
    secret: {
      // Whether to create a secret for the backup credentials
      //
      // Default: `true`
      withCreate(create): { backups+: { secret+: { create: create } } },
      // Name of the backup credentials secret
      //
      // Default: `""`
      withName(name): { backups+: { secret+: { name: name } } },
    },
    wal: {
      // WAL compression method. One of `` (for no compression), `gzip`, `bzip2` or `snappy`.
      //
      // Default: `"gzip"`
      withCompression(compression): { backups+: { wal+: { compression: compression } } },
      // Whether to instruct the storage provider to encrypt WAL files. One of `` (use the storage container default), `AES256` or `aws:kms`.
      //
      // Default: `"AES256"`
      withEncryption(encryption): { backups+: { wal+: { encryption: encryption } } },
      // Number of WAL files to be archived or restored in parallel.
      //
      // Default: `1`
      withMaxParallel(maxParallel): { backups+: { wal+: { maxParallel: maxParallel } } },
    },
    withAzure(azure): { backups+: { azure: azure } },
    // **Note:** This function merges passed data with existing values
    withAzureMixin(azure): { backups+: { azure+: azure } },
    withData(data): { backups+: { data: data } },
    // **Note:** This function merges passed data with existing values
    withDataMixin(data): { backups+: { data+: data } },
    // Overrides the provider specific default path.
    //
    // Default: `""`
    withDestinationPath(destinationPath): { backups+: { destinationPath: destinationPath } },
    // You need to configure backups manually, so backups are disabled by default.
    //
    // Default: `false`
    withEnabled(enabled): { backups+: { enabled: enabled } },
    // Specifies a CA bundle to validate a privately signed certificate.
    withEndpointCA(endpointCA): { backups+: { endpointCA: endpointCA } },
    // Specifies a CA bundle to validate a privately signed certificate.
    //
    // **Note:** This function merges passed data with existing values
    withEndpointCAMixin(endpointCA): { backups+: { endpointCA+: endpointCA } },
    // Overrides the provider specific default endpoint.
    //
    // Default: `""`
    withEndpointURL(endpointURL): { backups+: { endpointURL: endpointURL } },
    withGoogle(google): { backups+: { google: google } },
    // **Note:** This function merges passed data with existing values
    withGoogleMixin(google): { backups+: { google+: google } },
    // The configuration for the Barman Cloud Plugin sidecar that runs in the instance pods. See: https://cloudnative-pg.io/plugin-barman-cloud/docs/next/plugin-barman-cloud.v1/#instancesidecarconfiguration
    withInstanceSidecarConfiguration(instanceSidecarConfiguration): { backups+: { instanceSidecarConfiguration: instanceSidecarConfiguration } },
    // The configuration for the Barman Cloud Plugin sidecar that runs in the instance pods. See: https://cloudnative-pg.io/plugin-barman-cloud/docs/next/plugin-barman-cloud.v1/#instancesidecarconfiguration
    //
    // **Note:** This function merges passed data with existing values
    withInstanceSidecarConfigurationMixin(instanceSidecarConfiguration): { backups+: { instanceSidecarConfiguration+: instanceSidecarConfiguration } },
    // One of `barmanObjectStore` (default) or `plugin`
    //
    // Default: `"barmanObjectStore"`
    withMethod(method): { backups+: { method: method } },
    withObjectStore(objectStore): { backups+: { objectStore: objectStore } },
    // **Note:** This function merges passed data with existing values
    withObjectStoreMixin(objectStore): { backups+: { objectStore+: objectStore } },
    withPluginConfiguration(pluginConfiguration): { backups+: { pluginConfiguration: pluginConfiguration } },
    // **Note:** This function merges passed data with existing values
    withPluginConfigurationMixin(pluginConfiguration): { backups+: { pluginConfiguration+: pluginConfiguration } },
    // One of `s3`, `azure` or `google`
    //
    // Default: `"s3"`
    withProvider(provider): { backups+: { provider: provider } },
    // Retention policy for backups
    //
    // Default: `"30d"`
    withRetentionPolicy(retentionPolicy): { backups+: { retentionPolicy: retentionPolicy } },
    withS3(s3): { backups+: { s3: s3 } },
    // **Note:** This function merges passed data with existing values
    withS3Mixin(s3): { backups+: { s3+: s3 } },
    withScheduledBackups(scheduledBackups): { backups+: { scheduledBackups: if std.isArray(v=scheduledBackups) then scheduledBackups else [scheduledBackups] } },
    // **Note:** This function appends passed data to existing values
    withScheduledBackupsMixin(scheduledBackups): { backups+: { scheduledBackups+: if std.isArray(v=scheduledBackups) then scheduledBackups else [scheduledBackups] } },
    withSecret(secret): { backups+: { secret: secret } },
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { backups+: { secret+: secret } },
    // Which instance takes the backups. One of `prefer-standby` (default) or `primary`.
    //
    // Allowed values: `"prefer-standby"`, `"primary"`
    //
    // Default: `"prefer-standby"`
    withTarget(target): { backups+: { target: target } },
    withWal(wal): { backups+: { wal: wal } },
    // **Note:** This function merges passed data with existing values
    withWalMixin(wal): { backups+: { wal+: wal } },
  },
  cluster: {
    // Affinity/Anti-affinity rules for Pods.
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-AffinityConfiguration
    affinity: {
      // Default: `"topology.kubernetes.io/zone"`
      withTopologyKey(topologyKey): { cluster+: { affinity+: { topologyKey: topologyKey } } },
    },
    console: {
      // Deploys a console StatefulSet to run long-running commands against the cluster (e.g. `CREATE INDEX`).
      //
      // Default: `false`
      withEnabled(enabled): { cluster+: { console+: { enabled: enabled } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { cluster+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { cluster+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { cluster+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapPlugins(f): { cluster+: { plugins: std.map(f, super.plugins) } },
    // Transforms each element using the function f.
    mapRoles(f): { cluster+: { roles: std.map(f, super.roles) } },
    monitoring: {
      // Additional instrumentation via custom metrics
      instrumentation: {
        // Enable logical replication metrics
        //
        // Default: `true`
        withLogicalReplication(logicalReplication): { cluster+: { monitoring+: { instrumentation+: { logicalReplication: logicalReplication } } } },
        // Enable planning and execution statistics for all SQL statements. Increases shared memory usage.
        //
        // Default: `false`
        withPgStatStatements(pgStatStatements): { cluster+: { monitoring+: { instrumentation+: { pgStatStatements: pgStatStatements } } } },
      },
      // Transforms each element using the function f.
      mapCustomQueries(f): { cluster+: { monitoring+: { customQueries: std.map(f, super.customQueries) } } },
      // Transforms each element using the function f.
      mapCustomQueriesSecret(f): { cluster+: { monitoring+: { customQueriesSecret: std.map(f, super.customQueriesSecret) } } },
      podMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { cluster+: { monitoring+: { podMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { cluster+: { monitoring+: { podMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Whether to enable the PodMonitor
        //
        // Default: `true`
        withEnabled(enabled): { cluster+: { monitoring+: { podMonitor+: { enabled: enabled } } } },
        // Additional labels to set on the generated PodMonitor resource.
        // Add labels your monitoring stack requires (for example `team-name`).
        withLabels(labels): { cluster+: { monitoring+: { podMonitor+: { labels: labels } } } },
        // Additional labels to set on the generated PodMonitor resource.
        // Add labels your monitoring stack requires (for example `team-name`).
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { cluster+: { monitoring+: { podMonitor+: { labels+: labels } } } },
        // The list of metric relabelings for the PodMonitor.
        // Applied to samples before ingestion.
        withMetricRelabelings(metricRelabelings): { cluster+: { monitoring+: { podMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // The list of metric relabelings for the PodMonitor.
        // Applied to samples before ingestion.
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { cluster+: { monitoring+: { podMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // The list of relabelings for the PodMonitor.
        // Applied to samples before scraping.
        withRelabelings(relabelings): { cluster+: { monitoring+: { podMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // The list of relabelings for the PodMonitor.
        // Applied to samples before scraping.
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { cluster+: { monitoring+: { podMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
      },
      prometheusRule: {
        // Transforms each element using the function f.
        mapExcludeRules(f): { cluster+: { monitoring+: { prometheusRule+: { excludeRules: std.map(f, super.excludeRules) } } } },
        // - CNPGClusterZoneSpreadWarning
        // Additional labels to add to all alerts generated by the PrometheusRule.
        withAdditionalLabels(additionalLabels): { cluster+: { monitoring+: { prometheusRule+: { additionalLabels: additionalLabels } } } },
        // - CNPGClusterZoneSpreadWarning
        // Additional labels to add to all alerts generated by the PrometheusRule.
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { cluster+: { monitoring+: { prometheusRule+: { additionalLabels+: additionalLabels } } } },
        // Whether to enable the PrometheusRule automated alerts
        //
        // Default: `true`
        withEnabled(enabled): { cluster+: { monitoring+: { prometheusRule+: { enabled: enabled } } } },
        // Exclude specified rules
        withExcludeRules(excludeRules): { cluster+: { monitoring+: { prometheusRule+: { excludeRules: if std.isArray(v=excludeRules) then excludeRules else [excludeRules] } } } },
        // Exclude specified rules
        //
        // **Note:** This function appends passed data to existing values
        withExcludeRulesMixin(excludeRules): { cluster+: { monitoring+: { prometheusRule+: { excludeRules+: if std.isArray(v=excludeRules) then excludeRules else [excludeRules] } } } },
      },
      // TLS usage for monitoring
      tls: {
        // Whether to enable TLS on the metrics port.
        //
        // Default: `false`
        withEnabled(enabled): { cluster+: { monitoring+: { tls+: { enabled: enabled } } } },
      },
      // Custom Prometheus metrics
      // Will be stored in the ConfigMap
      withCustomQueries(customQueries): { cluster+: { monitoring+: { customQueries: if std.isArray(v=customQueries) then customQueries else [customQueries] } } },
      // Custom Prometheus metrics
      // Will be stored in the ConfigMap
      //
      // **Note:** This function appends passed data to existing values
      withCustomQueriesMixin(customQueries): { cluster+: { monitoring+: { customQueries+: if std.isArray(v=customQueries) then customQueries else [customQueries] } } },
      // The list of secrets containing the custom queries
      withCustomQueriesSecret(customQueriesSecret): { cluster+: { monitoring+: { customQueriesSecret: if std.isArray(v=customQueriesSecret) then customQueriesSecret else [customQueriesSecret] } } },
      // The list of secrets containing the custom queries
      //
      // **Note:** This function appends passed data to existing values
      withCustomQueriesSecretMixin(customQueriesSecret): { cluster+: { monitoring+: { customQueriesSecret+: if std.isArray(v=customQueriesSecret) then customQueriesSecret else [customQueriesSecret] } } },
      // Whether the default queries should be injected.
      // Set it to true if you don't want to inject default queries into the cluster.
      //
      // Default: `false`
      withDisableDefaultQueries(disableDefaultQueries): { cluster+: { monitoring+: { disableDefaultQueries: disableDefaultQueries } } },
      // Whether to enable monitoring
      //
      // Default: `false`
      withEnabled(enabled): { cluster+: { monitoring+: { enabled: enabled } } },
      // Additional instrumentation via custom metrics
      withInstrumentation(instrumentation): { cluster+: { monitoring+: { instrumentation: instrumentation } } },
      // Additional instrumentation via custom metrics
      //
      // **Note:** This function merges passed data with existing values
      withInstrumentationMixin(instrumentation): { cluster+: { monitoring+: { instrumentation+: instrumentation } } },
      withPodMonitor(podMonitor): { cluster+: { monitoring+: { podMonitor: podMonitor } } },
      // **Note:** This function merges passed data with existing values
      withPodMonitorMixin(podMonitor): { cluster+: { monitoring+: { podMonitor+: podMonitor } } },
      withPrometheusRule(prometheusRule): { cluster+: { monitoring+: { prometheusRule: prometheusRule } } },
      // **Note:** This function merges passed data with existing values
      withPrometheusRuleMixin(prometheusRule): { cluster+: { monitoring+: { prometheusRule+: prometheusRule } } },
      // TLS usage for monitoring
      withTls(tls): { cluster+: { monitoring+: { tls: tls } } },
      // TLS usage for monitoring
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { cluster+: { monitoring+: { tls+: tls } } },
    },
    postgresql: {
      // Transforms each element using the function f.
      mapPgHba(f): { cluster+: { postgresql+: { pg_hba: std.map(f, super.pg_hba) } } },
      // Transforms each element using the function f.
      mapPgIdent(f): { cluster+: { postgresql+: { pg_ident: std.map(f, super.pg_ident) } } },
      // Transforms each element using the function f.
      mapSharedPreloadLibraries(f): { cluster+: { postgresql+: { shared_preload_libraries: std.map(f, super.shared_preload_libraries) } } },
      // PostgreSQL LDAP configuration (see https://cloudnative-pg.io/documentation/current/postgresql_conf/#ldap-configuration)
      withLdap(ldap): { cluster+: { postgresql+: { ldap: ldap } } },
      // PostgreSQL LDAP configuration (see https://cloudnative-pg.io/documentation/current/postgresql_conf/#ldap-configuration)
      //
      // **Note:** This function merges passed data with existing values
      withLdapMixin(ldap): { cluster+: { postgresql+: { ldap+: ldap } } },
      // PostgreSQL configuration options (postgresql.conf)
      withParameters(parameters): { cluster+: { postgresql+: { parameters: parameters } } },
      // PostgreSQL configuration options (postgresql.conf)
      //
      // **Note:** This function merges passed data with existing values
      withParametersMixin(parameters): { cluster+: { postgresql+: { parameters+: parameters } } },
      // PostgreSQL Host Based Authentication rules (lines to be appended to the pg_hba.conf file)
      withPgHba(pgHba): { cluster+: { postgresql+: { pg_hba: if std.isArray(v=pgHba) then pgHba else [pgHba] } } },
      // PostgreSQL Host Based Authentication rules (lines to be appended to the pg_hba.conf file)
      //
      // **Note:** This function appends passed data to existing values
      withPgHbaMixin(pgHba): { cluster+: { postgresql+: { pg_hba+: if std.isArray(v=pgHba) then pgHba else [pgHba] } } },
      // PostgreSQL User Name Maps rules (lines to be appended to the pg_ident.conf file)
      withPgIdent(pgIdent): { cluster+: { postgresql+: { pg_ident: if std.isArray(v=pgIdent) then pgIdent else [pgIdent] } } },
      // PostgreSQL User Name Maps rules (lines to be appended to the pg_ident.conf file)
      //
      // **Note:** This function appends passed data to existing values
      withPgIdentMixin(pgIdent): { cluster+: { postgresql+: { pg_ident+: if std.isArray(v=pgIdent) then pgIdent else [pgIdent] } } },
      // Lists of shared preload libraries to add to the default ones
      withSharedPreloadLibraries(sharedPreloadLibraries): { cluster+: { postgresql+: { shared_preload_libraries: if std.isArray(v=sharedPreloadLibraries) then sharedPreloadLibraries else [sharedPreloadLibraries] } } },
      // Lists of shared preload libraries to add to the default ones
      //
      // **Note:** This function appends passed data to existing values
      withSharedPreloadLibrariesMixin(sharedPreloadLibraries): { cluster+: { postgresql+: { shared_preload_libraries+: if std.isArray(v=sharedPreloadLibraries) then sharedPreloadLibraries else [sharedPreloadLibraries] } } },
      // Quorum-based Synchronous Replication
      withSynchronous(synchronous): { cluster+: { postgresql+: { synchronous: synchronous } } },
      // Quorum-based Synchronous Replication
      //
      // **Note:** This function merges passed data with existing values
      withSynchronousMixin(synchronous): { cluster+: { postgresql+: { synchronous+: synchronous } } },
    },
    storage: {
      // Default: `"8Gi"`
      withSize(size): { cluster+: { storage+: { size: size } } },
      // Default: `""`
      withStorageClass(storageClass): { cluster+: { storage+: { storageClass: storageClass } } },
    },
    walStorage: {
      // Default: `false`
      withEnabled(enabled): { cluster+: { walStorage+: { enabled: enabled } } },
      // Default: `"1Gi"`
      withSize(size): { cluster+: { walStorage+: { size: size } } },
      // Default: `""`
      withStorageClass(storageClass): { cluster+: { walStorage+: { storageClass: storageClass } } },
    },
    withAdditionalLabels(additionalLabels): { cluster+: { additionalLabels: additionalLabels } },
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { cluster+: { additionalLabels+: additionalLabels } },
    // Affinity/Anti-affinity rules for Pods.
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-AffinityConfiguration
    withAffinity(affinity): { cluster+: { affinity: affinity } },
    // Affinity/Anti-affinity rules for Pods.
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-AffinityConfiguration
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { cluster+: { affinity+: affinity } },
    withAnnotations(annotations): { cluster+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { cluster+: { annotations+: annotations } },
    // The configuration for the CA and related certificates.
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-CertificatesConfiguration
    withCertificates(certificates): { cluster+: { certificates: certificates } },
    // The configuration for the CA and related certificates.
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-CertificatesConfiguration
    //
    // **Note:** This function merges passed data with existing values
    withCertificatesMixin(certificates): { cluster+: { certificates+: certificates } },
    withConsole(console): { cluster+: { console: console } },
    // **Note:** This function merges passed data with existing values
    withConsoleMixin(console): { cluster+: { console+: console } },
    // Allow to disable PDB, mainly useful for upgrade of single-instance clusters or development purposes
    // See: https://cloudnative-pg.io/documentation/current/kubernetes_upgrade/#pod-disruption-budgets
    //
    // Default: `true`
    withEnablePDB(enablePDB): { cluster+: { enablePDB: enablePDB } },
    // When this option is enabled, the operator will use the SuperuserSecret to update the postgres user password.
    // If the secret is not present, the operator will automatically create one.
    // When this option is disabled, the operator will ignore the SuperuserSecret content, delete it when automatically created,
    // and then blank the password of the postgres user by setting it to NULL.
    //
    // Default: `true`
    withEnableSuperuserAccess(enableSuperuserAccess): { cluster+: { enableSuperuserAccess: enableSuperuserAccess } },
    // Env follows the Env format to pass environment variables to the pods created in the cluster
    withEnv(env): { cluster+: { env: if std.isArray(v=env) then env else [env] } },
    // EnvFrom follows the EnvFrom format to pass environment variables sources to the pods to be used by Env
    withEnvFrom(envFrom): { cluster+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // EnvFrom follows the EnvFrom format to pass environment variables sources to the pods to be used by Env
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { cluster+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Env follows the Env format to pass environment variables to the pods created in the cluster
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { cluster+: { env+: if std.isArray(v=env) then env else [env] } },
    // Override the default emptyDir used by CNPG for temporary storage.
    // See: https://cloudnative-pg.io/documentation/current/cluster_conf/#ephemeral-volumes
    withEphemeralVolumeSource(ephemeralVolumeSource): { cluster+: { ephemeralVolumeSource: ephemeralVolumeSource } },
    // Override the default emptyDir used by CNPG for temporary storage.
    // See: https://cloudnative-pg.io/documentation/current/cluster_conf/#ephemeral-volumes
    //
    // **Note:** This function merges passed data with existing values
    withEphemeralVolumeSourceMixin(ephemeralVolumeSource): { cluster+: { ephemeralVolumeSource+: ephemeralVolumeSource } },
    // Reference to `ImageCatalog` of `ClusterImageCatalog`, if specified takes precedence over `cluster.imageName`
    withImageCatalogRef(imageCatalogRef): { cluster+: { imageCatalogRef: imageCatalogRef } },
    // Reference to `ImageCatalog` of `ClusterImageCatalog`, if specified takes precedence over `cluster.imageName`
    //
    // **Note:** This function merges passed data with existing values
    withImageCatalogRefMixin(imageCatalogRef): { cluster+: { imageCatalogRef+: imageCatalogRef } },
    // Name of the container image, supporting both tags (<image>:<tag>) and digests for deterministic and repeatable deployments:
    // <image>:<tag>
    //
    // Default: `""`
    withImageName(imageName): { cluster+: { imageName: imageName } },
    // Image pull policy. One of Always, Never or IfNotPresent. If not defined, it defaults to IfNotPresent. Cannot be updated.
    // More info: https://kubernetes.io/docs/concepts/containers/images#updating-images
    //
    // Default: `"IfNotPresent"`
    withImagePullPolicy(imagePullPolicy): { cluster+: { imagePullPolicy: imagePullPolicy } },
    // The list of pull secrets to be used to pull the images.
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-LocalObjectReference
    withImagePullSecrets(imagePullSecrets): { cluster+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // The list of pull secrets to be used to pull the images.
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-LocalObjectReference
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { cluster+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // BootstrapInitDB is the configuration of the bootstrap process when initdb is used.
    // See: https://cloudnative-pg.io/documentation/current/bootstrap/
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-bootstrapinitdb
    withInitdb(initdb): { cluster+: { initdb: initdb } },
    // BootstrapInitDB is the configuration of the bootstrap process when initdb is used.
    // See: https://cloudnative-pg.io/documentation/current/bootstrap/
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-bootstrapinitdb
    //
    // **Note:** This function merges passed data with existing values
    withInitdbMixin(initdb): { cluster+: { initdb+: initdb } },
    // Number of instances
    //
    // Default: `3`
    withInstances(instances): { cluster+: { instances: instances } },
    // The instances' log level, one of the following values: error, warning, info (default), debug, trace
    //
    // Default: `"info"`
    withLogLevel(logLevel): { cluster+: { logLevel: logLevel } },
    withMonitoring(monitoring): { cluster+: { monitoring: monitoring } },
    // **Note:** This function merges passed data with existing values
    withMonitoringMixin(monitoring): { cluster+: { monitoring+: monitoring } },
    // Plugins
    // When adding `barman-cloud.cloudnative-pg.io`, just specify the plugin name and set `isWALArchiver` to true. The
    // chart will then provision an `ObjectStore` resource with the configuration from the `backups.barmanObjectStore` section.
    withPlugins(plugins): { cluster+: { plugins: if std.isArray(v=plugins) then plugins else [plugins] } },
    // Plugins
    // When adding `barman-cloud.cloudnative-pg.io`, just specify the plugin name and set `isWALArchiver` to true. The
    // chart will then provision an `ObjectStore` resource with the configuration from the `backups.barmanObjectStore` section.
    //
    // **Note:** This function appends passed data to existing values
    withPluginsMixin(plugins): { cluster+: { plugins+: if std.isArray(v=plugins) then plugins else [plugins] } },
    // Configure the Pod Security Context.
    // See: https://cloudnative-pg.io/documentation/preview/security/
    withPodSecurityContext(podSecurityContext): { cluster+: { podSecurityContext: podSecurityContext } },
    // Configure the Pod Security Context.
    // See: https://cloudnative-pg.io/documentation/preview/security/
    //
    // **Note:** This function merges passed data with existing values
    withPodSecurityContextMixin(podSecurityContext): { cluster+: { podSecurityContext+: podSecurityContext } },
    // The GID of the postgres user inside the image, defaults to 26
    //
    // Default: `-1`
    withPostgresGID(postgresGID): { cluster+: { postgresGID: postgresGID } },
    // The UID of the postgres user inside the image, defaults to 26
    //
    // Default: `-1`
    withPostgresUID(postgresUID): { cluster+: { postgresUID: postgresUID } },
    withPostgresql(postgresql): { cluster+: { postgresql: postgresql } },
    // **Note:** This function merges passed data with existing values
    withPostgresqlMixin(postgresql): { cluster+: { postgresql+: postgresql } },
    // Method to follow to upgrade the primary server during a rolling update procedure, after all replicas have been
    // successfully updated. It can be switchover (default) or restart.
    //
    // Default: `"switchover"`
    withPrimaryUpdateMethod(primaryUpdateMethod): { cluster+: { primaryUpdateMethod: primaryUpdateMethod } },
    // Strategy to follow to upgrade the primary server during a rolling update procedure, after all replicas have been
    // successfully updated: it can be automated (unsupervised - default) or manual (supervised)
    //
    // Default: `"unsupervised"`
    withPrimaryUpdateStrategy(primaryUpdateStrategy): { cluster+: { primaryUpdateStrategy: primaryUpdateStrategy } },
    // Default: `""`
    withPriorityClassName(priorityClassName): { cluster+: { priorityClassName: priorityClassName } },
    // Mount custom files in the PostgreSQL Pods through `spec.projectedVolumeTemplate`.
    // See: https://cloudnative-pg.io/documentation/current/cluster_conf/#projected-volumes
    withProjectedVolumeTemplate(projectedVolumeTemplate): { cluster+: { projectedVolumeTemplate: projectedVolumeTemplate } },
    // Mount custom files in the PostgreSQL Pods through `spec.projectedVolumeTemplate`.
    // See: https://cloudnative-pg.io/documentation/current/cluster_conf/#projected-volumes
    //
    // **Note:** This function merges passed data with existing values
    withProjectedVolumeTemplateMixin(projectedVolumeTemplate): { cluster+: { projectedVolumeTemplate+: projectedVolumeTemplate } },
    // Replication slot management. To make logical decoding slots survive
    // failover for CDC consumers (e.g. Debezium), enable
    // `highAvailability.synchronizeLogicalDecoding`, set
    // `cluster.postgresql.parameters.hot_standby_feedback: "on"` and
    // `cluster.postgresql.parameters.sync_replication_slots: "on"`, and ensure
    // the CDC client creates its logical slot with `failover = true`.
    // Requires CloudNativePG 1.27+ and PostgreSQL 17+ for native failover slots.
    // See: https://cloudnative-pg.io/documentation/current/replication/#replication-slots
    withReplicationSlots(replicationSlots): { cluster+: { replicationSlots: replicationSlots } },
    // Replication slot management. To make logical decoding slots survive
    // failover for CDC consumers (e.g. Debezium), enable
    // `highAvailability.synchronizeLogicalDecoding`, set
    // `cluster.postgresql.parameters.hot_standby_feedback: "on"` and
    // `cluster.postgresql.parameters.sync_replication_slots: "on"`, and ensure
    // the CDC client creates its logical slot with `failover = true`.
    // Requires CloudNativePG 1.27+ and PostgreSQL 17+ for native failover slots.
    // See: https://cloudnative-pg.io/documentation/current/replication/#replication-slots
    //
    // **Note:** This function merges passed data with existing values
    withReplicationSlotsMixin(replicationSlots): { cluster+: { replicationSlots+: replicationSlots } },
    // Resources requirements of every generated Pod.
    // Please refer to https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/ for more information.
    // We strongly advise you use the same setting for limits and requests so that your cluster pods are given a Guaranteed QoS.
    // See: https://kubernetes.io/docs/concepts/workloads/pods/pod-qos/
    withResources(resources): { cluster+: { resources: resources } },
    // Resources requirements of every generated Pod.
    // Please refer to https://kubernetes.io/docs/concepts/configuration/manage-resources-containers/ for more information.
    // We strongly advise you use the same setting for limits and requests so that your cluster pods are given a Guaranteed QoS.
    // See: https://kubernetes.io/docs/concepts/workloads/pods/pod-qos/
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { cluster+: { resources+: resources } },
    // This feature enables declarative management of existing roles, as well as the creation of new roles if they are not
    // already present in the database.
    // See: https://cloudnative-pg.io/documentation/current/declarative_role_management/
    withRoles(roles): { cluster+: { roles: if std.isArray(v=roles) then roles else [roles] } },
    // This feature enables declarative management of existing roles, as well as the creation of new roles if they are not
    // already present in the database.
    // See: https://cloudnative-pg.io/documentation/current/declarative_role_management/
    //
    // **Note:** This function appends passed data to existing values
    withRolesMixin(roles): { cluster+: { roles+: if std.isArray(v=roles) then roles else [roles] } },
    // Configure Container Security Context.
    // See: https://cloudnative-pg.io/documentation/preview/security/
    withSecurityContext(securityContext): { cluster+: { securityContext: securityContext } },
    // Configure Container Security Context.
    // See: https://cloudnative-pg.io/documentation/preview/security/
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { cluster+: { securityContext+: securityContext } },
    // Configure the metadata of the generated service account
    withServiceAccountTemplate(serviceAccountTemplate): { cluster+: { serviceAccountTemplate: serviceAccountTemplate } },
    // Configure the metadata of the generated service account
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountTemplateMixin(serviceAccountTemplate): { cluster+: { serviceAccountTemplate+: serviceAccountTemplate } },
    // Customization of service definitions. Please refer to https://cloudnative-pg.io/documentation/current/service_management/
    withServices(services): { cluster+: { services: services } },
    // Customization of service definitions. Please refer to https://cloudnative-pg.io/documentation/current/service_management/
    //
    // **Note:** This function merges passed data with existing values
    withServicesMixin(services): { cluster+: { services+: services } },
    // The time in seconds that is allowed for the instance to wait for the shutdown
    // to complete before being forcefully terminated. Also sets the pod's terminationGracePeriodSeconds.
    // Defaults to 1800 (30m) when unset, per the operator default.
    //
    // Default: `1800`
    withStopDelay(stopDelay): { cluster+: { stopDelay: stopDelay } },
    withStorage(storage): { cluster+: { storage: storage } },
    // **Note:** This function merges passed data with existing values
    withStorageMixin(storage): { cluster+: { storage+: storage } },
    // Default: `""`
    withSuperuserSecret(superuserSecret): { cluster+: { superuserSecret: superuserSecret } },
    withWalStorage(walStorage): { cluster+: { walStorage: walStorage } },
    // **Note:** This function merges passed data with existing values
    withWalStorageMixin(walStorage): { cluster+: { walStorage+: walStorage } },
  },
  imageCatalog: {
    // Transforms each element using the function f.
    mapImages(f): { imageCatalog+: { images: std.map(f, super.images) } },
    // Whether to provision an image catalog. If imageCatalog.images is empty this option will be ignored.
    //
    // Default: `true`
    withCreate(create): { imageCatalog+: { create: create } },
    // List of images to be provisioned in an image catalog.
    withImages(images): { imageCatalog+: { images: if std.isArray(v=images) then images else [images] } },
    // List of images to be provisioned in an image catalog.
    //
    // **Note:** This function appends passed data to existing values
    withImagesMixin(images): { imageCatalog+: { images+: if std.isArray(v=images) then images else [images] } },
  },
  // Transforms each element using the function f.
  mapDatabases(f): { databases: std.map(f, super.databases) },
  // Transforms each element using the function f.
  mapPoolers(f): { poolers: std.map(f, super.poolers) },
  recovery: {
    azure: {
      // Default: `""`
      withConnectionString(connectionString): { recovery+: { azure+: { connectionString: connectionString } } },
      // Default: `""`
      withContainerName(containerName): { recovery+: { azure+: { containerName: containerName } } },
      // Default: `false`
      withInheritFromAzureAD(inheritFromAzureAD): { recovery+: { azure+: { inheritFromAzureAD: inheritFromAzureAD } } },
      // Default: `"/"`
      withPath(path): { recovery+: { azure+: { path: path } } },
      // Default: `"blob"`
      withServiceName(serviceName): { recovery+: { azure+: { serviceName: serviceName } } },
      // Default: `""`
      withStorageAccount(storageAccount): { recovery+: { azure+: { storageAccount: storageAccount } } },
      // Default: `""`
      withStorageKey(storageKey): { recovery+: { azure+: { storageKey: storageKey } } },
      // Default: `""`
      withStorageSasToken(storageSasToken): { recovery+: { azure+: { storageSasToken: storageSasToken } } },
    },
    // Specifies a CA bundle to validate a privately signed certificate.
    endpointCA: {
      // Creates a secret with the given value if true, otherwise uses an existing secret.
      //
      // Default: `false`
      withCreate(create): { recovery+: { endpointCA+: { create: create } } },
      // Default: `""`
      withKey(key): { recovery+: { endpointCA+: { key: key } } },
      // Default: `""`
      withName(name): { recovery+: { endpointCA+: { name: name } } },
      // Default: `""`
      withValue(value): { recovery+: { endpointCA+: { value: value } } },
    },
    google: {
      // Default: `""`
      withApplicationCredentials(applicationCredentials): { recovery+: { google+: { applicationCredentials: applicationCredentials } } },
      // Default: `""`
      withBucket(bucket): { recovery+: { google+: { bucket: bucket } } },
      // Default: `false`
      withGkeEnvironment(gkeEnvironment): { recovery+: { google+: { gkeEnvironment: gkeEnvironment } } },
      // Default: `"/"`
      withPath(path): { recovery+: { google+: { path: path } } },
    },
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-Import
    import_: {
      // Transforms each element using the function f.
      mapDatabases(f): { recovery+: { 'import'+: { databases: std.map(f, super.databases) } } },
      // Transforms each element using the function f.
      mapPgDumpExtraOptions(f): { recovery+: { 'import'+: { pgDumpExtraOptions: std.map(f, super.pgDumpExtraOptions) } } },
      // Transforms each element using the function f.
      mapPgRestoreExtraOptions(f): { recovery+: { 'import'+: { pgRestoreExtraOptions: std.map(f, super.pgRestoreExtraOptions) } } },
      // Transforms each element using the function f.
      mapPostImportApplicationSQL(f): { recovery+: { 'import'+: { postImportApplicationSQL: std.map(f, super.postImportApplicationSQL) } } },
      // Transforms each element using the function f.
      mapRoles(f): { recovery+: { 'import'+: { roles: std.map(f, super.roles) } } },
      source: {
        passwordSecret: {
          // Whether to create a secret for the password
          //
          // Default: `false`
          withCreate(create): { recovery+: { 'import'+: { source+: { passwordSecret+: { create: create } } } } },
          // The key in the secret containing the password
          //
          // Default: `"password"`
          withKey(key): { recovery+: { 'import'+: { source+: { passwordSecret+: { key: key } } } } },
          // Name of the secret containing the password
          //
          // Default: `""`
          withName(name): { recovery+: { 'import'+: { source+: { passwordSecret+: { name: name } } } } },
          // The password value to use when creating the secret
          //
          // Default: `""`
          withValue(value): { recovery+: { 'import'+: { source+: { passwordSecret+: { value: value } } } } },
        },
        sslCertSecret: {
          // Default: `""`
          withKey(key): { recovery+: { 'import'+: { source+: { sslCertSecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { recovery+: { 'import'+: { source+: { sslCertSecret+: { name: name } } } } },
        },
        sslKeySecret: {
          // Default: `""`
          withKey(key): { recovery+: { 'import'+: { source+: { sslKeySecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { recovery+: { 'import'+: { source+: { sslKeySecret+: { name: name } } } } },
        },
        sslRootCertSecret: {
          // Default: `""`
          withKey(key): { recovery+: { 'import'+: { source+: { sslRootCertSecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { recovery+: { 'import'+: { source+: { sslRootCertSecret+: { name: name } } } } },
        },
        // Default: `""`
        withDatabase(database): { recovery+: { 'import'+: { source+: { database: database } } } },
        // Default: `""`
        withHost(host): { recovery+: { 'import'+: { source+: { host: host } } } },
        withPasswordSecret(passwordSecret): { recovery+: { 'import'+: { source+: { passwordSecret: passwordSecret } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordSecretMixin(passwordSecret): { recovery+: { 'import'+: { source+: { passwordSecret+: passwordSecret } } } },
        // Default: `5432`
        withPort(port): { recovery+: { 'import'+: { source+: { port: port } } } },
        withSslCertSecret(sslCertSecret): { recovery+: { 'import'+: { source+: { sslCertSecret: sslCertSecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslCertSecretMixin(sslCertSecret): { recovery+: { 'import'+: { source+: { sslCertSecret+: sslCertSecret } } } },
        withSslKeySecret(sslKeySecret): { recovery+: { 'import'+: { source+: { sslKeySecret: sslKeySecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslKeySecretMixin(sslKeySecret): { recovery+: { 'import'+: { source+: { sslKeySecret+: sslKeySecret } } } },
        // Default: `"verify-full"`
        withSslMode(sslMode): { recovery+: { 'import'+: { source+: { sslMode: sslMode } } } },
        withSslRootCertSecret(sslRootCertSecret): { recovery+: { 'import'+: { source+: { sslRootCertSecret: sslRootCertSecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslRootCertSecretMixin(sslRootCertSecret): { recovery+: { 'import'+: { source+: { sslRootCertSecret+: sslRootCertSecret } } } },
        // Default: `""`
        withUsername(username): { recovery+: { 'import'+: { source+: { username: username } } } },
      },
      // Databases to import
      withDatabases(databases): { recovery+: { 'import'+: { databases: if std.isArray(v=databases) then databases else [databases] } } },
      // Databases to import
      //
      // **Note:** This function appends passed data to existing values
      withDatabasesMixin(databases): { recovery+: { 'import'+: { databases+: if std.isArray(v=databases) then databases else [databases] } } },
      // List of custom options to pass to the `pg_dump` command. IMPORTANT: Use these options with caution and at your
      // own risk, as the operator does not validate their content. Be aware that certain options may conflict with the
      // operator's intended functionality or design.
      withPgDumpExtraOptions(pgDumpExtraOptions): { recovery+: { 'import'+: { pgDumpExtraOptions: if std.isArray(v=pgDumpExtraOptions) then pgDumpExtraOptions else [pgDumpExtraOptions] } } },
      // List of custom options to pass to the `pg_dump` command. IMPORTANT: Use these options with caution and at your
      // own risk, as the operator does not validate their content. Be aware that certain options may conflict with the
      // operator's intended functionality or design.
      //
      // **Note:** This function appends passed data to existing values
      withPgDumpExtraOptionsMixin(pgDumpExtraOptions): { recovery+: { 'import'+: { pgDumpExtraOptions+: if std.isArray(v=pgDumpExtraOptions) then pgDumpExtraOptions else [pgDumpExtraOptions] } } },
      // List of custom options to pass to the `pg_restore` command. IMPORTANT: Use these options with caution and at
      // your own risk, as the operator does not validate their content. Be aware that certain options may conflict with the
      // operator's intended functionality or design.
      withPgRestoreExtraOptions(pgRestoreExtraOptions): { recovery+: { 'import'+: { pgRestoreExtraOptions: if std.isArray(v=pgRestoreExtraOptions) then pgRestoreExtraOptions else [pgRestoreExtraOptions] } } },
      // List of custom options to pass to the `pg_restore` command. IMPORTANT: Use these options with caution and at
      // your own risk, as the operator does not validate their content. Be aware that certain options may conflict with the
      // operator's intended functionality or design.
      //
      // **Note:** This function appends passed data to existing values
      withPgRestoreExtraOptionsMixin(pgRestoreExtraOptions): { recovery+: { 'import'+: { pgRestoreExtraOptions+: if std.isArray(v=pgRestoreExtraOptions) then pgRestoreExtraOptions else [pgRestoreExtraOptions] } } },
      // List of SQL queries to be executed as a superuser in the application database right after is imported.
      // To be used with extreme care. Only available in microservice type.
      withPostImportApplicationSQL(postImportApplicationSQL): { recovery+: { 'import'+: { postImportApplicationSQL: if std.isArray(v=postImportApplicationSQL) then postImportApplicationSQL else [postImportApplicationSQL] } } },
      // List of SQL queries to be executed as a superuser in the application database right after is imported.
      // To be used with extreme care. Only available in microservice type.
      //
      // **Note:** This function appends passed data to existing values
      withPostImportApplicationSQLMixin(postImportApplicationSQL): { recovery+: { 'import'+: { postImportApplicationSQL+: if std.isArray(v=postImportApplicationSQL) then postImportApplicationSQL else [postImportApplicationSQL] } } },
      // Roles to import
      withRoles(roles): { recovery+: { 'import'+: { roles: if std.isArray(v=roles) then roles else [roles] } } },
      // Roles to import
      //
      // **Note:** This function appends passed data to existing values
      withRolesMixin(roles): { recovery+: { 'import'+: { roles+: if std.isArray(v=roles) then roles else [roles] } } },
      // When set to true, only the pre-data and post-data sections of pg_restore are invoked, avoiding data import.
      //
      // Default: `false`
      withSchemaOnly(schemaOnly): { recovery+: { 'import'+: { schemaOnly: schemaOnly } } },
      withSource(source): { recovery+: { 'import'+: { source: source } } },
      // **Note:** This function merges passed data with existing values
      withSourceMixin(source): { recovery+: { 'import'+: { source+: source } } },
      // One of `microservice` or `monolith.`
      // See: https://cloudnative-pg.io/documentation/current/database_import/#how-it-works
      //
      // Default: `"microservice"`
      withType(type): { recovery+: { 'import'+: { type: type } } },
    },
    objectStore: {
      // Whether to create the ObjectStore resource used by the `barman-cloud.cloudnative-pg.io` plugin for recovery. Its name comes from `recovery.pluginConfiguration.parameters.barmanObjectName`, defaulting to `<fullname>-recovery`. Set to `false` to recover from an ObjectStore managed outside of this chart (e.g. the source cluster's), leaving it untouched.
      //
      // Default: `true`
      withCreate(create): { recovery+: { objectStore+: { create: create } } },
    },
    // See https://cloudnative-pg.io/documentation/current/bootstrap/#bootstrap-from-a-live-cluster-pg_basebackup
    pgBaseBackup: {
      source: {
        passwordSecret: {
          // Whether to create a secret for the password
          //
          // Default: `false`
          withCreate(create): { recovery+: { pgBaseBackup+: { source+: { passwordSecret+: { create: create } } } } },
          // The key in the secret containing the password
          //
          // Default: `"password"`
          withKey(key): { recovery+: { pgBaseBackup+: { source+: { passwordSecret+: { key: key } } } } },
          // Name of the secret containing the password
          //
          // Default: `""`
          withName(name): { recovery+: { pgBaseBackup+: { source+: { passwordSecret+: { name: name } } } } },
          // The password value to use when creating the secret
          //
          // Default: `""`
          withValue(value): { recovery+: { pgBaseBackup+: { source+: { passwordSecret+: { value: value } } } } },
        },
        sslCertSecret: {
          // Default: `""`
          withKey(key): { recovery+: { pgBaseBackup+: { source+: { sslCertSecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { recovery+: { pgBaseBackup+: { source+: { sslCertSecret+: { name: name } } } } },
        },
        sslKeySecret: {
          // Default: `""`
          withKey(key): { recovery+: { pgBaseBackup+: { source+: { sslKeySecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { recovery+: { pgBaseBackup+: { source+: { sslKeySecret+: { name: name } } } } },
        },
        sslRootCertSecret: {
          // Default: `""`
          withKey(key): { recovery+: { pgBaseBackup+: { source+: { sslRootCertSecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { recovery+: { pgBaseBackup+: { source+: { sslRootCertSecret+: { name: name } } } } },
        },
        // Default: `"app"`
        withDatabase(database): { recovery+: { pgBaseBackup+: { source+: { database: database } } } },
        // Default: `""`
        withHost(host): { recovery+: { pgBaseBackup+: { source+: { host: host } } } },
        withPasswordSecret(passwordSecret): { recovery+: { pgBaseBackup+: { source+: { passwordSecret: passwordSecret } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordSecretMixin(passwordSecret): { recovery+: { pgBaseBackup+: { source+: { passwordSecret+: passwordSecret } } } },
        // Default: `5432`
        withPort(port): { recovery+: { pgBaseBackup+: { source+: { port: port } } } },
        withSslCertSecret(sslCertSecret): { recovery+: { pgBaseBackup+: { source+: { sslCertSecret: sslCertSecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslCertSecretMixin(sslCertSecret): { recovery+: { pgBaseBackup+: { source+: { sslCertSecret+: sslCertSecret } } } },
        withSslKeySecret(sslKeySecret): { recovery+: { pgBaseBackup+: { source+: { sslKeySecret: sslKeySecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslKeySecretMixin(sslKeySecret): { recovery+: { pgBaseBackup+: { source+: { sslKeySecret+: sslKeySecret } } } },
        // Default: `"verify-full"`
        withSslMode(sslMode): { recovery+: { pgBaseBackup+: { source+: { sslMode: sslMode } } } },
        withSslRootCertSecret(sslRootCertSecret): { recovery+: { pgBaseBackup+: { source+: { sslRootCertSecret: sslRootCertSecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslRootCertSecretMixin(sslRootCertSecret): { recovery+: { pgBaseBackup+: { source+: { sslRootCertSecret+: sslRootCertSecret } } } },
        // Default: `""`
        withUsername(username): { recovery+: { pgBaseBackup+: { source+: { username: username } } } },
      },
      // Name of the database used by the application. Default: `app`.
      //
      // Default: `"app"`
      withDatabase(database): { recovery+: { pgBaseBackup+: { database: database } } },
      // Name of the owner of the database in the instance to be used by applications. Defaults to the value of the `database` key.
      //
      // Default: `""`
      withOwner(owner): { recovery+: { pgBaseBackup+: { owner: owner } } },
      // Name of the kubernetes.io/basic-auth secret containing the initial credentials for the owner of the user database. If empty a new secret will be created from scratch.
      //
      // Default: `""`
      withSecretName(secretName): { recovery+: { pgBaseBackup+: { secretName: secretName } } },
      withSource(source): { recovery+: { pgBaseBackup+: { source: source } } },
      // **Note:** This function merges passed data with existing values
      withSourceMixin(source): { recovery+: { pgBaseBackup+: { source+: source } } },
    },
    // Point in time recovery target. Specify one of the following:
    pitrTarget: {
      // Time in RFC3339 format
      //
      // Default: `""`
      withTime(time): { recovery+: { pitrTarget+: { time: time } } },
    },
    s3: {
      // Default: `""`
      withAccessKey(accessKey): { recovery+: { s3+: { accessKey: accessKey } } },
      // Default: `""`
      withBucket(bucket): { recovery+: { s3+: { bucket: bucket } } },
      // Use the role based authentication without providing explicitly the keys
      //
      // Default: `false`
      withInheritFromIAMRole(inheritFromIAMRole): { recovery+: { s3+: { inheritFromIAMRole: inheritFromIAMRole } } },
      // Default: `"/"`
      withPath(path): { recovery+: { s3+: { path: path } } },
      // Default: `""`
      withRegion(region): { recovery+: { s3+: { region: region } } },
      // Default: `""`
      withSecretKey(secretKey): { recovery+: { s3+: { secretKey: secretKey } } },
    },
    secret: {
      // Whether to create a secret for the backup credentials
      //
      // Default: `true`
      withCreate(create): { recovery+: { secret+: { create: create } } },
      // Name of the backup credentials secret
      //
      // Default: `""`
      withName(name): { recovery+: { secret+: { name: name } } },
    },
    withAzure(azure): { recovery+: { azure: azure } },
    // **Note:** This function merges passed data with existing values
    withAzureMixin(azure): { recovery+: { azure+: azure } },
    // Backup Recovery Method
    //
    // Default: `""`
    withBackupName(backupName): { recovery+: { backupName: backupName } },
    // The original cluster name when used in backups. Also known as serverName.
    //
    // Default: `""`
    withClusterName(clusterName): { recovery+: { clusterName: clusterName } },
    // Name of the database used by the application. Default: `app`.
    //
    // Default: `"app"`
    withDatabase(database): { recovery+: { database: database } },
    // Overrides the provider specific default path.
    //
    // Default: `""`
    withDestinationPath(destinationPath): { recovery+: { destinationPath: destinationPath } },
    // Specifies a CA bundle to validate a privately signed certificate.
    withEndpointCA(endpointCA): { recovery+: { endpointCA: endpointCA } },
    // Specifies a CA bundle to validate a privately signed certificate.
    //
    // **Note:** This function merges passed data with existing values
    withEndpointCAMixin(endpointCA): { recovery+: { endpointCA+: endpointCA } },
    // Overrides the provider specific default endpoint.
    //
    // Default: `""`
    withEndpointURL(endpointURL): { recovery+: { endpointURL: endpointURL } },
    withGoogle(google): { recovery+: { google: google } },
    // **Note:** This function merges passed data with existing values
    withGoogleMixin(google): { recovery+: { google+: google } },
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-Import
    withImport(import_): { recovery+: { 'import': import_ } },
    // See: https://cloudnative-pg.io/documentation/current/cloudnative-pg.v1/#postgresql-cnpg-io-v1-Import
    //
    // **Note:** This function merges passed data with existing values
    withImportMixin(import_): { recovery+: { 'import'+: import_ } },
    // The configuration for the Barman Cloud Plugin sidecar that runs in the instance pods. See: https://cloudnative-pg.io/plugin-barman-cloud/docs/next/plugin-barman-cloud.v1/#instancesidecarconfiguration
    withInstanceSidecarConfiguration(instanceSidecarConfiguration): { recovery+: { instanceSidecarConfiguration: instanceSidecarConfiguration } },
    // The configuration for the Barman Cloud Plugin sidecar that runs in the instance pods. See: https://cloudnative-pg.io/plugin-barman-cloud/docs/next/plugin-barman-cloud.v1/#instancesidecarconfiguration
    //
    // **Note:** This function merges passed data with existing values
    withInstanceSidecarConfigurationMixin(instanceSidecarConfiguration): { recovery+: { instanceSidecarConfiguration+: instanceSidecarConfiguration } },
    // Available recovery methods:
    // * `backup` - Recovers a CNPG cluster from a CNPG backup (PITR supported) Needs to be on the same cluster in the same namespace.
    // * `plugin` - Recovers a CNPG cluster from a backup taken with a CloudNativePG plugin (e.g. barman-cloud).
    // * `object_store` - Recovers a CNPG cluster from a barman object store (PITR supported).
    // * `pg_basebackup` - Recovers a CNPG cluster viaa streaming replication protocol. Useful if you want to
    //        migrate databases to CloudNativePG, even from outside Kubernetes.
    // * `import` - Import one or more databases from an existing Postgres cluster.
    //
    // Default: `"backup"`
    withMethod(method): { recovery+: { method: method } },
    withObjectStore(objectStore): { recovery+: { objectStore: objectStore } },
    // **Note:** This function merges passed data with existing values
    withObjectStoreMixin(objectStore): { recovery+: { objectStore+: objectStore } },
    // Name of the owner of the database in the instance to be used by applications. Defaults to the value of the `database` key.
    //
    // Default: `""`
    withOwner(owner): { recovery+: { owner: owner } },
    // See https://cloudnative-pg.io/documentation/current/bootstrap/#bootstrap-from-a-live-cluster-pg_basebackup
    withPgBaseBackup(pgBaseBackup): { recovery+: { pgBaseBackup: pgBaseBackup } },
    // See https://cloudnative-pg.io/documentation/current/bootstrap/#bootstrap-from-a-live-cluster-pg_basebackup
    //
    // **Note:** This function merges passed data with existing values
    withPgBaseBackupMixin(pgBaseBackup): { recovery+: { pgBaseBackup+: pgBaseBackup } },
    // Point in time recovery target. Specify one of the following:
    withPitrTarget(pitrTarget): { recovery+: { pitrTarget: pitrTarget } },
    // Point in time recovery target. Specify one of the following:
    //
    // **Note:** This function merges passed data with existing values
    withPitrTargetMixin(pitrTarget): { recovery+: { pitrTarget+: pitrTarget } },
    withPluginConfiguration(pluginConfiguration): { recovery+: { pluginConfiguration: pluginConfiguration } },
    // **Note:** This function merges passed data with existing values
    withPluginConfigurationMixin(pluginConfiguration): { recovery+: { pluginConfiguration+: pluginConfiguration } },
    // One of `s3`, `azure` or `google`
    //
    // Default: `"s3"`
    withProvider(provider): { recovery+: { provider: provider } },
    withS3(s3): { recovery+: { s3: s3 } },
    // **Note:** This function merges passed data with existing values
    withS3Mixin(s3): { recovery+: { s3+: s3 } },
    withSecret(secret): { recovery+: { secret: secret } },
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { recovery+: { secret+: secret } },
  },
  replica: {
    bootstrap: {
      // Name of the database used by the application
      //
      // Default: `""`
      withDatabase(database): { replica+: { bootstrap+: { database: database } } },
      // Name of the owner of the database in the instance to be used by applications. Defaults to the value of the `database` key.
      //
      // Default: `""`
      withOwner(owner): { replica+: { bootstrap+: { owner: owner } } },
      // Name of the secret containing the initial credentials for the owner of the user database. If empty a new secret will be created from scratch
      //
      // Default: `""`
      withSecret(secret): { replica+: { bootstrap+: { secret: secret } } },
      // One of `object_store` or `pg_basebackup`. Method to use for bootstrap.
      //
      // Default: `""`
      withSource(source): { replica+: { bootstrap+: { source: source } } },
    },
    origin: {
      objectStore: {
        azure: {
          // Default: `""`
          withConnectionString(connectionString): { replica+: { origin+: { objectStore+: { azure+: { connectionString: connectionString } } } } },
          // Default: `""`
          withContainerName(containerName): { replica+: { origin+: { objectStore+: { azure+: { containerName: containerName } } } } },
          // Default: `false`
          withInheritFromAzureAD(inheritFromAzureAD): { replica+: { origin+: { objectStore+: { azure+: { inheritFromAzureAD: inheritFromAzureAD } } } } },
          // Default: `"/"`
          withPath(path): { replica+: { origin+: { objectStore+: { azure+: { path: path } } } } },
          // Default: `"blob"`
          withServiceName(serviceName): { replica+: { origin+: { objectStore+: { azure+: { serviceName: serviceName } } } } },
          // Default: `""`
          withStorageAccount(storageAccount): { replica+: { origin+: { objectStore+: { azure+: { storageAccount: storageAccount } } } } },
          // Default: `""`
          withStorageKey(storageKey): { replica+: { origin+: { objectStore+: { azure+: { storageKey: storageKey } } } } },
          // Default: `""`
          withStorageSasToken(storageSasToken): { replica+: { origin+: { objectStore+: { azure+: { storageSasToken: storageSasToken } } } } },
        },
        // Specifies a CA bundle to validate a privately signed certificate.
        endpointCA: {
          // Creates a secret with the given value if true, otherwise uses an existing secret.
          //
          // Default: `false`
          withCreate(create): { replica+: { origin+: { objectStore+: { endpointCA+: { create: create } } } } },
          // Default: `""`
          withKey(key): { replica+: { origin+: { objectStore+: { endpointCA+: { key: key } } } } },
          // Default: `""`
          withName(name): { replica+: { origin+: { objectStore+: { endpointCA+: { name: name } } } } },
          // Default: `""`
          withValue(value): { replica+: { origin+: { objectStore+: { endpointCA+: { value: value } } } } },
        },
        google: {
          // Default: `""`
          withApplicationCredentials(applicationCredentials): { replica+: { origin+: { objectStore+: { google+: { applicationCredentials: applicationCredentials } } } } },
          // Default: `""`
          withBucket(bucket): { replica+: { origin+: { objectStore+: { google+: { bucket: bucket } } } } },
          // Default: `false`
          withGkeEnvironment(gkeEnvironment): { replica+: { origin+: { objectStore+: { google+: { gkeEnvironment: gkeEnvironment } } } } },
          // Default: `"/"`
          withPath(path): { replica+: { origin+: { objectStore+: { google+: { path: path } } } } },
        },
        s3: {
          // Default: `""`
          withAccessKey(accessKey): { replica+: { origin+: { objectStore+: { s3+: { accessKey: accessKey } } } } },
          // Default: `""`
          withBucket(bucket): { replica+: { origin+: { objectStore+: { s3+: { bucket: bucket } } } } },
          // Use the role based authentication without providing explicitly the keys
          //
          // Default: `false`
          withInheritFromIAMRole(inheritFromIAMRole): { replica+: { origin+: { objectStore+: { s3+: { inheritFromIAMRole: inheritFromIAMRole } } } } },
          // Default: `"/"`
          withPath(path): { replica+: { origin+: { objectStore+: { s3+: { path: path } } } } },
          // Default: `""`
          withRegion(region): { replica+: { origin+: { objectStore+: { s3+: { region: region } } } } },
          // Default: `""`
          withSecretKey(secretKey): { replica+: { origin+: { objectStore+: { s3+: { secretKey: secretKey } } } } },
        },
        secret: {
          // Whether to create a secret for the backup credentials
          //
          // Default: `true`
          withCreate(create): { replica+: { origin+: { objectStore+: { secret+: { create: create } } } } },
          // Name of the backup credentials secret
          //
          // Default: `""`
          withName(name): { replica+: { origin+: { objectStore+: { secret+: { name: name } } } } },
        },
        withAzure(azure): { replica+: { origin+: { objectStore+: { azure: azure } } } },
        // **Note:** This function merges passed data with existing values
        withAzureMixin(azure): { replica+: { origin+: { objectStore+: { azure+: azure } } } },
        // The original cluster name when used in backups. Also known as serverName.
        //
        // Default: `""`
        withClusterName(clusterName): { replica+: { origin+: { objectStore+: { clusterName: clusterName } } } },
        // Overrides the provider specific default path.
        //
        // Default: `""`
        withDestinationPath(destinationPath): { replica+: { origin+: { objectStore+: { destinationPath: destinationPath } } } },
        // Specifies a CA bundle to validate a privately signed certificate.
        withEndpointCA(endpointCA): { replica+: { origin+: { objectStore+: { endpointCA: endpointCA } } } },
        // Specifies a CA bundle to validate a privately signed certificate.
        //
        // **Note:** This function merges passed data with existing values
        withEndpointCAMixin(endpointCA): { replica+: { origin+: { objectStore+: { endpointCA+: endpointCA } } } },
        withGoogle(google): { replica+: { origin+: { objectStore+: { google: google } } } },
        // **Note:** This function merges passed data with existing values
        withGoogleMixin(google): { replica+: { origin+: { objectStore+: { google+: google } } } },
        // One of `s3`, `azure` or `google`
        //
        // Default: `""`
        withProvider(provider): { replica+: { origin+: { objectStore+: { provider: provider } } } },
        withS3(s3): { replica+: { origin+: { objectStore+: { s3: s3 } } } },
        // **Note:** This function merges passed data with existing values
        withS3Mixin(s3): { replica+: { origin+: { objectStore+: { s3+: s3 } } } },
        withSecret(secret): { replica+: { origin+: { objectStore+: { secret: secret } } } },
        // **Note:** This function merges passed data with existing values
        withSecretMixin(secret): { replica+: { origin+: { objectStore+: { secret+: secret } } } },
      },
      pgBasebackup: {
        passwordSecret: {
          // Default: `""`
          withKey(key): { replica+: { origin+: { pg_basebackup+: { passwordSecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { replica+: { origin+: { pg_basebackup+: { passwordSecret+: { name: name } } } } },
        },
        sslCertSecret: {
          // Default: `""`
          withKey(key): { replica+: { origin+: { pg_basebackup+: { sslCertSecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { replica+: { origin+: { pg_basebackup+: { sslCertSecret+: { name: name } } } } },
        },
        sslKeySecret: {
          // Default: `""`
          withKey(key): { replica+: { origin+: { pg_basebackup+: { sslKeySecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { replica+: { origin+: { pg_basebackup+: { sslKeySecret+: { name: name } } } } },
        },
        sslRootCertSecret: {
          // Default: `""`
          withKey(key): { replica+: { origin+: { pg_basebackup+: { sslRootCertSecret+: { key: key } } } } },
          // Default: `""`
          withName(name): { replica+: { origin+: { pg_basebackup+: { sslRootCertSecret+: { name: name } } } } },
        },
        // Default: `""`
        withDatabase(database): { replica+: { origin+: { pg_basebackup+: { database: database } } } },
        // Default: `""`
        withHost(host): { replica+: { origin+: { pg_basebackup+: { host: host } } } },
        withPasswordSecret(passwordSecret): { replica+: { origin+: { pg_basebackup+: { passwordSecret: passwordSecret } } } },
        // **Note:** This function merges passed data with existing values
        withPasswordSecretMixin(passwordSecret): { replica+: { origin+: { pg_basebackup+: { passwordSecret+: passwordSecret } } } },
        // Default: `5432`
        withPort(port): { replica+: { origin+: { pg_basebackup+: { port: port } } } },
        withSslCertSecret(sslCertSecret): { replica+: { origin+: { pg_basebackup+: { sslCertSecret: sslCertSecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslCertSecretMixin(sslCertSecret): { replica+: { origin+: { pg_basebackup+: { sslCertSecret+: sslCertSecret } } } },
        withSslKeySecret(sslKeySecret): { replica+: { origin+: { pg_basebackup+: { sslKeySecret: sslKeySecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslKeySecretMixin(sslKeySecret): { replica+: { origin+: { pg_basebackup+: { sslKeySecret+: sslKeySecret } } } },
        // Default: `"verify-full"`
        withSslMode(sslMode): { replica+: { origin+: { pg_basebackup+: { sslMode: sslMode } } } },
        withSslRootCertSecret(sslRootCertSecret): { replica+: { origin+: { pg_basebackup+: { sslRootCertSecret: sslRootCertSecret } } } },
        // **Note:** This function merges passed data with existing values
        withSslRootCertSecretMixin(sslRootCertSecret): { replica+: { origin+: { pg_basebackup+: { sslRootCertSecret+: sslRootCertSecret } } } },
        // Default: `""`
        withUsername(username): { replica+: { origin+: { pg_basebackup+: { username: username } } } },
      },
      withObjectStore(objectStore): { replica+: { origin+: { objectStore: objectStore } } },
      // **Note:** This function merges passed data with existing values
      withObjectStoreMixin(objectStore): { replica+: { origin+: { objectStore+: objectStore } } },
      withPgBasebackup(pgBasebackup): { replica+: { origin+: { pg_basebackup: pgBasebackup } } },
      // **Note:** This function merges passed data with existing values
      withPgBasebackupMixin(pgBasebackup): { replica+: { origin+: { pg_basebackup+: pgBasebackup } } },
    },
    withBootstrap(bootstrap): { replica+: { bootstrap: bootstrap } },
    // **Note:** This function merges passed data with existing values
    withBootstrapMixin(bootstrap): { replica+: { bootstrap+: bootstrap } },
    // When replica mode is enabled, this parameter allows you to replay transactions only when the system time is at least the configured time past the commit time. This provides an opportunity to correct data loss errors. Note that when this parameter is set, a promotion token cannot be used.
    //
    // Default: `""`
    withMinApplyDelay(minApplyDelay): { replica+: { minApplyDelay: minApplyDelay } },
    withOrigin(origin): { replica+: { origin: origin } },
    // **Note:** This function merges passed data with existing values
    withOriginMixin(origin): { replica+: { origin+: origin } },
    // Primary defines which Cluster is defined to be the primary in the distributed PostgreSQL cluster, based on the topology specified in externalClusters
    //
    // Default: `""`
    withPrimary(primary): { replica+: { primary: primary } },
    // A demotion token generated by an external cluster used to check if the promotion requirements are met.
    //
    // Default: `""`
    withPromotionToken(promotionToken): { replica+: { promotionToken: promotionToken } },
    // Defines the name of this cluster. It is used to determine if this is a primary or a replica cluster, comparing it with primary. Leave empty by default.
    //
    // Default: `""`
    withSelf(self_): { replica+: { 'self': self_ } },
  },
  version: {
    // If using PostGIS, specify the version
    //
    // Default: `"3.4"`
    withPostgis(postgis): { version+: { postgis: postgis } },
    // PostgreSQL major version to use
    //
    // Default: `"16"`
    withPostgresql(postgresql): { version+: { postgresql: postgresql } },
    // If using TimescaleDB, specify the version
    //
    // Default: `"2.15"`
    withTimescaledb(timescaledb): { version+: { timescaledb: timescaledb } },
  },
  withBackups(backups): { backups: backups },
  // **Note:** This function merges passed data with existing values
  withBackupsMixin(backups): { backups+: backups },
  withCluster(cluster): { cluster: cluster },
  // **Note:** This function merges passed data with existing values
  withClusterMixin(cluster): { cluster+: cluster },
  // Database management configuration.
  withDatabases(databases): { databases: if std.isArray(v=databases) then databases else [databases] },
  // Database management configuration.
  //
  // **Note:** This function appends passed data to existing values
  withDatabasesMixin(databases): { databases+: if std.isArray(v=databases) then databases else [databases] },
  // Override the full name of the chart
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  // Global values are values that can be accessed from any chart or subchart by exactly the same name.
  withGlobal(global): { global: global },
  // Global values are values that can be accessed from any chart or subchart by exactly the same name.
  //
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  withImageCatalog(imageCatalog): { imageCatalog: imageCatalog },
  // **Note:** This function merges passed data with existing values
  withImageCatalogMixin(imageCatalog): { imageCatalog+: imageCatalog },
  // Cluster mode of operation. Available modes:
  // * `standalone` - default mode. Creates new or updates an existing CNPG cluster.
  // * `replica` - Creates a replica cluster from an existing CNPG cluster.
  // * `recovery` - Same as standalone but creates a cluster from a backup, object store or via pg_basebackup.
  //
  // Default: `"standalone"`
  withMode(mode): { mode: mode },
  // Override the name of the chart
  //
  // Default: `""`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Override the namespace of the chart
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  // List of PgBouncer poolers
  withPoolers(poolers): { poolers: if std.isArray(v=poolers) then poolers else [poolers] },
  // List of PgBouncer poolers
  //
  // **Note:** This function appends passed data to existing values
  withPoolersMixin(poolers): { poolers+: if std.isArray(v=poolers) then poolers else [poolers] },
  withRecovery(recovery): { recovery: recovery },
  // **Note:** This function merges passed data with existing values
  withRecoveryMixin(recovery): { recovery+: recovery },
  withReplica(replica): { replica: replica },
  // **Note:** This function merges passed data with existing values
  withReplicaMixin(replica): { replica+: replica },
  // Type of the CNPG database. Available types:
  // * `postgresql`
  // * `postgis`
  // * `timescaledb`
  //
  // Default: `"postgresql"`
  withType(type): { type: type },
  withVersion(version): { version: version },
  // **Note:** This function merges passed data with existing values
  withVersionMixin(version): { version+: version },
}
