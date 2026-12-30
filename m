Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798660236;
	b=NyE6r113tYQJWStRcahGAxhhnYqU3RbNaliW1F+H/BktEB6/DttHsIB6NuLYy7FjLySe
	 OAykLaplCT2XEHSKglrHpve2UMc4Y7J4DXQW8MdUkI+7MZOM4q6rDRZxzHeRK0pS7Hk3Q
	 sLvYnQcbniA0F65owdJ/2lAdqtvm58BNkKif9o1Ph+28T2zJGscRcAN5r/7+AI4GbIpik
	 77fQj+OuepQmTzLUEFs95gtRO3vhWdACNbH/o45Ism70fHyGBPes0tPii17k9m9SotYJa
	 ZXOdxLejgXi7FUWDsUOIciJZZBI+n6j13JxyT8UzIsnQGRu6CrGymJPoaNCNITyiBIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798660236;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jRGz9xHs+SGH1dSFK6WJSossGu3MVY5qPcUsTF7v9vg=;
	b=QvF8wowvL5rqQeJBcu3lf9tHu4V8w5oZCybWIm9PGotTYw11mm2BsUlbYF0flq620upz
	 mFFsUyf6jS32fD36EhOa/SAkA2r+99UQUbuEbT1zw5DLWKuCfWP4N6Kvz2pjzRNcqbU9g
	 3ESf0k9qdvFO+1FsikDd1MACFaGmbqEvxYRjTFT7drClDvLnHGoi3VMKzOg956cJL1IfT
	 J6HKCnY6IXNlHD7sKvSEUoF9oDXCCZYuO2FF0WD0Q/3GQoaTG+pyRMbuLapExwHZPf6A6
	 2Ef3KRMdSbBjGGNztGPZk6e0Z9vZmrAV8jWDJF+tyYkYMpZlP+widuoX+lWr5ePSfPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5C6XLBs;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B325606A683
	for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 19:50:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B325606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y5C6XLBs
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-5623b93f4bdso37133051cf.1
        for <selinux@vger.kernel.org>; Wed, 30 Dec 2026 11:50:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798660235; x=1799265035; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jRGz9xHs+SGH1dSFK6WJSossGu3MVY5qPcUsTF7v9vg=;
        b=Y5C6XLBsaIDj2INLiGEVd21BuQk0bROkfRB+jDIvXpzpqpiQKoqDZ10Zq8aaz4Uf+p
         mOgYePb1PTpSBLa5ntUAqt0H1KUvXlfRhAEUuQ8kw3gZ7DTtBTYD9lmFDugtRlWhUwfe
         gzAPt9pdlufMH0743pDnQDJzr9GpyI7YSB0aw2NiZnDN+WpTOhuiZqndVdD2JJUrAAQO
         TcB9h1UChs7pbHN2hVXDRo9zj+99085VdIUDnjzAiIQahPviu6Eoo477ZuLacw8yApmh
         /9agiq/my6Z6QKbeO1IyzWRCqZ937VjpESliBOHR1rvC3gTF1Eg47aUMxOB48v0R5ySm
         yB2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798660235; x=1799265035;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jRGz9xHs+SGH1dSFK6WJSossGu3MVY5qPcUsTF7v9vg=;
        b=0Ej3YCibgm02l+4cCZ0JYjyhE5kBuKTw8/Cc3jiHTpWVuI9enzh5DTWd6OgkADI66W
         SAd6wWzY3RgGVtRABcl9RG21GiGV2V1NkzOo6UStqEi+AA7/iz0MuUKPMstlsO8X5lED
         D65LHD5rtw/dU7UppT/fJcgyvaUWwnEk10f9f1fpKfNntSBMAtlerh2EQctYEJP39MbH
         C14RPwbmrj8WejLAFIoGpQHBxtFcAnLgbXmfgenW9PXpNA8vRYTusiQQHDQllNCufwHw
         p4CVg0xMzyEEQubP59YCJMh3x4MgwHJLuU/fIcIE/zXCCFzuJjTWjlEZF+iizpteJ2er
         1t6g==
X-Gm-Message-State: AB4q+uH0qa6ZeO82etqMd1ky8RdqRhH8UDo3c0fuMrzCBV3Idu7CMINJ
	E37YRl3DPWiozkSec9dVhI9cdog4bHaphA7Pl3jjLJ9HYxWAJgQHyO4uiQPeuiwQ
