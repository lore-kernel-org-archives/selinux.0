Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492061;
	b=3KIr1wGop1d7Dlu0vNuN74AyoCTIRoCde723Oc3PHi/DKTfPX54rPpUQJj+OWs5Rua1b
	 1Sx/wupofnujZQNDZWGXM7lLRVAIEd+OrHuxVvyyRvHzqQRVvk54UGErsuoxbiboJ/rbV
	 jHtONMMGTssSgnLRW2HmP+UmQl4vK4SadQH6ZdTZ+EUEZsPPsdfHWUGSf7RcxGtxgF4M8
	 gMb4Tfhj4UWSNX4cKyoKx4jmijU8S2dkEJTcByX5pHwosdJHCFLTfz5MSBBMKe+yoxMgJ
	 mL9e6lu/GhKta45ufGa8mUVg8rgsZyOXlEwbkE6XEboyMtG7qEn+67DdQylQjEwbSbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TfBVjIo6KkxMIOEHS2jMWg2AU3kaCOmrah/terov1MA=;
	b=0ybOG0mUZg2St0UkEgRqifBgoy9nE2heb7Z4eegU+ykuuR7aIw27BJ+I3N1fefxMe/OH
	 wQyvYkgMjVpObYL9ZTW+GAEhOxtjpbS69AnaXJ3dt6gk1edMChGUX4ubQGPn+Yog4YIKo
	 BK5jsKjRz6KamLg2QO1Y7iVbpXOLT0oyvsUrDe7R5pJIDSY37p6AzCjbcUGT0lw06A/wf
	 Dzyjt8TMxYL+ftL+nZWIJVNdsZ3QJGkLzsUKWiFct/uf+AaEvt+CTY6B1ViICYYbp6uom
	 f7fBm1TtfngIxIZ56wfZxj5YntKSEhSanITIE5jclWLg/WnNTG9HAEt6YTN3vdmUI5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUieZqqu;
	arc=none smtp.remote-ip=209.85.222.181
