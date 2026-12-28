Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492112;
	b=PXPjvy7Z+Yb/IfW28/lzp2N/dsY1wFrdC81qAFsVyybRt4EoU5t9Sl8GLB8+ibRuoeqv
	 PD3hGsm5AVZSnuwHtUCZYNxXE8owHjNcbh0Nj4eIRZ/Fk/TTZxiIw0++D1UESnXMPSNQx
	 GyiuH4hsDI6YD3zTuE9D1BqWjoFYJqPyCpRWklZqyzPdc7ma4lPUKi/gbfnFyAki7p1zq
	 nUZ/l6oL20irka77nDOWD7Pz1YC6WRKVaXSs5QOGo8/XnNkt30THltqd8cLbGZLQ7lh+z
	 yILBA7xxXUSy1VwsjxJ4upA4s56YhD+ylqSzqN9GT9FYli/ldq5srZyY3VKfqON3ROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492112;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=B2QWOHj+U/1yTJd8H5FbdIHH6ytYYpWWgkBKJ46CNUc=;
	b=2GtqEfXHliUiXKkZh6qVwHt4i4EE4dVh9RjQ8W/Ii5TcFY5GSXxqXReP39us3S9k/Yj8
	 G6/4ailfZ9TjbllGwSiLtyQrpXZWnqzdpPNsj6TFY1IilyXLXaDJWTX49hKWJfKVRekiz
	 Vuthj0rSTC0w7JSIpr3kaC+BeOcPTjHShvmYsRO8d6fgY3YiR8Gow4eoYGY0fjvjiNLyV
	 ANes2/WPIv5WkVPQzEq3xsoIX0DMvAKc+/sddCLPUiJJm3ISXpwHpMlZDIw3o9Jr4Q7E8
	 Tiy3ICjDzvJvR41OP92Kg/Q+btx3Jfh19PZd3Zdm0lJLstOiNhmkXwtSsQVX+uI/CKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQjpYyPD;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32FBD606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32FBD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uQjpYyPD
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94c71ef500aso457382785a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492111; x=1799096911; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B2QWOHj+U/1yTJd8H5FbdIHH6ytYYpWWgkBKJ46CNUc=;
        b=uQjpYyPDII3bDVFRh+LNIdqcQ1snuClhfjc/oUyDwqgb9nfXIO7RbebspkLgToDSgg
         p356MrnocmHyQoASeqRBka22K5MjuGWwoYSTW3p1wp85sAtngn0YxKnOs9RJyCZf0MS8
         MsmvnoRX8ZSd7aTWB4l9+9gPTujAALvRLjcPXkTsupgKZaNjdbRZXlIUq8GA+FM1vVzk
         +KyiIEC191MoD6GwANlefTYH4rjdFMppyF58N+a3XUC13qo8RYQNh3PjdDG1UN5wJsEh
         Js0Z6aichigFLPQY8Pmit2ih0HyzGXt7oqFWbQD2rvGFp73UpzbKWxXVPOITlGCTt2ZJ
         koRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492111; x=1799096911;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=B2QWOHj+U/1yTJd8H5FbdIHH6ytYYpWWgkBKJ46CNUc=;
        b=HbZf9uO910Gvh9mSkpJzcaDy+oK2qHEZ4ORMG1l+Tj9ZcoNk87kk2U0WSdO6jqIXBZ
         1nf9Z+93Dbw0805G3Yqp4RkEFxUkjkFgC/rYVKsxkhYMyv4xmsh71h94cilGYPAmeQtH
         oFZ3Rao1uJXtyET3pCmlQvCvrqDDbmnZ5c9CVKlFSHlLK61ShfK16lYfd/U/48/k1CpE
         8pI9kYUZAwMymFvooLnO7cQ3IvNHjL3i4kxb7adgFEqIf5wWH7M8XJT9fKhqPzJ5ZfMd
         SCZo3SCNquTxW5FSQJReKI6B57goEUbF9SCEEbZnTNQ9YjsJ3hlklmzQanXAsFv135sy
         SaNA==
X-Gm-Message-State: AB4q+uFBHzd1A2OEODpjpoMLmgY4QfhG6fjmZ2gPb4hJ4qZlVxOcI7/K
	0bJp7Snlt+LFAX7yFMaq2qRwE9bhvMf8A18ReWifLyVr+PKXW2HB951KWoJqJXZU
