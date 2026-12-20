---
model: gpt-6.3-astra
last-updated: 20-12-2026
user: Varun
---

# T3 Code remote setup review · 20 December 2026

**20:33 IST · Fedora’s migration passed. Windows still needs a sign-in test.** Android screenshots confirmed both hosts using Tailscale HTTPS. On Windows, both editor routes worked with VS Code already open. A sign-in shortcut now requests minimized startup. If you fully quit VS Code, reopen it before using T3 locally.

**Final connectivity check** · Fedora’s private HTTPS endpoint returned HTTP 200 and the Windows machine link was reachable.

**Fedora recheck** · The service is active, the standard desktop profile has its built-in server disabled, and the menu launcher has no custom home override. [Windows editor evidence](#vs-code) · [Session 12](#twelve-setup-threads)

**Desktop simplification** · Fedora adopted the standard home. Windows is in trial. Both desktops and running servers use [v0.1.17](https://github.com/pingdotgg/t3code/releases/tag/v0.1.17).

[Open checks](#open-checks) · [Android](#android) · [Reboots](#reboots) · [Desktop](#desktop) · [Missing threads](#missing-threads) · [Open With](#open-with) · [VS Code](#vs-code) · [Remote task failures](#remote-task-failures) · [Session index](#session-index)

## Open checks

| Untested case | How to check | Expected result |
|---|---|---|
| Windows startup | At the next normal sign-in, open T3 from Start | VS Code starts minimized and both editor routes work |
| Desktop sign-in | Follow a browser redirect with T3 closed on each machine | Fedora offers one handler and Windows opens the same profile as Start |
| Android fallback | During a planned test with alternate access, temporarily disconnect phone Tailscale, then reconnect | Both hosts switch to Connect and return to HTTPS |
| Updates | Compare launch paths and verify pre-login access after an update | Both services stay available independently of the desktop |

**Follow-up** · Varun added the Android route, reports no repeat keyring warning and accepts the Windows battery settings for now. Fedora’s standalone desktop environment is disabled in settings.

**Rechecked at 19:23 IST** · Fedora’s service is active, the standalone desktop environment is disabled, and GNOME reports one handler per T3 URL scheme. The Fedora agent can reach Windows. Reverse access and editor tests below come from the follow-up sessions.

**Checked again around 18:40 IST** · Fedora’s user service was active and enabled, login lingering was on, and the private HTTPS endpoint returned HTTP 200. Fedora’s desktop and service ID files matched. The Windows T3 link answered thread reads. These checks do not show which route Android is using or how a running desktop app handles a click.

## Android

**Confirmed at 19:33 IST.** Four screenshots show Android 2.6.2 (866), one pinned and enabled entry per host, Tailscale HTTPS first and marked In use on both, and T3 Connect second. PR routing is off on both. Both servers showed an approved Android device and recent Android sessions. Fedora’s two session records do not establish a duplicate environment.

**Still untested.** Fallback to Connect and independent authentication during a Connect outage are separate checks. A direct network route can still depend on Connect for sign-in. See [route behavior](https://github.com/pingdotgg/t3code/blob/v0.1.17/docs/user/remote-access.md#reach-one-machine-several-ways).

**What went wrong.** Fedora’s route was reported missing later at 16:43 IST. The server still responded then and during this review. Varun has since added the route. The later screenshot confirms the restored route is in use.

**If it disappears again.** On Android, open Settings → fedora and check the routes for the entry with your projects. If absent, add the private HTTPS URL shown by `tailscale serve status`. If prompted, generate a fresh QR on Fedora with `~/.t3/bin/t3 pair --tailscale`. Keep T3 Connect available. If Windows disappears only when a Fedora project is selected, try **No project**. Project filtering was suspected, never confirmed.

Sources · [Session 2](#twelve-setup-threads) · [Session 3](#twelve-setup-threads) · [Session 5](#twelve-setup-threads) · [Session 1](#twelve-setup-threads)

## Reboots

| Host | What went wrong | Evidence of recovery |
|---|---|---|
| Windows | The initial setup started after login. Pre-login scheduling needed approval and account credentials. On the first reboot, the PIN was entered before T3 was reachable, making that test inconclusive. | On the repeat test, boot was at 12:10:57, T3 started at 12:12:02 and Connect answered at 12:12:17. **80 seconds**, still at the PIN screen. |
| Fedora | The service waited for the existing desktop server to release its data directory. | After reboot, T3 was reachable in **21 seconds** at the login screen. Android connected directly. A future LUKS unlock prompt could still require someone at the machine. |

**If access is slow after boot**, allow three minutes before signing in on Windows and compare Task Scheduler history with T3 readiness. On Fedora, check `journalctl --user -u t3code.service -b` and `tailscale serve status`. The two times above are individual observations with different readiness checks.

**Power settings changed twice.** Windows was set to stay awake with the lid closed on AC and sleep when closed on battery. The disk-test session later changed battery *idle* sleep from three minutes to Never. Varun chose to keep the current settings for now.

**DNS side issue.** Fedora’s Wi-Fi profile used ISP DNS despite NextDNS running. The session verified encrypted DNS, caching and ad blocking after correction. It found no evidence that DNS explained the sustained slow download.

Sources · [Session 1](#twelve-setup-threads) · [Session 3](#twelve-setup-threads) · [Session 13](#eight-related-sessions)

## Desktop

**Fedora** now uses `~/.t3` for the service and desktop. Local environment is disabled, so the desktop leaves server ownership to the background service. Varun verified both thread lists and local and SSH editor routing. The application launcher and URL helper no longer override the home.

**Windows** displayed both thread lists in the standard profile. The Start shortcut was later observed pointing directly to the native executable. The cause of the shortcut change is unknown. The successful editor retry used the earlier profile, so keep both profiles until a fresh Start launch passes. See [Windows editor tests](#vs-code).

**History and rollback.** The “T3 home unavailable” error came from two servers contending for the same home. Earlier workarounds used separate desktop homes at `~/.local/share/t3code-desktop` and `%LOCALAPPDATA%\T3Code-Desktop`. Keep those profiles for rollback. The migration did not copy environment IDs or move project files.

**If it recurs**, open [the local service](http://127.0.0.1:3773/) on the affected machine and compare the projects with the desktop. Check the launcher’s home before changing any data. Identify the service by its projects, since the order of entries can change.

## Missing threads

**Why a reachable machine was absent from the sidebar.** Linked machines let agents access another host. The desktop also needs that host under **Environments** to show its threads. Both desktops now show both hosts. The Windows thread [Session 17](#eight-related-sessions) appeared under Practice on Fedora after connecting the environment. Seeing the same threads does not establish automatic project file synchronization.

**Access and maintenance.** Both agent links worked during the audit. Permissions are directional. Review each link and its expiry separately. After T3 updates, check the desktop launchers if the home error returns. Update survival has not been tested.

Sources · [Session 9](#twelve-setup-threads) · [Session 10](#twelve-setup-threads)

## Open With

**A second, unrelated duplicate.** The empty Fedora environment was disabled earlier. The later GNOME chooser showed two launchers for one T3 installation because both registered the same URL scheme. A user-level exclusion in mimeapps.list kept both launchers intact. The original settings were backed up before the change.

**Recheck** · `gio mime x-scheme-handler/t3code` reports only `com.t3tools.T3Code.desktop`. The development scheme still uses `t3_code_beta.desktop`. The browser redirect has yet to be observed after the change.

Source · [Session 11](#twelve-setup-threads)

## VS Code

**Why Windows prompted again.** T3 compares the desktop and service environment IDs to identify local folders. The later Windows desktop profile lacked its ID, so the earlier correction did not cover that profile. The follow-up restored the ID. Fedora’s ID already matched.

| Desktop → project | Evidence |
|---|---|
| Fedora → Fedora | Local routing and editor launch passed. |
| Windows → Windows | Warm retry passed. Cold launch opened VS Code invisibly in Session 0 during the trial. |
| Fedora → Windows | Varun confirmed the Windows codebase opened over Remote SSH. |
| Windows → Fedora | Passed again at 19:51 after the hidden elevated VS Code instance was cleared. |

Windows gained the Remote SSH extension and a dedicated passphrase-protected key loaded by its SSH agent. Fedora reused its existing key. Both directions passed passwordless login checks. T3 approvals and remote-path prompts remain separate from SSH authentication.
**Windows workaround.** The service started an elevated editor in noninteractive Session 0. The subsequent Remote SSH launch encountered that hidden instance. After clearing it and opening VS Code in the signed-in session, both routes worked through the earlier profile. The new per-user shortcut requests minimized startup at sign-in. It cannot restart VS Code after a full quit. To undo automatic startup, open `shell:startup` and remove only `Visual Studio Code (Minimized).lnk`.

Follow-up · [Session 10](#twelve-setup-threads)

**Separate Fedora keyring warning.** The session found an unlocked keyring and set `password-store` to `gnome-libsecret` in argv.json. I confirmed the setting remains present. Varun reports the warning has not returned. Treat as resolved unless it recurs.

Sources · [Session 7](#twelve-setup-threads) · [Session 8](#twelve-setup-threads)

## Remote task failures

At 19:48 and 19:52 IST, Fedora could read the Windows disk-test thread but new result requests hit a Codex usage limit. The reported reset was 21:40 IST. A failed agent run did not establish that the Windows service was offline or that the disk test had stopped. Check the provider error before changing network settings. The ping reply alone does not identify the route.

**Follow-up by 20:21 IST** · The Fedora session retrieved the completed SMART test over SSH and reported a successful filesystem repair. The original Windows agent run still showed a failure. The task was completed through SSH while the agent run remained blocked. No network repair was required.

Sources · [Session 19](#eight-related-sessions) · [Session 20](#eight-related-sessions)

## Session index

The final pass covered 56 T3 records updated on 20 December through 20:33 IST, including 40 on Fedora and 16 on Windows. The index includes 12 setup threads and 8 supporting sessions. All 20 thread links matched records on the expected host. This public copy uses session numbers in place of private links. This review itself and unrelated work are excluded. Times are thread creation times in IST. Supporting sessions show reachability or provide context for configuration changes. Unrelated cleanup and project work are excluded.

### Twelve setup threads

| IST | Host | Thread | Where to look |
|---|---|---|---|
| 11:39 | Windows | 1. Remove Fedora from WSL | Power, scheduled task, two reboots and the missing Windows project selector. |
| 11:48 | Windows | 2. Tailscale for Android and multiple T3 Code devices | Serve approval, pairing and route screenshot. |
| 12:16 | Fedora | 3. How are we connected via this fedora to android? | Android pairing, DNS and the reboot test. |
| 13:10 | Windows | 4. T3 home unavailable error | Windows desktop shortcut, pairing and link direction. |
| 16:43 | Fedora | 5. Fedora Missing Tailscale Route | Later report of a missing Android route. |
| 16:46 | Fedora | 6. Resolve T3 Home Unavailable Error | Fedora home conflict and the two project lists. |
| 18:27 | Fedora | 7. VS Code remote open prompt | Environment ID backups and fixes on both machines. |
| 18:35 | Fedora | 8. VS Code keyring warning | Fedora credential store warning. |
| 18:42 | Fedora | 9. T3 home unavailable error | Windows launcher repair, reverse link and expiry. |
| 18:58 | Fedora | 10. Fix local and Remote SSH routing in T3 Code for VS Code | Editor tests, SSH keys and both sidebars. |
| 19:20 | Fedora | 11. Investigate and safely remove Fedora’s duplicate T3 Code Open With entry | GNOME URL handler fix and rollback. |
| 19:25 | Fedora | 12. T3 Code multi-device audit · Fedora, Windows and Android | Android screenshots, desktop migration, Windows Session 0 and sign-in workaround. |

### Eight related sessions

The SSH follow-ups show another way work continued when a session hit a usage limit. Neither SSH nor a ping response proves which T3 route was active.

| IST | Host | Thread | Relevance |
|---|---|---|---|
| 13:39 | Windows | 13. External HDD health check | Later change to Windows battery sleep during disk testing. |
| 16:10 | Fedora | 14. Resume Referenced Session | SSH continuation after a usage limit. |
| 18:10 | Fedora | 15. Hello ping test | Basic reply only. The route and target were unspecified. |
| 18:19 | Fedora | 16. Continue the disk check over SSH | Second SSH continuation from Fedora. |
| 19:08 | Windows | 17. Repo assessment | Windows thread used to verify Fedora’s sidebar. |
| 19:46 | Fedora | 18. Ping test | A reply was received. The route was unspecified. |
| 19:48 | Fedora | 19. Thread status check | Windows thread retry reached a Codex usage limit. |
| 19:52 | Fedora | 20. Testing thread still running | Codex limit blocked the retry. SSH later retrieved the result and the repair succeeded. |

## What I need from you

At your next normal Windows sign-in, check whether VS Code starts minimized. Launch T3 from Start and try one Windows folder and one Fedora folder. No forced reboot is needed.

## What next

Keep the rollback profiles through the next update and reboot. Review both agent links and Tailscale device keys before they expire.