Received: from mail-qk1-f181.google.com (mail-qk1-f181.google.com [209.85.222.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B99B1606A696
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B99B1606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lUieZqqu
Received: by mail-qk1-f181.google.com with SMTP id af79cd13be357-94f7bb4890dso930358085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492060; x=1799096860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TfBVjIo6KkxMIOEHS2jMWg2AU3kaCOmrah/terov1MA=;
        b=lUieZqquSkIyAnwCBnKrbc2KxXtdJbaUhxS06RhUOtZymr0dTCypVyeXRn6xNATeG4
         CIaQBp61lZTQ5QnT0USf+H9LgNt/86TVUFQjz/g/jsjGz4hVM4FH0SEy6UampzX+ytXr
         yrlt58ANcaITbm2vANHNK3/ZCzRQLnazEVYdwy1wtks3acnK18iWUiExL0AEMc0Qv8WE
         Etc8C7PZnCx7IC9KVChxQjBB/+wBFE19hBWTDC8Phke+LvxXbeErp/wtx01G4n3HUFoF
         Re34q/WdyqJsiCTCW4V8fQBLs8Ei9rlxXFrgdLppwC+8pYqcCrFtaBv5iJRgOD0peSMO
         Bsbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492060; x=1799096860;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=TfBVjIo6KkxMIOEHS2jMWg2AU3kaCOmrah/terov1MA=;
        b=Q5Tlyx2aZdDc5krj7AZL9znMvvdT8nDyl3gYpoHQ4tSK0E4B0KVa2gPJ9cD145/0Cv
         Hr4V8qcDtwQTaLQhIvitRROhfC1OyMaP5icxfxp9PJpY4IkFUOqG2oo3Lnh1UjyoQp9k
         djVzCMHmn/Sne3mMT+Ek4hLR46lYb5Ag+9xaDUNssApDH4xIl/ZPGXm5S13EYeJyp1Sy
         Ubq31+VmXcOWqXZH7KAVS3I31vhvNFeZM0ZfnRYs+oJxImEAn9w7obCsnY1oRqu9vYEI
         PvF3TW8vbSTKNi3eRILOkvEVBI8C+6ZkzMRZujdLHA1I2gGeFCj4AcA91qyvAjWCBD/x
         rs6A==
X-Gm-Message-State: AB4q+uHz1ZV8qP3dTKs+VVDat3vY1qVTBSFMpupvdWmc8/8bsDGvahoi
	aAB39NncmR1fBkayp/hPM6HWua5lUB4hpQU75MwTyKOXZXEHiYmJwp5H3/bdZtwH
X-Gm-Gg: AZFdTZezBaZCl3FbpgXzSUUBJhQVoTnCZDYXNUv417vCbxoLa1NU/TErfUIPodLcgeh
	vaBHHByKBk29kxiut5uPHdhMIpjbA3pI8PbDjFD63YWpGdomQmjyVpuZIPyVRABFsfslyHz6+GJ
	X3LKk/bCW+mCYB2aIePWLYhpkFEOvZYV+RSr9p3now39bZ0wJ+ZL6dom6BgYpot/oGUMrno+MCC
	Ib2qWxxAKCoDXL8kdfPqQB14zs9UmK+kTPDTVCrroeytsXxjmk4rQvcfYufknlv6wHH2WpXwXvz
	yKW0412E9rpsHZ0DvgWQV8/EIBVI1nLkXDc07CyqA1hCwAWcZaAdka4A0vzdHBa+3e89JxAgcjW
	Y+ETbOMe3ZgFe5xe8lc8trsdQf3vu3cCtbGZs6VLBzTa0PhcWqj6DWjm888++r9CU+SRweWpNst
	YAQUVp1NTJe/Ou4MdT8nCBPB/XwkwiHGgEraWoJigQedzArSXmZzfv9HC0rNv7+ZTJm/cXpXgmQ
	Jk1urbcibnV0l4TcfbH/Q+MWQkOSq+MLZX2wW1KLFv6MMu/pS36fmm7cKsyDT4eOb7rBHquDtmZ
	iWkx7OKSvfZyx2iAEYVWRTSUHg3sTb/bGxAj0rK6bxIKKfnYxZdk9raArjZ272E1Se7HjhEpeFX
	ARk3+rYJihOl4/WS00lf/1Rvu2hr8VQO17zSLwQR5PieMPiN9tev8D6iwIaq59CYTYVVA4JZ4P4
	mp3FRE1di/qn0Q9lILcbyiFnZhqFRBvjKES76B8N0C5NTz0wSfulhsQ3Jofbb8gpd5J9RZ
X-Received: by 2002:a05:620a:690d:b0:954:1230:ead3 with SMTP id af79cd13be357-9562a7bddf4mr3952192985a.27.1798492059681;
        Mon, 28 Dec 2026 13:07:39 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:39 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 051/423] semodule: let a signal end the wait for the lock of the store
Date: Mon, 28 Dec 2026 16:00:02 -0500
Message-ID: <20261228210648.3758819-51-stephen.smalley.work@gmail.com>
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

A semodule that waits for the lock of the policy store, while another
transaction holds it, cannot be given up:

    # semodule -B
    libsemanage.semanage_get_lock: Waiting for semanage transaction
    lock at /var/lib/selinux/targeted/semanage.trans.LOCK (held by
    another process).
    ^C^C

It goes on waiting after SIGINT, SIGQUIT and SIGTERM, and when the
lock is free it runs its command, which the user had given up.

semodule sets handlers that do nothing for the three signals at its
start, so that a transaction is not ended halfway.  Since commit
dbbc21d20129 ("libsemanage: block on store lock by default") the wait
for the lock has no limit; before it, it ended with an error after
five seconds.

Set the handlers when the transaction has begun.  Until then a signal
ends semodule as it ends any other program, and nothing is changed in
the store.  A signal during the transaction is still held back.

Not changed: libsemanage and its other users, which wait as before,
and the wait for the read lock within a commit.

Reference: ANT-2026-TAHK50QS
Fixes: dbbc21d20129 ("libsemanage: block on store lock by default")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   2 +
 policycoreutils/semodule/semodule.c           |   3 +-
 .../tests/test_semodule_lock_wait.sh          | 151 ++++++++++++++++++
 3 files changed, 155 insertions(+), 1 deletion(-)
 create mode 100644 policycoreutils/tests/test_semodule_lock_wait.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 9bbe625a08d5..ab08303bce8c 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -21,3 +21,5 @@ test:
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
 	sh ./tests/test_fixfiles_onboot.sh
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_spec_file.sh
+	(cd semodule && $(MAKE) semodule)
+	LD_LIBRARY_PATH="$(CURDIR)/../libsemanage/src:$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_semodule_lock_wait.sh
diff --git a/policycoreutils/semodule/semodule.c b/policycoreutils/semodule/semodule.c
index 14e2f201f555..ac22f6016d71 100644
--- a/policycoreutils/semodule/semodule.c
+++ b/policycoreutils/semodule/semodule.c
@@ -434,7 +434,6 @@ int main(int argc, char *argv[])
 	int result;
 	int status = EXIT_FAILURE;
 	const char *genhomedirconargv[] = { "genhomedircon", "-B", "-n" };
-	create_signal_handlers();
 	if (strcmp(basename(argv[0]), "genhomedircon") == 0) {
 		argc = 3;
 		argv = (char **)genhomedirconargv;
@@ -492,6 +491,8 @@ int main(int argc, char *argv[])
 				argv[0], errno ? strerror(errno) : "");
 			goto cleanup;
 		}