X-Gm-Gg: AZFdTZdb5n0xYpaSJ+xWZF5yDjwyIBlATW3C+LXR39+Vc8C3k3cMRCvsRwgQx9vUY/I
	SHqBlHckfM82GvfexENZzdIzxeQeJ9+qpeIPHywmFeR7aah1K4ZOo/W3XCrc0+o3BFpKEPHBILI
	mvmGxoe7egTFKLtYsNxpV61gVIKVygSe/g9MIY7RmlJpVB/194ZDKXPi3MRmHqJeFE7iaic65hG
	GbwVXSYFnAXEtN2PufpJNTeC2UOgFBI6//gZgmd+tm8yEESQlIxMGmN+0+M+Q0GhpfmAbpOLSAT
	qoBrLJm3358frKYgSur69ANkmfjIJC0Nk5WXW7MkRM2A+fcLvb/UT6Fz5BC0QsfWLTSJ6THDlkm
	nN7YwGbAt3VvoA7Ne6iME/39tLn+bw1SsT1qo91Ws8PheNbmPZBgmcqwdvha4p/S3+w61V7HBeY
	V8Mc7MuffB+lszy9UI/t+dFebbNYqBnNtvLZqwqmzRx7cgTXbFF6XdVaUDfD04C6O5AfMC/L354
	3xx+e58Yh7g6utpVzaV0Lkw4QEX738+Vmz91RecShLO+B7sED/TW2CfHO9EF1weLvi7bliRP7s2
	PO+l5EqOlvDDGHyz6JjTpgLFBpufiqLJZiVY8sS82m89zaqLL5dH6U/x5WDFNY5W5044yZpPJqA
	ukvNTp0dT/Bm5hPoranN4PYCjwFLBQfjVTfY1bsReZvYFBgx8E+4E7j68KRU7o6GtAhTBWrfC16
	0+p8C2JCTaJBPXcfjuTKBoR4m/AkIqNMrxrWpwR7sGnMUoy1BIhOnMrsIvVhnZxaP1bRmfsqPsr
	hAduVwOxcjI0JJQiQ==
X-Received: by 2002:a05:620a:1a11:b0:94a:b1f1:15c4 with SMTP id af79cd13be357-9562e0f19cfmr3869008385a.47.1798492110844;
        Mon, 28 Dec 2026 13:08:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 135/423] libselinux: process pending status events in avc_netlink_acquire_fd()
Date: Mon, 28 Dec 2026 16:01:26 -0500
Message-ID: <20261228210648.3758819-135-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

An object manager that handles the SELinux events in its main loop calls
avc_open() and then avc_netlink_acquire_fd(), as dbus-daemon and the X
server do. A setenforce or a policy load between the last look at the
status page and the second call is never processed:

    avc_open(NULL, 0);
    /* setenforce 1 */
    fd = avc_netlink_acquire_fd();
    avc_has_perm(...);  /* allowed, as in permissive mode */

After a missed setenforce 1 the AVC stays permissive until the mode
changes again. After a missed policy load it keeps its cached decisions
until the next policy load or switch to enforcing mode, and
SELINUX_CB_POLICYLOAD is not called.

Since the AVC follows the kernel status page, avc_open() does not open
the netlink socket any more. avc_netlink_acquire_fd() usually creates
it, and a netlink socket only receives what is sent after it was bound.
The call also sets avc_app_main_loop, which stops avc_has_perm() from
reading the status page. An event before that is on neither channel.
The same holds for a socket that the application opens itself with
avc_netlink_open() after the event.

Let the first avc_netlink_acquire_fd() for each socket call
selinux_status_updated() if the AVC is running, as a permission check
would have done. This happens after the socket is bound, and after
avc_app_main_loop is set, so that a callback for the event can use the
AVC. Later calls for the same socket only return the descriptor, as
before: what has happened since is on the socket. Without an AVC the
status page is left alone, since the application may follow it itself.

The callbacks for such an event run inside avc_netlink_acquire_fd()
now. A callback for an event must not make this call for a new socket,
since selinux_status_updated() cannot be entered twice. Document both
in avc_netlink_loop(3).