X-Gm-Gg: AZFdTZeMxfpiFqnAFmt7KpX6229d90yrlJk8jSXSFGwvtmORfllVf2+LOu9QNlDRwWb
	abwbwviy6MQOUX1GXTurheo+WfwJRhV4+eioDjiYmONUvEOEk3cexoFwRAl4WO0Dpj2h3LGw+J5
	g+G7cjsO4OXNe7wFKYVppQAUeOWX1tnXJ/IqBGKkX3k3wdZP50NhOqxvF+sOM2M2/jvgUQ/mZqi
	8vLd/4x9IDI6s2BGP4uKEj5a10ktpuxtH7nYprHxw/rQapm6KYf/lBoi/zIQvtYZ955SGFsDqpb
	fGJsqP0MldNvKzbspccA+z6CT17nWbh2jJ0Zlczz6dxbYchb/EQVMeoOt3/EBuhYysshEiIeQ5Z
	ae/xfosHjdn5epUuhLpxbCC5949uOEPtidKERDRnSGapyyKN8YMODMn2nUpAwala4rVRq7NAy4K
	n/froD+dKo4hTXI3zugTD4C5HKnt4DeNugthDn1YJxcQhwo1GjR0zJmovA34HzKmYjn2RKnahoc
	gVlJxgmzYf3dGMUp38DyffsNJhJfcNTuT2tUHQL0eQ6gywFk799WNR3e/5AEjDOjHvADMaJSo+h
	hLkT5TOl0z3Ciwh5+MdwcG5I3dLnh3c9ETL5o2sOaETxvC0iZ0tdWgHU5wkRFjwJXdC1HYny52u
	vSkwvzrdRj5rJNUGlGby+jicLEWKGxSCVsX2JhNCUb3LRrRM9FJMLK4xl6MIEhMY1XkE1/9Dm9i
	cW+tjYXdRUXthHN12t5nG1v7dPB5wYO5bkDfoMBXF4risvuFDAGbqWy1IA2ZjxItoO1w9/nnkHP
	+DbKyDean8/MG1UsGo=
X-Received: by 2002:a05:622a:1e90:b0:535:eac4:47a5 with SMTP id d75a77b69052e-5608cb13b0emr451253201cf.41.1798660235096;
        Wed, 30 Dec 2026 11:50:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9248314a9basm269284746d6.21.2026.12.30.11.50.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 11:50:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 23/37] semodule, setsebool, semanage: disable the reload before the transaction begins
Date: Wed, 30 Dec 2026 14:47:53 -0500
Message-ID: <20261230194807.4107545-24-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
References: <20261230194807.4107545-2-stephen.smalley.work@gmail.com>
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

When a libsemanage transaction begins, it first recovers from an
earlier failed commit: it restores the previous store and the
previously installed files, and reloads the previous policy.  If the
previous policy cannot be reloaded, the transaction does not begin.
A handle that has policy reloading disabled skips the reload.

semodule -n, setsebool -N and semanage -N disabled the reload only
just before the commit, after the transaction had already begun.  As
a result, when every policy load is refused (as happens once
secure_mode_policyload is set), they could no more get a transaction
started after a failed commit than any other command: "Could not
begin transaction".  The only way out was a reboot.

Disable the reload before beginning the transaction.  The option
then applies to the whole transaction, and a transaction that uses
it can proceed while the policy cannot be loaded.

The semodule test uses its own failing load_policy, and preloads a
small library so that libsemanage treats the test store as the
loaded one.  The semanage test does the same with the store of
test-import-deletions.py, which already has such a load_policy.
setsebool has no option to use another root, so it has no test.

Fixes: aa12739daa16 ("libsemanage: put the installed files back when a commit fails")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  10 ++
 policycoreutils/semodule/semodule.8           |   3 +-
 policycoreutils/semodule/semodule.c           |   8 +-
 policycoreutils/setsebool/setsebool.c         |   8 +-
 policycoreutils/tests/loaded_store.c          |  28 +++++
 .../tests/test_semodule_noreload.sh           | 104 ++++++++++++++++++
 python/semanage/seobject.py                   |   5 +
 python/semanage/test-import-deletions.py      |  40 +++++++
 8 files changed, 201 insertions(+), 5 deletions(-)
 create mode 100644 policycoreutils/tests/loaded_store.c
 create mode 100644 policycoreutils/tests/test_semodule_noreload.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 50b40e4fb53b..34e5120db7e3 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -12,6 +12,14 @@ all install relabel clean:
 		(cd $$subdir && $(MAKE) $@) || exit 1; \
 	done
 
