Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276834;
	b=xWzKnG/jUK5jJf3E31MTi5xxhPp0fkaydSay6JY0o1aj3+LIUDd0hO64IWVnACsc+jwz
	 Lkh+gePrwkfkj3RPdwBmcclwZu56rTBW46955CPUrtIRxqab0aza2iTCv1AY9vFqnMRUY
	 MSPJBTdhtWOT3Y/guPGZAaybm20HdXxsbPA0mGiMZ/79mydEkTQnJ58ZHjal/zGxRBHSZ
	 USE2BP9m3iCB7zbPfbW5gOnsL3pERrzZbWB7Y2JvGPFbmWALUKDCHnfC4qUH14dALS3PJ
	 0Ln+OqEwFrifgKRQ2rgsFtknTEySgg8TWHWnXBQMyW/vkYnWui1l2VHW3AFaSInXfUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pozuT77pGTn6DwxjsgY5kZhGaaJRa+fa5My7QSqOLik=;
	b=Ozpf1kR6VVvCS/376fJGLJHrzSX2c017+wA/sSgyTIS5oC6NSqv39Y5UuQ2ivG1Xpymp
	 4RqmbxH5soFu76qWCWZ1pQqwbqjILyBS6aoSOUAmexjESuWYnu8GyG28ItKhETloFAY+3
	 R0Xq5fdu0EiGV5U9TaV1LzJlBnJi/WkCUNMr4VYmVmwRSsfId88JbvZWTlYYLYs3kFPzY
	 4XgHkUUU76i4iTSp7BTrXlObSYTHm+A8uooptbJHCroC0INNPhNYZGb67SZNbqGxoxR86
	 hgmBBrV/FZJM6Yj38/1qwHpF/GaXz4d5owAFSP7YSKx4gZmLfEU/5VoemuXVvejE7jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1K4T2Xw;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A500606A31F
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A500606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=F1K4T2Xw
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-5569551d19dso3929631cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276833; x=1797881633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pozuT77pGTn6DwxjsgY5kZhGaaJRa+fa5My7QSqOLik=;
        b=F1K4T2Xwogu8XZQjchiTb2WeRETufY8tn0bwK15tWzbsAIJFun++1cn/la1wqIdDza
         hZL1z5/wBziaVwXSJcWQVywbVfuNkCN/qPHOTjeHMfk2tkvRntgotg4ftsvG1JIHglJO
         ACqAuE6Euw2XUcjSQIDiofM0fCxeuvRAw2dMbLMZs6aoSh5XGT4VMW8vByIjmIs9p33G
         ZBIvSSVIQc8AS/D9hw/oI7MeWX0hCwcU0Ohb9uhTArxnqxfaadr4fY/px7vZm22haFo5
         p3B0bA6YkVfm1bmqtOYFzjb3Ii34mEsnxmRN+hhaAsxw6O+Ou5U15UD2QOuIPeK/0m4R
         23Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276833; x=1797881633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pozuT77pGTn6DwxjsgY5kZhGaaJRa+fa5My7QSqOLik=;
        b=vlmkTGmhPAB174jbt//KvKF6jsAHTdGDtYukPoqQHSqpRwJYH/DEYb7u9XSzqyoI0H
         q+srP8VSPFNPnCOsfDV4mKNqWJhTFLPBw8uIDks6WmtPexAbm4n2rqLceOHVB8Wz/Vg1
         7U5TGI7dSaLfRKSRpB5ibZq3txuOAI6dMp+WlrhQ2AZUykrlWhVPtXNYazsbNvMWOcbm
         BMN4pMX+7xYPwVo7TEd72V/O8Ob4CI72loBYze0Cq/4ys6v3yU3+MV2wLLVYv2DgOpEx
         oD74+XdJ+08h36opG8TG9pQQvq66Ocwe+wbL00Hv1Nsvl56uUv3HVjiU39+0XTLZSaYp
         OrBg==
X-Gm-Message-State: APuU4Z9pK1hWltlz/LKir5497jvoBCyTMLzGyL9wXUrWK/PmGD9vRwRf
	nQM+2T8P7XxQBdWBoJXsO25+1P+bUldD1RqsnIZHEyh5gpolkgi+rPTZkY0Vac4M
X-Gm-Gg: AZFdTZcCs4Q9PA6ddfKiIC2fRccDGfOyPd+A7KloNjhEB0zdaTcnQILdNurOxmyGIOX
	Iiq3Sj1ELbX1d79UJljebjJfwXx/+O2+E9kdVHYao0lQ1S1nJ11ZbrY31v4Y1t308RhUKaaw9ds
	+80pVZSSfec3+r8uSYEbaFY9PdiSmLDMUjSoQ0HAmssAcdJ+gAteYt+aUmDBaStJmkEUzBqYRHF
	L/kVADpRUsgzObPr4Wez5E5RCaFUG3/EhLtxPDwGy8XXkUcim5e351OtfE6ZmHc25yiRz7z0xNU
	mg/DXpHuFoW75rJvbDq2xnyyv3k2qZSG5bJHi/++xzSY1GCSVAcriHZXtpotJnIH1BpOyHXzHOB
	cBIohWQ89hQrN6w3s0+OIIOZqBJlCq9vIa6tZI1zcsEI3GNgQgpIumrJHVohH2Og8j74hzjYXdi
	JZiqhRTai+v4Zb4UeeI/zT1so+4nSIYigesKJjBdBjByk82lG63F8k+4xz925YEi9ubRBh2q/AB
	ETREyGobjSl4Auq66v5pVSe+8uCZghXI8q0L0Pa9ysLLSSEfaK/VejsGzBtul2zdyR6v2ZBEs4p
	jK2SsRXJe01ffKZBy0tHmKf+r/ML0bu5duMR2wDTkOAIPucC2Be1O1F2K3QnUfSHejE/Ub9NfzW
	NjSe3fBHwQSN2ZHylrPMTn4UZAIXtvINo1uJZ/CmbKPTgzvHo+jrgHzHFihD0LorEuXuqUc2fi3
	5jTZ/oP+Y6I/cHcWK3H3vu53xd5cgAxFdG8yJR0pYYIM8aTyHY0jYzw30L+tUIzRBGe5lX
X-Received: by 2002:a05:622a:a882:b0:55c:840:1305 with SMTP id d75a77b69052e-5602ff8231bmr805731cf.31.1797276833196;
        Mon, 14 Dec 2026 11:33:53 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 05/33] policycoreutils: fixfiles: keep onboot options when SELinux is disabled
Date: Mon, 14 Dec 2026 14:32:24 -0500
Message-ID: <20261214193253.234257-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
References: <20261214193253.234257-1-stephen.smalley.work@gmail.com>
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