Not changed: the kernel sends the netlink message before it updates the
status page. An event whose message was sent before the socket was
bound, and which reaches the page only after it was read here, is still
lost. An event that is on the page and on the new socket is processed
twice.

Reference: ANT-2026-9NTGKV0G
Fixes: 05bdc03130d7 ("libselinux: use kernel status page by default")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/avc_netlink_loop.3       |  12 +
 libselinux/src/avc_internal.c                |  14 +
 libselinux/tests/.gitignore                  |   1 +
 libselinux/tests/Makefile                    |   7 +-
 libselinux/tests/test_avc_netlink_handover.c | 330 +++++++++++++++++++
 5 files changed, 363 insertions(+), 1 deletion(-)
 create mode 100644 libselinux/tests/test_avc_netlink_handover.c

diff --git a/libselinux/man/man3/avc_netlink_loop.3 b/libselinux/man/man3/avc_netlink_loop.3
index 41928be64683..6c1065c57b71 100644
--- a/libselinux/man/man3/avc_netlink_loop.3
+++ b/libselinux/man/man3/avc_netlink_loop.3
@@ -59,6 +59,11 @@ If no such socket descriptor exists,
 will first call
 .BR avc_netlink_open (3)
 and then return the resulting fd.
+A netlink socket delivers only the events sent after it was opened.
+Therefore, when the userspace AVC is running, the first call of
+.BR avc_netlink_acquire_fd ()
+for a given socket processes the events pending on the kernel status page.
+Callbacks for policyload and enforcing changes will be called for them.
 
 .BR avc_netlink_release_fd ()
 returns control of the netlink socket to the userspace AVC, re-enabling
@@ -96,6 +101,13 @@ the application is responsible for draining the socket from a single
 thread (or under its own lock), and should not mix direct netlink
 draining with concurrent calls to
 .BR selinux_status_updated (3).
+
+Since
+.BR avc_netlink_acquire_fd ()
+can itself process events, through
+.BR selinux_status_updated (3),
+do not call it from a callback that the userspace AVC invokes for
+such an event.
 .
 .SH "AUTHOR"
 Originally KaiGai Kohei. Updated by Mike Palmiotto <mike.palmiotto@crunchydata.com>
diff --git a/libselinux/src/avc_internal.c b/libselinux/src/avc_internal.c
index 2cacb5fb7223..5d785e23f3f1 100644
--- a/libselinux/src/avc_internal.c
+++ b/libselinux/src/avc_internal.c
@@ -98,12 +98,15 @@ int avc_process_policyload(uint32_t seqno)
 
 /* netlink socket code */
 static int fd = -1;
