Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275862;
	b=4eEGeeLirvSWIh4zZB8c0U72dLniVlsvsZ2nGbDb3E5XC5afXtoBYPDCvGT9r6/qGCH6
	 LSzSSUS/n6fKxg85I39M2cNLaioYRUlbiTh9p5rl1JKzZxd7TIO+vIS13tGdIiE8YQxvO
	 aO1DUzEpiqGBbpCGrrg0rmlUuAk1F3PWk/wqAH9Khlz6dId8zzKtmRn/ZW/qNJkZx7nPH
	 f33/eYdUaorFo+fTsZWrwypvrg1odgXvfPfsMoovBOtDXCMiWPNFEnfZDjNm10/2DYvkV
	 gremNJOBFlF+OjDdssKBpu2foCdKox7WetE2Wn0vnJ3ydlC2SO9yiz75pjZwKw9IKVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pozuT77pGTn6DwxjsgY5kZhGaaJRa+fa5My7QSqOLik=;
	b=0CWLCLi7MbFDwuItE6keR86uU+wchfyMW31GYzcloBtu4vAaXJMIKKAKWnCL1uxBHWPQ
	 2FyG+qxK/kkgQDdTEZ+3EHXSZGMwNcVgX1gQ8N1D+2nZjfslxo/9dtaQq5VVIPzz25T95
	 X8JnBD0IdU+2AXGxHgPopckQg9tYc7Wo4OzYntriMJ6d2RjBv3hWtKyWzBcSvdX6Mwl3D
	 Wa7WACI0SJR2R0kLIYrf5Zx7+FmDEEfSKRtmwDU0gz6AVQZpkBfnDaQpjGgodoLlh7gY7
	 rr93yH1JEcezTtjHIz0wyQjf9n5RBKRrOm/5JKVwMHUUiAtRWe2+fdLVNJkGUkWU+WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyVyGxBV;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BCBE606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BCBE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fyVyGxBV
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55e6cf94434so41432281cf.3
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275861; x=1797880661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pozuT77pGTn6DwxjsgY5kZhGaaJRa+fa5My7QSqOLik=;
        b=fyVyGxBVnVsBDhxPRGOcqCuVAvnj2uPXSv+8XdYdqx9jC2WibJzUrlkVkRDc5MPFMM
         NT/awxtsUtJmm2JpTW/kQEdoYKADHZk37hHz7Dl/DgPdklvEO2Zxh0uWR4kvbbgwUqpM
         SxOvmFPFTsPCzMpNiFBfH6zSnzkQEBPwMUuIMhx2OZxtdN6ObgsnL2shtWHOyN+aUzu8
         Azl2DE9KaI7PH5AvQlXGA/73qLdFWw2JG2ayK1DCCxKCh8DbqN7xMjvh5slViBqmljLO
         YqjwNcv1ZgDg0tBKBK+rhddhW/wX0RjrZj0Lo4KR9nUFmdPTx+IzKGzFYmb8pqFn9qnN
         Az5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275861; x=1797880661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pozuT77pGTn6DwxjsgY5kZhGaaJRa+fa5My7QSqOLik=;
        b=enA7c3f76h4R3O3+65oXMx8WShA7ivxZWdmQ1ecuHZlJov0a9SWJeEiNYNfHvAD9Ip
         JLqZeK2sed1XB7rVyL/zLicauxGHaxjsHsK618dNwh8GRv2SwLnC/2wm4mI87rr7bI7H
         VIvX4X878M4ebJUHihgpO1GmItwOaJydsHuBs5uCATodNUkOoMwFQecsAUZ2ULloCzs3
         4d2uxeNwNvVG5RjyIUI830aLEI9Rtzg/FX6bMhrcAvoIKIRLaS20cpcEvnK1HDdO98o/
         Sig1FMYGup/9iY+qCr75ZeUxRZ/wuV36xNKYSIE8EDhowQrsBcheCNvoRhzmDCwxxw9Z
         Ozag==
X-Gm-Message-State: APuU4Z9XQ5Xcux8TsCbfAF/xX4PwDwuL6E/onVOptj6DpcQRPYlmdlJB
	UDKw17MXAU48Jjv1l2AjzFSJCYYnuMnjY5InhYAqWdZxUkENK6vSoGKpnyG5Brng