+		/* The transaction is ours now: do not let a signal end it halfway. */
+		create_signal_handlers();
 	}
 
 	if ((result = semanage_set_default_priority(sh, priority)) != 0) {
diff --git a/policycoreutils/tests/test_semodule_lock_wait.sh b/policycoreutils/tests/test_semodule_lock_wait.sh
new file mode 100644
index 000000000000..c1b9bd8a8cb3
--- /dev/null
+++ b/policycoreutils/tests/test_semodule_lock_wait.sh
@@ -0,0 +1,151 @@
+#!/bin/sh
+# A semodule that waits for the lock of the policy store, which another
+# transaction holds, has to end when it is sent SIGINT, SIGQUIT or SIGTERM,
+# and must not run its command once the lock is free.
+#
+# The store is a private one, so this needs neither root nor SELinux.
+set -u
+
+SEMODULE=${SEMODULE:-./semodule/semodule}
+
+skip() {
+    echo "SKIP: $0: $1"
+    exit 0
+}
+
+command -v flock > /dev/null || skip 'no flock program'
+# SIGQUIT is to leave no core file
+ulimit -c 0 2> /dev/null
+[ -d /proc/self/fd ] || skip 'no /proc'
+
+tmp=$(mktemp -d) || exit 2
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+store=$tmp/var/lib/selinux/test
+lock=semanage.trans.LOCK
+
+mkdir -p "$tmp/etc/selinux"
+cat > "$tmp/etc/selinux/semanage.conf" << EOT
+module-store = direct
+disable-genhomedircon = true
+[setfiles]
+path = /bin/true
+args =
+[end]
+[sefcontext_compile]
+path = /bin/true
+args =
+[end]
+EOT
+cat > "$tmp/base.cil" << 'EOT'
+(class file (read))
+(classorder (file))
+(sid kernel)
+(sidorder (kernel))
+(sensitivity s0)
+(sensitivityorder (s0))
+(level low (s0))
+(user user_u)
+(role role_r)
+(type type_t)
+(userrole user_u role_r)
+(roletype role_r type_t)
+(userlevel user_u low)
+(userrange user_u (low low))
+(sidcontext kernel (user_u role_r type_t (low low)))
+(allow type_t self (file (read)))
+(filecon "/" any (user_u role_r type_t (low low)))
+EOT
+if ! "$SEMODULE" -p "$tmp" -s test -n -i "$tmp/base.cil" > "$tmp/log" 2>&1; then
+    cat "$tmp/log"
+    echo "FAIL: could not set up the store"
+    exit 1
+fi
+
+commit_num() {
+    od -An -tu4 "$store/active/commit_num"
+}
+
+failed=0
+count=0
+
+# wait_signal SIGNAL STATUS: semodule -B waits for the lock, is sent SIGNAL
+# and has to end with STATUS without a commit.
+wait_signal() {
+    sig=$1 want=$2
+    before=$(commit_num)
+
+    # hold the lock as a transaction of another process does
+    exec 9> "$store/$lock"
+    flock -n 9 || { echo "FAIL: could not take the lock"; exit 1; }
+
+    # A shell without job control starts a background command with SIGINT
+    # and SIGQUIT ignored: env puts them back.
+    ( exec $default "$SEMODULE" -p "$tmp" -s test -n -B ) 9>&- > "$tmp/log" 2>&1 &
+    pid=$!
+
+    n=0
+    until ls -l /proc/$pid/fd 2> /dev/null | grep -q "$lock"; do
+        n=$((n + 1))
+        if [ $n -ge 100 ] || ! kill -0 $pid 2> /dev/null; then
+            exec 9>&-
+            wait $pid
+            cat "$tmp/log"
+            echo "FAIL: SIG$sig: semodule did not wait for the lock"
+            failed=1
+            return
+        fi
+        sleep 0.1
+    done
+    # let it block in the wait
+    sleep 0.3
+
+    kill -$sig $pid
+    n=0
+    while kill -0 $pid 2> /dev/null && [ $n -lt 50 ]; do
+        n=$((n + 1))
+        sleep 0.1
+    done
+    if kill -0 $pid 2> /dev/null; then
+        ended=no
+    else
+        ended=yes
+    fi
+
+    # the other transaction ends
+    exec 9>&-
+    wait $pid
+    status=$?
+    after=$(commit_num)
+
+    count=$((count + 1))
+    if [ $ended = yes ] && [ $status = $want ] && [ "$before" = "$after" ]; then
+        echo "ok: SIG$sig ends a semodule that waits for the lock"
+    else
+        cat "$tmp/log"
+        echo "FAIL: SIG$sig: ended=$ended, status $status (expected $want)," \
+            "commit number$before ->$after"
+        failed=1
+    fi
+}
+
+default=
+wait_signal TERM 143
+if env --default-signal=INT,QUIT true 2> /dev/null; then
+    default='env --default-signal=INT,QUIT'
+    wait_signal INT 130
+    wait_signal QUIT 131
+fi
+
+# and a semodule that is not disturbed still commits
+before=$(commit_num)
+if "$SEMODULE" -p "$tmp" -s test -n -B > "$tmp/log" 2>&1 &&
+    [ "$before" != "$(commit_num)" ]; then
+    echo "ok: semodule -B commits when the lock is free"
+else
+    cat "$tmp/log"
+    echo "FAIL: semodule -B with a free lock"
+    failed=1
+fi
+
+[ $failed = 0 ] || exit 1
+echo "PASS: semodule lock wait ($count signals)"
-- 
2.56.1