+/* the status page has been processed since the socket was bound */
+static int fd_caught_up;
 
 int avc_netlink_open(int blocking)
 {
 	int len, rc = 0;
 	struct sockaddr_nl addr;
 
+	fd_caught_up = 0;
 	fd = socket(PF_NETLINK, SOCK_RAW | SOCK_CLOEXEC, NETLINK_SELINUX);
 	if (fd < 0) {
 		rc = fd;
@@ -337,6 +340,17 @@ int avc_netlink_acquire_fd(void)
 
 	avc_app_main_loop = 1;
 
+	/*
+	 * avc_has_perm() leaves the status page alone from here on, and a
+	 * socket has no event from before it was bound. Process once for
+	 * each socket what the page reports, or an event in between is lost.
+	 */
+	if (!fd_caught_up) {
+		fd_caught_up = 1;
+		if (avc_running && !avc_using_threads)
+			(void)selinux_status_updated();
+	}
+
 	return fd;
 }
 
diff --git a/libselinux/tests/.gitignore b/libselinux/tests/.gitignore
index 463e671ab724..e9ab6804f144 100644
--- a/libselinux/tests/.gitignore
+++ b/libselinux/tests/.gitignore
@@ -41,6 +41,7 @@ test-restorecon-digest
 /test-mutex-init-missing
 /test-restorecon-relabeled
 /test-literal-duplicates
+/test-avc-netlink-handover
 /test-digest-none
 /test-digest-rule-order
 /test-restorecon-foreign-proc
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 11df1a4104f8..442ff5d12bfc 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -26,7 +26,7 @@ test: test-context-level
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-label-cmp test-literal-order test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled test-literal-duplicates
+test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-label-cmp test-literal-order test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled test-literal-duplicates test-avc-netlink-handover
 	./test-restorecon-digest
 	./test-restorecon-stale-digest
 	./test-restorecon-errors
@@ -71,6 +71,7 @@ test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-r
 	./test-mutex-init-missing
 	./test-restorecon-relabeled
 	./test-literal-duplicates ../utils/sefcontext_compile
+	./test-avc-netlink-handover
 	./test-digest-none
 	./test-digest-rule-order
 	./test-restorecon-foreign-proc
@@ -111,6 +112,7 @@ clean:
 	rm -f test-mutex-init-missing
 	rm -f test-restorecon-relabeled
 	rm -f test-literal-duplicates
+	rm -f test-avc-netlink-handover
 	rm -f test-digest-none
 	rm -f test-digest-rule-order
 	rm -f test-restorecon-foreign-proc
@@ -241,6 +243,9 @@ test-restorecon-relabeled: test_restorecon_relabeled.c ../src/libselinux.a
 test-literal-duplicates: test_literal_duplicates.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
+test-avc-netlink-handover: test_avc_netlink_handover.c ../src/libselinux.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=socket,--wrap=bind,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
+
 test: test-digest-none
 test-digest-none: test_digest_none.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_avc_netlink_handover.c b/libselinux/tests/test_avc_netlink_handover.c
new file mode 100644
index 000000000000..038b99e7f29a
--- /dev/null
+++ b/libselinux/tests/test_avc_netlink_handover.c
@@ -0,0 +1,330 @@
+/*
+ * As long as avc_netlink_acquire_fd() has not been called, avc_has_perm()
+ * follows the kernel through the status page. From that call on the
+ * application does it, with the events it reads from a netlink socket. The
+ * socket is silent about every event older than itself, and such an event
+ * must survive the change from the one channel to the other.
+ */
+#define _GNU_SOURCE
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdbool.h>
+#include <stdint.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <sys/socket.h>
+#include <unistd.h>
+
+#include <selinux/selinux.h>
+#include <selinux/avc.h>
+
+/* the policy of this test has one class with one permission */
+#define TCLASS 1
+#define PERM 1U
+
+/* The state that the kernel enforces. */
+static int kernel_enforcing;
+static access_vector_t kernel_allows;
+static uint32_t kernel_seqno = 1;
+
+/* The state that the kernel shows, laid out as struct selinux_status_t. */
+static struct {
+	uint32_t version;
+	uint32_t sequence;
+	uint32_t enforcing;
+	uint32_t policyload;
+	uint32_t deny_unknown;
+} page = { .version = 1 };
+
+static char selinuxfs[] = "/tmp/selinux-avc-netlink-handover-XXXXXX";
+static char path[sizeof(selinuxfs) + sizeof("/enforce")];
+static int page_fd = -1;
+
+static security_id_t subject, object;
+static unsigned queries, mode_reports, policy_reports, resets;
+static int mode_reported = -1, policy_reported = -1;
+static int denied_in_callback = -1;
+static bool avc_started;
+
+int __real_socket(int family, int type, int protocol);
+int __real_bind(int sock, const struct sockaddr *name, socklen_t namelen);
+
+int __wrap_socket(int family, int type, int protocol);
+int __wrap_bind(int sock, const struct sockaddr *name, socklen_t namelen);
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd);
+
+/*
+ * Stand in for NETLINK_SELINUX with a datagram socket that stays empty:
+ * every event of this test precedes the socket.
+ */
+int __wrap_socket(int family, int type, int protocol)
+{
+	if (family != AF_NETLINK)
+		return __real_socket(family, type, protocol);
+	return __real_socket(AF_UNIX, SOCK_DGRAM | (type & SOCK_CLOEXEC), 0);
+}
+
+int __wrap_bind(int sock, const struct sockaddr *name, socklen_t namelen)
+{
+	if (name->sa_family != AF_NETLINK)
+		return __real_bind(sock, name, namelen);
+	return 0;
+}
+
+/* An access query gets the answer of the policy enforced right now. */
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd)
+{
+	(void)scon;
+	(void)tcon;
+	(void)requested;
+	assert(tclass == TCLASS);
+
+	queries++;
+	avd->allowed = kernel_allows;
+	avd->decided = ~0U;
+	avd->auditallow = 0;
+	avd->auditdeny = ~0U;
+	avd->seqno = kernel_seqno;
+	avd->flags = 0;
+	return 0;
+}
+
+static bool denied(void)
+{
+	struct av_decision avd;
+
+	errno = 0;
+	if (!avc_has_perm_noaudit(subject, object, TCLASS, PERM, NULL, &avd))
+		return false;
+	assert(errno == EACCES);
+	return true;
+}
+
+static int mode_changed(int enforcing)
+{
+	mode_reports++;
+	mode_reported = enforcing;
+	/* the callback may use the AVC, which is in the new mode by now */
+	if (avc_started)
+		denied_in_callback = denied();
+	return 0;
+}
+
+static int policy_loaded(int seqno)
+{
+	policy_reports++;
+	policy_reported = seqno;
+	return 0;
+}
+
+/* A flush of the cache: an event justifies it, the call by itself not. */
+static int cache_reset(uint32_t event, security_id_t ssid, security_id_t tsid,
+		       security_class_t tclass, access_vector_t perms,
+		       access_vector_t *out_retained)
+{
+	(void)ssid;
+	(void)tsid;
+	(void)tclass;
+	(void)perms;
+	(void)out_retained;
+	assert(event == AVC_CALLBACK_RESET);
+	resets++;
+	return 0;
+}
+
+/* The library has no reason to log an error anywhere in this test. */
+static int __attribute__((format(printf, 2, 3)))
+log_no_error(int type, const char *fmt, ...)
+{
+	(void)fmt;
+	assert(type != SELINUX_ERROR);
+	return 0;
+}
+
+static const char *selinuxfs_file(const char *name)
+{
+	snprintf(path, sizeof(path), "%s/%s", selinuxfs, name);
+	return path;
+}
+
+/* What the kernel does last for each event. */
+static void update_page(void)
+{
+	page.sequence += 2;
+	page.enforcing = kernel_enforcing;
+	page.policyload = kernel_seqno;
+	assert(pwrite(page_fd, &page, sizeof(page), 0) ==
+	       (ssize_t)sizeof(page));
+}
+
+static void switch_mode(int enforcing)
+{
+	const char *name = selinuxfs_file("enforce");
+	int fd = open(name, O_WRONLY | O_CREAT | O_TRUNC | O_CLOEXEC, 0600);
+
+	assert(fd >= 0);
+	assert(write(fd, enforcing ? "1" : "0", 1) == 1);
+	assert(close(fd) == 0);
+	kernel_enforcing = enforcing;
+	update_page();
+}
+
+static void load_policy(access_vector_t allows)
+{
+	kernel_allows = allows;
+	kernel_seqno++;
+	update_page();
+}
+
+/* Set up an AVC whose cache holds one grant of the permission. */
+static void start(int enforcing, const struct selinux_opt *opt)
+{
+	switch_mode(enforcing);
+	load_policy(enforcing ? PERM : 0);
+
+	assert(avc_open(opt, opt ? 1 : 0) == 0);
+	avc_started = true;
+	assert(avc_context_to_sid_raw("u:r:subject_t", &subject) == 0);
+	assert(avc_context_to_sid_raw("u:r:object_t", &object) == 0);
+	assert(!denied());
+	assert(avc_add_callback(cache_reset, AVC_CALLBACK_RESET, SECSID_WILD,
+				SECSID_WILD, 0, 0) == 0);
+
+	mode_reports = policy_reports = resets = 0;
+	mode_reported = policy_reported = denied_in_callback = -1;
+}
+
+static void stop(void)
+{
+	avc_netlink_release_fd();
+	avc_netlink_close();
+	avc_destroy();
+	avc_started = false;
+}
+
+int main(void)
+{
+	struct selinux_opt keep_permissive = { AVC_OPT_SETENFORCE, NULL };
+	union selinux_callback cb;
+	long pagesize = sysconf(_SC_PAGESIZE);
+	const char *name;
+	unsigned before;
+	int fd;
+
+	/* turn a deadlock into a failure */
+	alarm(30);
+
+	cb.func_policyload = policy_loaded;
+	selinux_set_callback(SELINUX_CB_POLICYLOAD, cb);
+	cb.func_setenforce = mode_changed;
+	selinux_set_callback(SELINUX_CB_SETENFORCE, cb);
+	cb.func_log = log_no_error;
+	selinux_set_callback(SELINUX_CB_LOG, cb);
+
+	/* a private selinuxfs: just the two files that the library reads */
+	assert(pagesize > 0);
+	assert(mkdtemp(selinuxfs));
+	name = selinuxfs_file("status");
+	page_fd = open(name, O_RDWR | O_CREAT | O_EXCL | O_CLOEXEC, 0600);
+	assert(page_fd >= 0);
+	assert(ftruncate(page_fd, pagesize) == 0);
+	set_selinuxmnt(selinuxfs);
+
+	/* without an event there is no report and the cache survives */
+	start(1, NULL);
+	assert(avc_netlink_acquire_fd() >= 0);
+	assert(mode_reports == 0 && policy_reports == 0 && resets == 0);
+	before = queries;
+	assert(!denied());
+	assert(queries == before);
+	stop();
+
+	/* setenforce 1 comes first, then the call that opens the socket */
+	start(0, NULL);
+	switch_mode(1);
+	fd = avc_netlink_acquire_fd();
+	assert(fd >= 0);
+	assert(mode_reports == 1 && mode_reported == 1);
+	assert(denied_in_callback == 1);
+	assert(denied());
+
+	/* calling again yields the same socket and repeats none of it */
+	before = queries;
+	assert(avc_netlink_acquire_fd() == fd);
+	assert(denied());
+	assert(queries == before);
+	assert(mode_reports == 1 && policy_reports == 0 && resets == 1);
+	stop();
+
+	/* a policy load revokes the permission first, then the call */
+	start(1, NULL);
+	load_policy(0);
+	assert(avc_netlink_acquire_fd() >= 0);
+	assert(policy_reports == 1 && policy_reported == (int)kernel_seqno);
+	assert(mode_reports == 0 && resets == 1);
+	assert(denied());
+	stop();
+
+	/* the application opens the socket itself, when the event is past */
+	start(0, NULL);
+	switch_mode(1);
+	assert(avc_netlink_open(0) == 0);
+	assert(avc_netlink_acquire_fd() >= 0);
+	assert(mode_reports == 1 && mode_reported == 1);
+	assert(denied());
+	stop();
+
+	/* a first socket is closed before the event, a second one follows */
+	start(0, NULL);
+	assert(avc_netlink_acquire_fd() >= 0);
+	avc_netlink_close();
+	switch_mode(1);
+	assert(avc_netlink_acquire_fd() >= 0);
+	assert(mode_reports == 1 && mode_reported == 1);
+	assert(denied());
+	stop();
+
+	/* likewise, with the second socket opened by the application */
+	start(0, NULL);
+	assert(avc_netlink_acquire_fd() >= 0);
+	avc_netlink_close();
+	switch_mode(1);
+	assert(avc_netlink_open(0) == 0);
+	assert(avc_netlink_acquire_fd() >= 0);
+	assert(mode_reports == 1 && mode_reported == 1);
+	assert(denied());
+	stop();
+
+	/* a mode fixed by the application is reported but not replaced */
+	start(0, &keep_permissive);
+	switch_mode(1);
+	assert(avc_netlink_acquire_fd() >= 0);
+	assert(mode_reports == 1 && mode_reported == 1 && resets == 0);
+	assert(!denied());
+	stop();
+
+	/* without an AVC the status page is left for the application */
+	switch_mode(0);
+	assert(selinux_status_open(0) == 0);
+	switch_mode(1);
+	assert(avc_netlink_acquire_fd() >= 0);
+	assert(selinux_status_updated() == 1);
+	avc_netlink_release_fd();
+	avc_netlink_close();
+	selinux_status_close();
+
+	close(page_fd);
+	assert(unlink(selinuxfs_file("enforce")) == 0);
+	assert(unlink(selinuxfs_file("status")) == 0);
+	assert(rmdir(selinuxfs) == 0);
+	puts("AVC netlink handover: events before the socket passed");
+	return 0;
+}
-- 
2.56.1