X-Gm-Gg: AZFdTZcXz3p4Ofo1qBfypzLizfUnjx7xj968fN5T7n+Mlhe9F3e8DveYfKkVyU1o5fL
	rPeeFiSYbRM1BskdxuZxg3stVxOWmy1l1y1EAliUtAgIFxnyqQ7QWA4uAemp829T0tQbk1mTSm+
	khQ8D2nGi3Ibpy6TlijPL3JwkHI/VPf1uJhCNmrDCILrjtay+12At4cLaq5no5rAeWbpPOyeIxT
	sHgSnmqg9OHjO8tN3AUiRVOokkFr5ftrejVcFaAQWolUi+qqS2uVaks/+BAFOFflEvLrnf6col1
	3Mp/csB7zYYb+YcvRdl1BY96PgneFDgqvc1Sa4uZwfPW8mD1a9N4ansxI5OJAo8Ug2ydXgtmX/u
	d+lHEkI30gmfj6jApJrlDGS63vio/OJmSyqYr5su+dUSFidn+TNTmbBo7YGURBwY0lZX8bdR0Ku
	FYy8unUwafx5kYXsY8zc09YRB2c8NQxiuSpSNZjm7ogGaOT/tej8/I8v/EZC9mGKu0mcSbHGoGc
	PoqjFnemGOgrKSPjUIsEKSPTZJWf5rXaEEcVJuN6lW0FxuJ7SJv9tY7W4SmPFaZqpYE9jS6o01u
	Rhujse1ggbyVOE9v4tgVkKwyH2X5LIskz+fYBmOxuqz/Jcl+33PiIdAG1WMRgbCQfH95/qazegl
	1fvI1t5b8hZy1XDpXgjWyaytW6LCed5Ze4PudMXP1PSWvmo4Q1aV3GgfR5uaoQFaC2c/Yrprlzi
	ra8EaX9ShJ2hIbJRh0TFOED+aIiNA5z8G7kOrglNhv9Zvxunv+L5hCtd66uBvQ9uUxCGrk
X-Received: by 2002:a05:622a:191e:b0:535:a5fb:6459 with SMTP id d75a77b69052e-55eab5e21c6mr124557261cf.68.1797275861418;
        Mon, 14 Dec 2026 11:17:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:41 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 05/33] policycoreutils: fixfiles: keep onboot options when SELinux is disabled
Date: Mon, 14 Dec 2026 14:16:33 -0500
Message-ID: <20261214191702.217800-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
References: <20261214191702.217800-1-stephen.smalley.work@gmail.com>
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

"fixfiles onboot" writes the requested options to /.autorelabel. Then,
when SELinux is disabled, it overwrites the file with just "-F" to
force a full relabel. That was correct while -F and -N were the only
options recorded, but -M, -T and -I/-D have been recorded since they
were added, and all of them are lost. -I/-D were added in 3.12-rc1. The
command still prints "System will relabel on next boot" and exits 0.

Decide the forced options before the file is written instead: set
FORCEFLAG to -F and clear BOOTTIME, as the overwrite did, and let the
unchanged lines record everything else. Turn -D into -I. setfiles -D
skips directories whose security.sehash digest still matches, which
would leave files created while SELinux was off unlabeled; -I still
refreshes the digests. With SELinux enabled the output is unchanged.

Add policycoreutils/tests/test_fixfiles_onboot.sh (8 cases, run from the
policycoreutils test target). It runs a copy of fixfiles with stubbed
commands and fails without this fix.

Fixes: 8871fd603a9b ("policycoreutils/fixfiles: Use parallel relabeling")
Fixes: 4b02a738f4b8 ("policycoreutils/scripts/fixfiles: pass -I/-D through to setfiles/restorecon")
Reference: ANT-2026-WG567Q7P
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  1 +
 policycoreutils/scripts/fixfiles              |  9 +++-
 policycoreutils/tests/test_fixfiles_onboot.sh | 54 +++++++++++++++++++
 3 files changed, 62 insertions(+), 2 deletions(-)
 create mode 100644 policycoreutils/tests/test_fixfiles_onboot.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 16c22dfd9ad7..d32cfc8d0ab2 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -17,3 +17,4 @@ test:
 	(cd setfiles && $(MAKE) setfiles)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_setfiles_alt_root.sh
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
+	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index fdcaa60d7838..a1baf6c3c9b3 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -436,14 +436,19 @@ case "$1" in
 	    usage
 	    exit 1
 	fi
