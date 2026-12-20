import 'package:flutter/material.dart';
import 'package:zi_core/zi_core_io.dart';
import 'package:zi_core_store/zi_core_store.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});

  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  String _status = 'Ready';
  bool _biometricAvailable = false;
  bool _biometricEnrolled = false;

  @override
  void initState() {
    super.initState();
    _refreshBiometricStatus();
  }

  Future<void> _refreshBiometricStatus() async {
    final available = await ZiStore.auth.biometric.isAvailable();
    final enrolled = await ZiStore.auth.biometric.hasEnrolledBiometrics();
    if (!mounted) return;
    setState(() {
      _biometricAvailable = available;
      _biometricEnrolled = enrolled;
    });
  }

  Future<void> _snack(String msg) async {
    if (!mounted) return;
    setState(() => _status = msg);
    ZiLogger.log('Last snack AuthScreen: $_status');
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(msg),
          duration: const Duration(milliseconds: 1000),
        ),
      );
  }

  void _dumpStateToLog() {
    final auth = ZiStore.auth;
    final user = auth.currentUser;
    final account = auth.google.account;

    ZiLogger.log('=== AuthScreen State Dump ===');
    ZiLogger.log('status: $_status');
    ZiLogger.log('initialized: ${auth.isInitialized}');
    ZiLogger.log('isSignedIn: ${auth.isSignedIn}');
    ZiLogger.log('google.initialized: ${auth.google.isInitialized}');
    ZiLogger.log('google.hasLiveAccount: ${auth.google.hasLiveAccount}');
    ZiLogger.log('google.account.id: ${account?.id ?? 'null'}');
    ZiLogger.log('google.account.email: ${account?.email ?? 'null'}');
    ZiLogger.log('user.id: ${user?.id ?? 'null'}');
    ZiLogger.log('user.email: ${user?.email ?? 'null'}');
    ZiLogger.log('user.displayName: ${user?.displayName ?? 'null'}');
    ZiLogger.log('user.photoUrl: ${user?.photoUrl ?? 'null'}');
    ZiLogger.log('biometric.available: $_biometricAvailable');
    ZiLogger.log('biometric.enrolled: $_biometricEnrolled');
    ZiLogger.log('config.enabled: ${auth.config.enabled}');
    ZiLogger.log(
      'config.enableGoogleSignIn: ${auth.config.enableGoogleSignIn}',
    );
    ZiLogger.log('config.enableBiometric: ${auth.config.enableBiometric}');
    ZiLogger.log('=============================');

    _snack('Logged auth state to terminal');
  }

  @override
  Widget build(BuildContext context) {
    final user = ZiStore.auth.currentUser;

    return Scaffold(
      appBar: ZiAppBarB(
        title: 'Auth',
        actions: [
          IconButton(
            icon: const Icon(Icons.terminal),
            tooltip: 'Dump auth state to log',
            onPressed: _dumpStateToLog,
          ),
        ],
      ),
      body: ListView(
        children: [
          _Section(
            title: 'Status',
            icon: Icons.info_outline,
            children: [
              _Row('initialized', '${ZiStore.auth.isInitialized}'),
              _Row('isSignedIn', '${ZiStore.auth.isSignedIn}'),
              _Row(
                'google.initialized',
                '${ZiStore.auth.google.isInitialized}',
              ),
              _Row(
                'google.hasLiveAccount',
                '${ZiStore.auth.google.hasLiveAccount}',
              ),
            ],
          ),

          _Section(
            title: 'Current user',
            icon: Icons.person,
            children: [
              if (user == null)
                const Padding(
                  padding: EdgeInsets.all(8),
                  child: Text(
                    'Not signed in',
                    style: TextStyle(fontStyle: FontStyle.italic),
                  ),
                )
              else ...[
                _Row('id', user.id),
                _Row('email', user.email),
                _Row('displayName', user.displayName ?? '—'),
                _Row('photoUrl', user.photoUrl ?? '—'),
                if (user.photoUrl != null) ...[
                  const SizedBox(height: 8),
                  CircleAvatar(
                    radius: 40,
                    backgroundImage: NetworkImage(user.photoUrl!),
                  ),
                ],
              ],
            ],
          ),

          _Section(
            title: 'Google Sign-In',
            icon: Icons.login,
            children: [
              _Action(
                icon: Icons.login,
                label: 'Sign in with Google',
                onTap: () async {
                  ZiLogger.log('AuthScreen: Google signIn started');
                  final u = await ZiStore.auth.google.signIn();
                  ZiLogger.log(
                    'AuthScreen: Google signIn result -> ${u?.email ?? 'null'}',
                  );
                  await _snack(
                    u == null ? 'Cancelled' : 'Signed in: ${u.email}',
                  );
                  setState(() {});
                },
              ),
              _Action(
                icon: Icons.flash_on,
                label: 'Sign in silently',
                onTap: () async {
                  ZiLogger.log('AuthScreen: Google signInSilently started');
                  final u = await ZiStore.auth.google.signInSilently();
                  ZiLogger.log(
                    'AuthScreen: Google signInSilently result -> ${u?.email ?? 'null'}',
                  );
                  await _snack(
                    u == null ? 'No silent session' : 'Restored: ${u.email}',
                  );
                  setState(() {});
                },
              ),
              _Action(
                icon: Icons.logout,
                label: 'Sign out',
                onTap: () async {
                  ZiLogger.log('AuthScreen: Google signOut started');
                  await ZiStore.auth.google.signOut();
                  ZiLogger.log('AuthScreen: Google signOut completed');
                  await _snack('Signed out');
                  setState(() {});
                },
              ),
            ],
          ),

          _Section(
            title: 'Biometrics (local_auth)',
            icon: Icons.fingerprint,
            children: [
              _Row('available', '$_biometricAvailable'),
              _Row('enrolled', '$_biometricEnrolled'),
              _Action(
                icon: Icons.fingerprint,
                label: 'Authenticate',
                onTap: () async {
                  ZiLogger.log('AuthScreen: biometric authenticate started');
                  final ok = await ZiStore.auth.biometric.authenticate(
                    reason: 'Confirm identity to continue',
                  );
                  ZiLogger.log(
                    'AuthScreen: biometric authenticate result -> $ok',
                  );
                  await _snack(ok ? 'Authenticated ✅' : 'Failed / cancelled');
                },
              ),
              _Action(
                icon: Icons.refresh,
                label: 'Refresh availability',
                onTap: () async {
                  ZiLogger.log('AuthScreen: refreshing biometric availability');
                  await _refreshBiometricStatus();
                  ZiLogger.log(
                    'AuthScreen: biometric available=$_biometricAvailable, enrolled=$_biometricEnrolled',
                  );
                  await _snack('Refreshed');
                },
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(12),
            child: Text(
              'Last: $_status',
              style: const TextStyle(fontStyle: FontStyle.italic),
            ),
          ),
        ],
      ),
    );
  }
}

class _Section extends StatelessWidget {
  final String title;
  final IconData icon;
  final List<Widget> children;

  const _Section({
    required this.title,
    required this.icon,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      child: ExpansionTile(
        initiallyExpanded: true,
        leading: Icon(icon),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
        children: children,
      ),
    );
  }
}

class _Row extends StatelessWidget {
  final String label;
  final String value;
  const _Row(this.label, this.value);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Row(
        children: [
          Expanded(
            child: Text(label, style: const TextStyle(color: Colors.grey)),
          ),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.right,
              style: const TextStyle(
                fontFamily: 'monospace',
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  final Future<void> Function() onTap;

  const _Action({required this.icon, required this.label, required this.onTap});

  @override
  Widget build(BuildContext context) {
    ZiLogger.log('AuthScreen._Action.build: $label');
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: OutlinedButton.icon(
        icon: Icon(icon),
        label: Text(label),
        onPressed: onTap,
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(40)),
      ),
    );
  }
}
