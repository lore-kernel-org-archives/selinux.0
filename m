Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798056131;
	b=rGtIS6BQMnBe8ic0ueAUciF0wN5m8hGAP+Bd55SI89/PwPKUWASoMpN9JzL1UCep/930
	 8NPavp9GAcQrEnnqThJ0+wpOPPZpTX7rlc4a06wtKMjFjUBrMSA+n5o1MlBnQJcc+Y87L
	 DMJ8VXqeMqWygp8JGAGkBVj6Bin0cBzyfFwtMTtoGKFXzfB3gSMJpS/33ppdC9vDzI4hG
	 ESSZIdqp6lwOQHNqM4aoOn3z4ZgDSo9lkxKWE2IaTRnqFFtVXkmJwN8roh/IuOiD7l1mn
	 1IL5HfZjkmxH/vyVDjZ8hWzrqkVZbToZspqLvIr/0fJI7ZHLw/oLx54XLzvW2qZcu8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798056131;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=b5xM8RM4PJkJF7SdsFPsqnidxIrmuNr/hFMgt3oDhQM=;
	b=wKm1bCsLMMLkQIiu0ao+OQS0iG4aIkvbF1lbmyAWdjQAU4llRKrGCYmBDkeJhnwnoN9J
	 CX0d4wpFetpYidrPK9XB+xU9NvuJ2d4HZOuHb2Fjf4STGEjjVhiTtdHkezuvc1e9QfdY3
	 s340ezqSU8P9taWpuiH8Ks5/Aqdft89eKV8uhUf7KSMe+lT//BZ7c5KsB5KKUofkjbQUp
	 T8OOrFtYHjxkDix8QFblBfUmKfob1Lzh49lpyXZ3xe6WU/fdzLVJEE6HKva/NyepDEhBN
	 ReJVb42LZlpCLSrnhlZTD3KKlwtUCGon5zUQUDymZ5v00vZN1OWrHcccmCXys81I9Rg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBYL02Ca;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF6D7606A31F
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iBYL02Ca
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A1C81F000D9
	for <selinux@vger.kernel.org>; Wed, 23 Dec 2026 20:02:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798056130;
	bh=b5xM8RM4PJkJF7SdsFPsqnidxIrmuNr/hFMgt3oDhQM=;
	h=From:Subject:Reply-To:Cc:In-Reply-To:References:Date;
	b=iBYL02CayBmFIANksa4ET6Ox6h2qy54d/vRz3Naf0X/YNylcsoywbIkVFCxqLOsZ4
	 vFSJ4N9RApA6189pjk/D+zpTvb6Yc8Zow3qVpVsPlKWIOhdazGOqiU3f8NoIoTNgd8
	 xpXEXiKLc275x7utJxpl7Q5WJPnT36aY91Yi7Oak6lQC9xI7m3N64eOUiSUowL9QZJ
	 N2xbUae65AQTt7yY4peDDFmEv1275pgYhCF2UI37Km6oFx3mRtkbAmjgsvY6tO8tUU
	 H7oK0rxJ2mduxTlWnPWhq/IzTie++3RXoSPYs+1BPiRvqpGQefCTHNHc2NWgKnm6Kn
	 9+1pzh/iUOjRw==
Message-ID: <sashiko-outbox-286563@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH net-next 6/6] selftests: net: test host-wide TCP
 socket dumps
Reply-To: sashiko-reviews@lists.linux.dev
Cc: selinux@vger.kernel.org
In-Reply-To: <20261222200147.131735-7-dave.seddon.ca@gmail.com>
References: <20261222200147.131735-1-dave.seddon.ca@gmail.com>
 <20261222200147.131735-7-dave.seddon.ca@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 20:02:10 +0000

Thank you for your contribution! Sashiko AI review found 13 potential
issues to consider:
- [Medium] selftests: net: broken prerequisite skip detection in main()
  and test_sysctl()
- [Medium] selftests: net: test_parity() fails with ENOPROTOOPT without
  CONFIG_TCP_MD5SIG
- [Medium] selftests: net: test_private_netns_dies_mid_walk() skips
  after one req.step()
- [Medium] selftests: net: test_kernel_socket() completes dump before
  victim.delete()
- [Medium] selftests: net: test_many_namespaces() bypasses per-netns
  enumeration
- [Low] selftests: net: main() uses SystemExit and probes before
  ksft_run()
- [Low] selftests: net: STRESS env var treats 0 as true and mismatches
  commit message
- [Low] selftests: net: hand-rolled polling and exception checks
  duplicate lib.py
- [Low] selftests: net: test_sysctl() bypasses ctl_file_write() leaving
  sysctl at 0
- [Low] selftests: net: churn_worker() leaks netns and veth links on
  exception
- [Low] selftests: net: test_churn() leaks pipe FD and orphans child on
  error