+	# Force full relabel if SELinux is not enabled: no time limit, and
+	# no skipping of directories whose digest still matches
+	if ! selinuxenabled; then
+	    FORCEFLAG="-F"
+	    BOOTTIME=""
+	    [ -z "$DIGESTFLAG" ] || DIGESTFLAG="-I"
+	fi
 	> /.autorelabel || exit $?
 	[ -z "$FORCEFLAG" ] || echo -n "$FORCEFLAG " >> /.autorelabel
 	[ -z "$DIGESTFLAG" ] || echo -n "$DIGESTFLAG " >> /.autorelabel
 	[ -z "$BOOTTIME" ] || echo -n "-N $BOOTTIME " >> /.autorelabel
 	[ -z "$BIND_MOUNT_FILESYSTEMS" ] || echo -n "-M " >> /.autorelabel
 	[ -z "$THREADS" ] || echo -n "$THREADS " >> /.autorelabel
-	# Force full relabel if SELinux is not enabled
-	selinuxenabled || echo -F > /.autorelabel
 	echo "System will relabel on next boot"
 	;;
     *)
diff --git a/policycoreutils/tests/test_fixfiles_onboot.sh b/policycoreutils/tests/test_fixfiles_onboot.sh
new file mode 100644
index 000000000000..059d35ef2d18
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_onboot.sh
@@ -0,0 +1,54 @@
+#!/bin/sh
+# "fixfiles onboot" forces a full relabel when SELinux is disabled. Check
+# that the other options recorded for the boot-time relabel survive that.
+set -eu
+
+FIXFILES=${FIXFILES:-./scripts/fixfiles}
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+# Run a copy that writes to a scratch file instead of /.autorelabel, with a
+# selinuxenabled that reports the state under test.
+AUTORELABEL="$tmp/autorelabel"
+export AUTORELABEL
+sed 's|/\.autorelabel|"$AUTORELABEL"|g' "$FIXFILES" > "$tmp/fixfiles"
+if grep -F -q '/.autorelabel' "$tmp/fixfiles" ||
+   ! grep -F -q '"$AUTORELABEL"' "$tmp/fixfiles"; then
+    echo 'cannot redirect /.autorelabel' >&2
+    exit 1
+fi
+mkdir "$tmp/enabled" "$tmp/disabled"
+printf '#!/bin/sh\nexit 0\n' > "$tmp/enabled/selinuxenabled"
+printf '#!/bin/sh\nexit 1\n' > "$tmp/disabled/selinuxenabled"
+chmod +x "$tmp/enabled/selinuxenabled" "$tmp/disabled/selinuxenabled"
+
+count=0
+# check STATE EXPECTED [OPTION...]
+check() {
+    state=$1
+    expected=$2
+    shift 2
+    rm -f "$AUTORELABEL"
+    PATH="$tmp/$state:$PATH" bash "$tmp/fixfiles" "$@" onboot > /dev/null
+    # The file is word-split when it is passed back to fixfiles at boot.
+    recorded=$(tr -s ' \n' '  ' < "$AUTORELABEL" | sed 's/ $//')
+    if [ "$recorded" != "$expected" ]; then
+        echo "SELinux $state: fixfiles $* onboot recorded '$recorded'," \
+            "expected '$expected'" >&2
+        exit 1
+    fi
+    count=$((count + 1))
+}
+
+check enabled ''
+check enabled '-I' -I
+check enabled '-F -D -M -T 4' -F -D -M -T 4
+
+check disabled '-F'
+check disabled '-F -M' -F -M
+check disabled '-F -I -M -T 4' -I -M -T 4
+# A time limit or a matching directory digest must not cut the relabel short.
+check disabled '-F' -B
+check disabled '-F -I -M' -D -M
+
+printf 'PASS %s fixfiles onboot cases\n' "$count"
-- 
2.56.1