+# for tests/test_semodule_noreload.sh
+tests/loaded_store.so: tests/loaded_store.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -shared -fPIC -o $@ $< $(LIBSELINUX_LDLIBS)
+
+clean: clean-tests
+clean-tests:
+	rm -f tests/loaded_store.so
+
 TEST_LD_LIBRARY_PATH = $(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}
 
 test:
@@ -29,6 +37,8 @@ test:
 	(cd semodule && $(MAKE) semodule)
 	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_lock_wait.sh
 	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_priority.sh
+	$(MAKE) tests/loaded_store.so
+	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_noreload.sh
 	(cd run_init && $(MAKE) open_init_pty)
 	sh ./tests/test_open_init_pty_eof.sh
 	sh ./tests/test_open_init_pty_echo.sh
diff --git a/policycoreutils/semodule/semodule.8 b/policycoreutils/semodule/semodule.8
index ae928611dd41..2e6caa5a9a26 100644
--- a/policycoreutils/semodule/semodule.8
+++ b/policycoreutils/semodule/semodule.8
@@ -75,7 +75,8 @@ A module is extracted as HLL by default. The name of the module written is
 name of the store to operate on
 .TP
 .B  \-n,\-\-noreload,\-N
-do not reload policy after commit
+do not reload policy after commit, nor when recovering from an earlier
+failed commit at the start of the transaction
 .TP
 .B  \-h,\-\-help
 prints help message and quit
diff --git a/policycoreutils/semodule/semodule.c b/policycoreutils/semodule/semodule.c
index d153cd11f9bd..c4ab8122319c 100644
--- a/policycoreutils/semodule/semodule.c
+++ b/policycoreutils/semodule/semodule.c
@@ -484,6 +484,12 @@ int main(int argc, char *argv[])
 		}
 	}
 