- [Low] selftests: net: in_child() leaks pipe FDs and skips waitpid on
  error
- [Low] selftests: net: borrowed_socket() deadlocks in recv_fds() on
  child error
--

commit 203024e8bf701257ee93e42af7c648646355b64a
Author: Dave Seddon <dave.seddon.ca@gmail.com>

selftests: net: test host-wide TCP socket dumps

This commit adds a Python kselftest covering SOCK_DIAG_BY_FAMILY_ALL_NETNS,
including sysctl admission, authorization, parity with per-namespace dumps,
and concurrent namespace teardown.

> diff --git a/tools/testing/selftests/net/inet_diag_all_netns.py b/tools/t=
esting/selftests/net/inet_diag_all_netns.py
> new file mode 100755
> index 0000000000000..d69af415cbc58
> --- /dev/null
> +++ b/tools/testing/selftests/net/inet_diag_all_netns.py

[ ... ]

> +STRESS =3D bool(os.environ.get("INET_DIAG_ALL_NETNS_STRESS"))

[Severity: Low]
Will setting INET_DIAG_ALL_NETNS_STRESS=3D0 enable stress mode here?

Any non-empty string is truthy in Python, so "0" or "false" evaluates to
True instead of False; parsing it explicitly (like get_bool() in
lib/py/ksft.py) avoids running the long loops unexpectedly.

Also, the commit message states that INET_DIAG_ALL_NETNS_STRESS=3D1 lengthe=
ns
the last two tests, but test_kernel_socket() also uses STRESS to run 50
iterations instead of 5.

[ ... ]

> +    def wait_gone(self, comment):
> +        end =3D time.monotonic() + 10
> +        while not self.gone() and time.monotonic() < end:
> +            time.sleep(0.01)
> +        ksft_true(self.gone(), comment)

[Severity: Low]
Could Namespace.wait_gone() and poll_for() reuse ksft_busy_wait() from
lib.py instead of open-coding time.monotonic() polling loops?  Similarly,
the try/except OSError check in test_sysctl() duplicates ksft_raises().

[ ... ]

> +def in_child(func):
> +    """Run func() in a forked child and return its integer result."""
> +    rfd, wfd =3D os.pipe()
> +    pid =3D os.fork()
> +    if pid =3D=3D 0:
> +        try:
> +            os.write(wfd, struct.pack("=3Di", func()))
> +        except BaseException:
> +            traceback.print_exc()
> +        finally:
> +            os._exit(0)
> +    os.close(wfd)
> +    data =3D os.read(rfd, 4)
> +    os.close(rfd)
> +    os.waitpid(pid, 0)

[Severity: Low]
Can in_child() leak pipe file descriptors and leave the child unreaped on
error?

If os.fork() fails, rfd and wfd are never closed.  If os.read(rfd, 4) raises
(for example, KsftTerminate on SIGTERM when a child stalls), rfd leaks
across test cases and the child is neither terminated nor reaped with
os.waitpid().

[ ... ]

> +    ns =3D Namespace(conns=3D150, families=3D(V4,))
> +    with diag_socket() as sk:
> +        req =3D stalled_dump(sk)
> +        with open(SYSCTL, "w", encoding=3D"ascii") as f:
> +            f.write("0")
> +        ksft_eq(dump_errno(), errno.EACCES, "new dump after disable")
> +
> +        def reader():
> +            drop_privileges()
> +            req.finish()
> +            return len(req.rows)
> +        ksft_true(in_child(reader) >=3D len(ns.local(V4)),
> +                  "admitted dump completes after disable and setuid")
> +    with open(SYSCTL, "w", encoding=3D"ascii") as f:
> +        f.write("1")

[Severity: Low]
Can this leave net.core.sock_diag_all_netns stuck at 0 if the host already
had it enabled?

ksft_eq() records a failure without raising, and enable() calls
ctl_file_write(SYSCTL, "1"), which registers no defer() restore when the
sysctl is already 1.  Writing "0" directly without ctl_file_write() or
try/finally leaves the host sysctl at 0 if an exception occurs before the
final write of "1" (and when it started at 0, that final write of "1" is
immediately reverted by ksft_flush_defer()).  Using ctl_file_write(SYSCTL,
"0") handles restoration in both cases.

[ ... ]

> +    def borrowed_socket():
> +        # Opened without privilege, used by root: the opener's creds cou=
nt.
> +        ours, theirs =3D socket.socketpair(socket.AF_UNIX, socket.SOCK_D=
GRAM)
> +        pid =3D os.fork()
> +        if pid =3D=3D 0:
> +            try:
> +                drop_privileges()
> +                with diag_socket() as sk:
> +                    socket.send_fds(theirs, [b"fd"], [sk.fileno()])
> +            finally:
> +                os._exit(0)
> +        _, fds, _, _ =3D socket.recv_fds(ours, 8, 1)
> +        os.waitpid(pid, 0)
> +        with socket.socket(fileno=3Dfds[0]) as sk:

[Severity: Low]
Can borrowed_socket() hang indefinitely in recv_fds() if the grandchild
exits before sending the descriptor?

If drop_privileges() or diag_socket() fails in the grandchild, os._exit(0)
runs without calling send_fds().  Because theirs stays open in the parent,
ours has no timeout, and AF_UNIX SOCK_DGRAM does not signal EOF on peer
close, recv_fds() blocks forever and hangs the outer in_child() read until
the runner times out.  Using SOCK_SEQPACKET (closing theirs in the parent)
or setting a timeout, closing ours/theirs, and wrapping waitpid() in
try/finally would avoid the hang and descriptor leak.

[ ... ]

> +        md5.setsockopt(socket.IPPROTO_TCP, TCP_MD5SIG, addr +
> +                       struct.pack("=3DBBHi", 0, 0, len(key), 0) +
> +                       key.ljust(80, b"\0"))
> +        local =3D dump(command=3DLOCAL)
> +        ksft_true(any(A_MD5 in row[2] for row in local), "MD5 fixture")

[Severity: Medium]
Does this fail test_parity() with ENOPROTOOPT on kernels built without
CONFIG_TCP_MD5SIG?

CONFIG_TCP_MD5SIG defaults to n, and do_tcp_setsockopt() returns
-ENOPROTOOPT when it is disabled.  Catching OSError(errno.ENOPROTOOPT) and
skipping only the MD5 fixture check would let the rest of test_parity() run
on such kernels.

[ ... ]

> +    # Its namespace can go away while a dump is in flight.
> +    for _ in range(50 if STRESS else 5):
> +        victim =3D Namespace(conns=3D0)
> +        with diag_socket() as sk:
> +            req =3D Dump(sk, **query)
> +            victim.delete()
> +            req.finish()

[Severity: Medium]
Does Dump(sk, **query) finish walking lhash2 before victim.delete() runs?

sk.send() triggers __netlink_dump_start() -> netlink_dump(sk, true)
synchronously before Dump() returns.  Because query asks only for LISTEN
sockets on RDS_TCP_PORT, inet_diag_dump_start() leaves cb_data->net_limit
at 0 and the few matching listeners fit in the first skb, setting
cb_data->shared_done =3D true.  When req.finish() runs after victim.delete(=
),
the kernel only emits NLMSG_DONE without touching any sockets or namespaces,
so the intended teardown race is never exercised.

[ ... ]

> +    with diag_socket() as sk:
> +        req =3D stalled_dump(sk, states=3D1 << ESTABLISHED)
> +        req.step()
> +        seen =3D len(by_cookie(req.rows).get(first.cookie, []))
> +        if not 0 < seen < total:
> +            raise KsftSkipEx(f"dump did not stop inside the table: {seen=
}")

[Severity: Medium]
Will this falsely skip on hosts that already have ESTABLISHED IPv4 sockets?

tcp_diag_dump_all_netns() walks the entire shared ehash table before
visiting any private ehash table.  On a host with roughly 11 or more
pre-existing ESTABLISHED IPv4 connections, the first datagram contains only
shared-table sockets, so a single req.step() leaves seen at 0 and skips the
test instead of stepping until first.cookie appears.

[ ... ]

> +def test_many_namespaces():
> +    """Enumerating many namespaces without private tables stays cheap."""
> +    enable()
> +    count =3D 2000 if STRESS else 200
> +    spaces =3D [Namespace(conns=3D0, families=3D(V4,)) for _ in range(co=
unt)]
> +    began =3D time.monotonic()
> +    got =3D by_cookie(dump(states=3D1 << LISTEN))

[Severity: Medium]
Does states=3D1 << LISTEN bypass per-namespace enumeration completely?

inet_diag_dump_start() only sets cb_data->net_limit when req->idiag_states
includes a bit outside TCPF_LISTEN | TCPF_BOUND_INACTIVE:

net/ipv4/inet_diag.c:inet_diag_dump_start() {
	...
	if (req->idiag_states & ~(TCPF_LISTEN | TCPF_BOUND_INACTIVE))
		cb_data->net_limit =3D ns_tree_last_id(&net_ns_tree);
	...
}

With net_limit left at 0, tcp_diag_dump_all_netns() never enters the
get_net_ns_after() loop, so this scalability test passes without ever
walking the namespaces.  Including a state such as 1 << ESTABLISHED would
actually exercise the namespace walk.

[ ... ]

