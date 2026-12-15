Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365403;
	b=Qe1OVK2PpBEa6qyOJ4i1cEjotgvm86vWTIrtiXUY49uPRgQiJMqUc+kO1eh66mMa741a
	 EPjHggoC4Xo3tAll+PN1n5NEzB6g5dHbQGcMiFHML4gbT3qhG2F3hb3pFjE82qU8No+YK
	 B7o6bdRyZpwTbR5oOnmbwcCoLsLS6ghaEsqapCPQEs6e1Y8HbnEZ3HU8osgrJp3Vb0zC9
	 +FurGmzU4ZglZWGk9yNwfqTOyD1l1Zk6d3tZesjlQwv1QqR8aG5XmlJqZpAM8++src5FD
	 auLAwOVptGRxl4V1bkN3blcstK6hvsDITS0BxFEyAULOMBRKrSHc0BVKQO4+8cS98oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lcnKVYJYjLSoOTeC0VkiD60UwKdoyHgaIixVDJ/+I90=;
	b=w86W6lXTyO2mmspv2taaDQa8UNvjHQNMT8LJCaeDMqBA/Du2YQr+8/0D1ZB/victxbzq
	 FL4mwst1+iUj/9fXXMos8Hgoo86viD41cF2BzjTYn+5saXYLhDZbCHY1vjUeuThiDzAF/
	 rFVe4I/4IlMvn9WnriaLbKF1SyEpKDQMm4mOoCSmLVP/KB740MBPb/iqjhuClndMMmkxF
	 ndCHs38zk/JVCCYkoUF18QCkOozcm+nZjtFwAnJZPlajyY796TkJkF0QynB9WcY0su+cM
	 LuKTAg43+UpqvX6e1rfLdDO/CNvVjqG7QmjmntXh7c/itB6m8BeJRV9kOb8ZL9FIwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDjCIFIa;
	arc=none smtp.remote-ip=209.85.160.171
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com [209.85.160.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED6CD606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED6CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BDjCIFIa
Received: by mail-qt1-f171.google.com with SMTP id d75a77b69052e-5364d86f7f0so12719011cf.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365402; x=1797970202; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lcnKVYJYjLSoOTeC0VkiD60UwKdoyHgaIixVDJ/+I90=;
        b=BDjCIFIaDKtBNBhB9Qz3HAiH36//ZgnmxNMIEH/8jqtxQdKfp4yTVgkRfwLUH1t+UH
         ysQQzWonzwL9T8nvOe6p3eGJZV6gRkV8517N2BoHw+qgraUTjxxsKuwm6IqR8ML60vXu
         OcB7/gjDPLTA0NWgvYhuaAMSrPff9Uld72gsyph1/LQnmI99Pyv+KrZga+or3LaGQEAB
         +1gYvvVT8zwjvc6Ac651Ojwf72wBd1KE+vg0zpa1pNcnL7bj8haxHIFdv/IlV04rezPT
         A0sjOPp/x6ey7hZ5AC4xCSf6U2+0N1vwCGQmY9ifbMp9euZrpZT+HZwPQYVUrWiY7sIQ
         9VAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365402; x=1797970202;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lcnKVYJYjLSoOTeC0VkiD60UwKdoyHgaIixVDJ/+I90=;
        b=I8tJIH09ocA0Jlzh9BmnkG/g0s6xzH9F9r5a5riLIw9P7QXa6bspIZTMHoPn8QQOpe
         LGXJhPwVmCykt+YGAYIFxt1w93MOnOZ52SQmICJ80Mhu45z1UhlHT1gut+CtvTiZgrmg
         p4HhiLyQtx5uR9g+uk5KgfLHZv8ZEfgI24vdlSKOt/V5HEJLCPGdNdZ7ezPJvxdkvH0A
         hEo0XDsXKKGLRF7K16JhyeJr0Qu+zOYmel0M7fXR0C8wOr5mlEZRGyIJKUfycBQsAz0n
         zybYyuRqiahHOH7Rbc9G8pw+0ORx3Dyt32HQLtvjgjk5xMcqJz1BajZV6jOCOaoCWv46
         vFjA==
X-Gm-Message-State: AB4q+uE8RzwqcJ6+HR0dKsP1gkxHTTSt9PyKmPPN3LQ8e2vz1P2GCoVX
	iOr1kB36dpqKI0E1Vfxds8AjLRiLSZW9hU2v4QHCs5YjYY+1pXYx/ON2xZEGuHgM
X-Gm-Gg: AZFdTZcNLaDj3d5kYke7cHY4cGXLWnmzM/x8u+TP+5bQntObqqa6qIHJQc3/MGyLKeX
	wP4gREjBGOx4ibEL8zNjOzMlCrz0K1ZP7e5FtxTJeFAmfZTqJ8zbNNd4NjTN4V5VEmkKq4u4YFP
	XCAp0700h12lbV3plCYUFHh+C0TIGc9RFOdFR5q1dim2AjrVklyCqoIph0HQ6oyajITUS6ZCpri
	xl9YF8Ga9UXbI0r56OnLz89CEyElcQVOJeNeYj5MUhnQuRCUOwVHTLwXz7qzW045ZwpkEMhCSwa
	v42pC1KDwd2SSriIrdWgvT2aQardNRsMq6WHR0Rlo7Mh83rFHzmr/MGi/lwpTAwDiCAsSr9og9Z
	Cnq2NiDUBY9aAkZbOMU0eoVSNNVNmg8pq1nPFOZEmOPyUguy8Fmz381CXCL0/R1cq+EWQtZpE9A
	d6Tn62l2qHjL5Wm2zZsUZbEDxXhz7LFdVuV01F2IQHHmTPWFTQ8kov2KAQpnxKwjYfX+ioAEfSl
	A83ZCHwLjrrdQDJw/Pi5eQ00laeNfu8zRL58QvwCz3ZA7GACTsgzofvP2NrSkIyBmiF4yBsnx1G
	frmB6HkS3bsSpflaFZ/TrF2Aooogg/NEWlVtNlG84Ofa4AVzmxViq+OpC56ypyuNZo0vBS8mMHm
	ABJ1KrjyHgZ2FAvaixvoGCF3JKUxXKfTdNgdzGZx1/MMAuWzLUKH6Uupo1f95TLJroqFbMlzKiu
	lKaAJX1HbKJi/y4hGkai1HBW0GfPYIKBzpugv4uz9ms1lECvkuUCBkPc46UTgYychQbZ/A
X-Received: by 2002:a05:620a:2908:b0:93e:c12c:f148 with SMTP id af79cd13be357-94d47cfbaf9mr51850185a.82.1797365401882;
        Tue, 15 Dec 2026 12:10:01 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:10:01 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 13/42] policycoreutils: fixfiles: keep onboot options when SELinux is disabled
Date: Tue, 15 Dec 2026 15:09:08 -0500
Message-ID: <20261215200938.397364-13-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
References: <20261215200938.397364-1-stephen.smalley.work@gmail.com>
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
index d86bd34707f5..5d8a83ac6c30 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -18,3 +18,4 @@ test:
 	(cd setfiles && $(MAKE) setfiles)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_setfiles_alt_root.sh
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
+	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index aa39f48a2cb4..3fb6e39c0876 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -452,14 +452,19 @@ case "$1" in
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