+	/* Before the transaction begins, not only before the commit:
+	 * beginning a transaction recovers from an earlier failed commit,
+	 * which reloads the previous policy. */
+	if (no_reload)
+		semanage_set_reload(sh, 0);
+
 	if (build || check_ext_changes) {
 		if ((result = semanage_begin_transaction(sh)) < 0) {
 			fprintf(stderr,
@@ -916,8 +922,6 @@ cleanup_disable:
 	if (commit) {
 		if (verbose)
 			printf("Committing changes:\n");
-		if (no_reload)
-			semanage_set_reload(sh, 0);
 		if (build)
 			semanage_set_rebuild(sh, 1);
 		if (check_ext_changes)
diff --git a/policycoreutils/setsebool/setsebool.c b/policycoreutils/setsebool/setsebool.c
index 3cf1f063eabf..9d635b76c7e9 100644
--- a/policycoreutils/setsebool/setsebool.c
+++ b/policycoreutils/setsebool/setsebool.c
@@ -153,6 +153,12 @@ static int semanage_set_boolean_list(size_t boolcnt, SELboolean *boollist)
 	if (semanage_connect(handle) < 0)
 		goto err;
 
+	/* Before the transaction begins, not only before the commit:
+	 * beginning a transaction recovers from an earlier failed commit,
+	 * which reloads the previous policy. */
+	if (no_reload)
+		semanage_set_reload(handle, 0);
+
 	if (semanage_begin_transaction(handle) < 0)
 		goto err;
 
@@ -194,8 +200,6 @@ static int semanage_set_boolean_list(size_t boolcnt, SELboolean *boollist)
 		boolean = NULL;
 	}
 
-	if (no_reload)
-		semanage_set_reload(handle, 0);
 	if (semanage_commit(handle) < 0) {
 		fprintf(stderr, "Failed to commit changes to booleans: %m\n");
 		goto err;
diff --git a/policycoreutils/tests/loaded_store.c b/policycoreutils/tests/loaded_store.c
new file mode 100644
index 000000000000..e736faa0d6c4
--- /dev/null
+++ b/policycoreutils/tests/loaded_store.c
@@ -0,0 +1,28 @@
+/*
+ * Preloaded into semodule by a test.  libsemanage runs load_policy only for
+ * the store whose policy libselinux takes for the loaded one, and by default
+ * only where SELinux is enabled: make both so for the store of the test,
+ * which is in a directory of its own.
+ *
+ *   LOADED_STORE=<root>/etc/selinux/<store>
+ */
+#include <stdio.h>
+#include <stdlib.h>
+#include <unistd.h>
+
+#include <selinux/selinux.h>
+
+int is_selinux_enabled(void)
+{
+	return 1;
+}
+
+static void __attribute__((constructor)) loaded_store(void)
+{
+	const char *store = getenv("LOADED_STORE");
+
+	if (store && selinux_set_policy_root(store) < 0) {
+		perror("selinux_set_policy_root");
+		_exit(125);
+	}
+}
diff --git a/policycoreutils/tests/test_semodule_noreload.sh b/policycoreutils/tests/test_semodule_noreload.sh
new file mode 100644
index 000000000000..d050830c8eee
--- /dev/null
+++ b/policycoreutils/tests/test_semodule_noreload.sh
@@ -0,0 +1,104 @@
+#!/bin/sh
+#
+# semodule -n must not load a policy at any point of the transaction.
+# Beginning a transaction recovers from an earlier failed commit, which
+# reloads the previous policy.  When every load is refused, as happens
+# once secure_mode_policyload is set, a transaction with -n is the one
+# that can still proceed: the libsemanage message says so.  It did not
+# begin, because -n was passed to the library only just before the commit.
+#
+set -eu
+
+SEMODULE=${SEMODULE:-./semodule/semodule}
+SHIM=${SHIM:-$(pwd)/tests/loaded_store.so}
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+# Private store, with a load_policy of the test: it counts its runs and
+# fails while the file "refuse" is there.
+# System mkdir may link libselinux without the sanitizer runtime.
+LD_LIBRARY_PATH= mkdir -p "$tmp/root/etc/selinux" "$tmp/root/var/lib/selinux"
+cat > "$tmp/root/etc/selinux/semanage.conf" <<CONF
+module-store = direct
+[setfiles]
+path = /bin/true
+[end]
+[sefcontext_compile]
+path = /bin/true
+[end]
+[load_policy]
+path = /bin/sh
+args = $tmp/load.sh
+[end]
+CONF
+cat > "$tmp/load.sh" <<LOAD
+unset LD_PRELOAD
+echo run >> "$tmp/runs"
+test ! -e "$tmp/refuse"
+LOAD
+: > "$tmp/runs"
+
+cat > "$tmp/base.cil" <<'CIL'
+(handleunknown allow)
+(sid kernel)
+(sidorder (kernel))
+(sidcontext kernel (system_u system_r kernel_t ((s0) (s0))))
+(user system_u)
+(role system_r)
+(type kernel_t)
+(userrole system_u system_r)
+(roletype system_r kernel_t)
+(sensitivity s0)
+(sensitivityorder (s0))
+(userlevel system_u (s0))
+(userrange system_u ((s0) (s0)))
+(class file (read))
+(classorder (file))
+(allow kernel_t kernel_t (file (read)))
+CIL
+echo '(type refused_t)' > "$tmp/refused.cil"
+
+record=$tmp/root/etc/selinux/test/.semanage-prev/record
+
+# The store of the test is the one that libsemanage loads the policy of.
+run_semodule() {
+	LD_PRELOAD="$SHIM" LOADED_STORE="$tmp/root/etc/selinux/test" \
+		"$SEMODULE" -p "$tmp/root" -s test "$@" 2> "$tmp/err"
+}
+
+runs() {
+	wc -l < "$tmp/runs" | tr -d ' '
+}
+
+fail() {
+	echo "FAIL: $*" >&2
+	exit 1
+}
+
+run_semodule -i "$tmp/base.cil" || { cat "$tmp/err" >&2; fail "the first commit fails"; }
+[ "$(runs)" -eq 1 ] || fail "the policy of the test store is not loaded: $(runs) runs"
+
+# Every load is refused: the commit fails and cannot load the policy of
+# before again, which is left to the next transaction.
+: > "$tmp/refuse"
+if run_semodule -i "$tmp/refused.cil"; then
+	fail "a commit goes through while the policy is refused"
+fi
+[ -e "$record" ] || { cat "$tmp/err" >&2; fail "nothing is left for the next transaction"; }
+before=$(runs)
+
+# With -n that transaction begins, and no policy is loaded for it.
+run_semodule -n -B ||
+	{ cat "$tmp/err" >&2; fail "semodule -n -B does not go through"; }
+[ "$(runs)" -eq "$before" ] || fail "semodule -n has load_policy run"
+[ ! -e "$record" ] || fail "semodule -n -B leaves the record of the failed commit"
+if run_semodule -n -l | grep -q '^refused$'; then
+	fail "the module of the failed commit is in the store"
+fi
+
+# and with the loads working again, one that loads
+rm "$tmp/refuse"
+run_semodule -B || { cat "$tmp/err" >&2; fail "semodule -B fails afterwards"; }
+[ "$(runs)" -gt "$before" ] || fail "semodule -B does not load the policy"
+
+echo "semodule noreload: passed"
diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index ed1a1b7ac04e..5c1f02a030ec 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -337,6 +337,11 @@ class semanageRecords:
     def begin(self):
         if semanageRecords.transaction:
             return
+        # Before the transaction begins, not only before the commit:
+        # beginning a transaction recovers from an earlier failed commit,
+        # which reloads the previous policy.
+        if self.noreload:
+            semanage_set_reload(self.sh, 0)
         rc = semanage_begin_transaction(self.sh)
         if rc < 0:
             raise ValueError(_("Could not start semanage transaction"))
diff --git a/python/semanage/test-import-deletions.py b/python/semanage/test-import-deletions.py
index 5523ee8d4bd0..1497234cd286 100755
--- a/python/semanage/test-import-deletions.py
+++ b/python/semanage/test-import-deletions.py
@@ -810,6 +810,46 @@ class ImportDeletionsTests(unittest.TestCase):
         semanage.semanage_set_reload(self.sh, 0)
         self.assertEqual(self.do_import(OPT, self.specs), [["/srv(/.*)?", "/opt(/.*)?"]])
 
+    def test_noreload_while_loads_are_refused(self):
+        # Every load of a policy is refused, as it is once
+        # secure_mode_policyload is set. A commit fails, and the policy of
+        # before cannot be loaded again either: libsemanage leaves that to
+        # the next transaction, which undoes the commit when it begins. A
+        # transaction of semanage -N loads no policy for that either, and
+        # so it is the one that can still be made.
+        loader = os.path.join(self.root, "load.sh")
+        with open(loader) as f:
+            saved = f.read()
+
+        def put_loader_back():
+            with open(loader, "w") as f:
+                f.write(saved)
+
+        self.addCleanup(put_loader_back)
+        with open(loader, "w") as f:
+            f.write("exit 1\n")
+        selinux = seobject.selinux
+        system = selinux.selinux_policy_root()
+        if system:
+            self.addCleanup(selinux.selinux_set_policy_root, system)
+        installed = os.path.join(self.root, "etc", "selinux", STORE)
+        self.assertEqual(selinux.selinux_set_policy_root(installed), 0)
+        semanage.semanage_set_reload(self.sh, 1)
+        self.addCleanup(semanage.semanage_set_reload, self.sh, 0)
+        record = os.path.join(installed, ".semanage-prev", "record")
+
+        # without -N
+        with mock.patch.object(sys, "stderr", io.StringIO()), \
+                mock.patch.object(seobject, "semanage_set_reload", lambda sh, load: None), \
+                self.assertRaises((ValueError, OSError)):
+            self.do_import(SRV, self.specs)
+        self.assertFalse(seobject.semanageRecords.transaction)
+        self.assertTrue(os.path.exists(record))
+
+        # with -N
+        self.assertEqual(self.do_import(OPT, self.specs), [["/opt(/.*)?"]])
+        self.assertFalse(os.path.exists(record))
+
     def test_restoring_cannot_start(self):
         # The transaction that puts back cannot begin: the import still
         # ends with its own failure, and says what was not done.
-- 
2.56.1