> +def churn_worker(rounds):
> +    """Create and destroy namespaces that hold TIME_WAIT and request soc=
kets."""
> +    Namespace.count +=3D 10000   # names the parent will not reuse
> +    for i in range(rounds):
> +        ns =3D Namespace(private=3Dbool(i % 2), conns=3D4, families=3D(V=
4,))
> +        make_timewait(ns)
> +        make_request(ns)
> +        # FIN, not reset: leave more TIME_WAIT sockets for netns exit to=
 purge.
> +        for sk in ns.socks:
> +            sk.close()
> +        ns.socks =3D []
> +        ns.unlink()
> +    return 0

[Severity: Low]
Can churn_worker() leak persistent network namespaces and host veth links
if an iteration raises?

Namespace.__init__() creates the netns and veth pair and relies on
defer(self.delete) for cleanup, but test_churn() exits the child via
os._exit(status), which skips deferred callbacks.  If Namespace.__init__(),
make_timewait(), or make_request() raises before ns.unlink(), the
bind-mounted netns and host veth interface remain leaked on the host.

> +def test_churn():
> +    """Dumps stay safe and complete while namespaces come and go."""
> +    enable()
> +    Namespace(conns=3D150, families=3D(V4,))
> +    rounds =3D 128 if STRESS else 24
> +    rfd, wfd =3D os.pipe()
> +    pid =3D os.fork()
> +    if pid =3D=3D 0:
> +        status =3D 1
> +        try:
> +            status =3D churn_worker(rounds)
> +        finally:
> +            os.write(wfd, b"x")
> +            os._exit(status)
> +    os.close(wfd)
> +    os.set_blocking(rfd, False)
> +    dumps =3D 0
> +    while True:
> +        for family, states in ((V4, 0xffffffff), (V6, 0xffffffff),
> +                               (V4, (1 << TIME_WAIT) | (1 << SYN_RECV))):
> +            rows =3D dump(family=3Dfamily, states=3Dstates)
> +            ksft_true(all(row[0] for row in rows), "every record is tagg=
ed")
> +            dumps +=3D 1
> +        with contextlib.suppress(BlockingIOError):
> +            os.read(rfd, 1)
> +            break
> +    os.close(rfd)
> +    _, status =3D os.waitpid(pid, 0)

[Severity: Low]
Can test_churn() leak pipe file descriptors and orphan churn_worker() on
error?

rfd and wfd are not closed if os.fork() fails, and the dump loop has no
try/finally to close rfd and terminate/reap the child if dump() raises or
SIGTERM arrives.  An orphaned child keeps holding inherited copies of the
parent Namespace's sockets and continues toggling tcp_child_ehash_entries
and creating namespaces while teardown runs.

[ ... ]

> +def main():
> +    if os.geteuid() !=3D 0:
> +        raise SystemExit("this test must run as root")
> +    _, hard =3D resource.getrlimit(resource.RLIMIT_NOFILE)
> +    resource.setrlimit(resource.RLIMIT_NOFILE, (hard, hard))

[Severity: Low]
Should main() skip via the kselftest harness instead of raising SystemExit
and probing before ksft_run()?

Raising SystemExit when non-root exits with status 1 and no TAP output
rather than reporting a skip, and aborts -h/-l invocations by unprivileged
users because ksft_run() parses CLI flags only once entered.  Similarly,
replacing cases with [test_unsupported] before ksft_run() hides the real
test names from -l on unsupported kernels.

[ ... ]

> +    if not os.path.exists(SYSCTL) and dump_errno(states=3D0):
> +        def test_unsupported():
> +            raise KsftSkipEx("kernel lacks SOCK_DIAG_BY_FAMILY_ALL_NETNS=
")
> +        cases =3D [test_unsupported]
> +    ksft_run(cases)

[Severity: Medium]
Does gating the skip check on not os.path.exists(SYSCTL) miss missing
CONFIG_INET_DIAG and misreport non-init netns?

/proc/sys/net/core/sock_diag_all_netns is registered whenever
CONFIG_SYSCTL=3Dy, regardless of CONFIG_INET_DIAG.  On a kernel with
CONFIG_SYSCTL=3Dy and CONFIG_INET_DIAG=3Dn, os.path.exists(SYSCTL) is True,=
 so
all tests run and fail with ENOENT instead of skipping.  Conversely, in a
child netns where SYSCTL is hidden, sock_diag_all_netns_check() returns
-EPERM and this reports "kernel lacks SOCK_DIAG_BY_FAMILY_ALL_NETNS"
instead of noting that init_net is required.

Also, the missing-sysctl branch in test_sysctl() asserts
dump_errno(states=3D0) =3D=3D 0 ("capability-only admission without sysctl"=
),
which contradicts commit "net: add a host sysctl for host-wide socket
diagnostics", where CONFIG_SYSCTL=3Dn keeps the switch off and returns
-EACCES.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261222200147.1317=
35-1-dave.seddon.ca@gmail.com?part=3D6
