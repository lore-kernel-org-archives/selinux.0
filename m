Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437734;
	b=md2/8QAc3IVEZg1PboggcqNrRjlXtzDEuvM2CcBJ7TuHZBO7rPgXNFu8yGUwGIPJ4GZm
	 CfNhVkg3ff3cwKiy0lz/ejKBHd511R4U/QrCkF0J9j3B/eK8uCKIbvRIgul9w6qQkJKxP
	 1+0X+cPt3Oqp36iAlMEwNfyZjDrXGLaN2wiKkAIov5UvlCiwDMsir3VPLv53/zkjp/NcF
	 +ccQZm2/ozDqURrK21FNTim9Zy7Fb/mHW8fVumdCIXTheIpi/qBr/UT15zM9wl4c3vtXV
	 /uhHqpjgkThGCYXoWhgboFg3OU5rcxX4VBJb9yp9e7bGtXtJAUQ+Oo8jl0m4eR1KtZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437734;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=q5PvlmsVZGjXy+Mv0iSptOEq/jdU7eZ6Xr16HoA0FkM=;
	b=5VrimKVK5c+ZMgLXsUeCyI5NBo1jzDtPgeeS1uzicgM2VSUDAzuyM+POuOKJxGWW6jNS
	 ccSfY2GpTGoLYVi9l4Ykj1PkgkflyqbbW6g67NAvVqa75+AcXdoGdByn68htsXrAnFOkE
	 vnm2nvGQT4k7jYj+okPgVRJ+h5/Ix16uGR0cN9hWMKtx2b4xr/is4MImWYSkI8OlhVfuA
	 H9mes67/gLWtJqgYfXoc6V2qIkrSW9AbLR4v1fZ8xlWgTUT3QyNmi34fq8Nxy1qPENzka
	 zU+7+u4XuqSEaEXtjtu1F2Kwz3z7oAnp+YlB7NYrynhR/+x5E5aBUzxATo4pdf2zTUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHoyd8dq;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FEB7606A321
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FEB7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHoyd8dq
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-91e7fc8265aso21023576d6.0
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437733; x=1798042533; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q5PvlmsVZGjXy+Mv0iSptOEq/jdU7eZ6Xr16HoA0FkM=;
        b=GHoyd8dq30audD6xcp30jIexZu+XxZTuG5pVn5gFE9kUBA6H+BcWJuOG0rWjb8xuhW
         D/eFX4NQQ0GWTo1aIQCzE08lr0u+cd5U73MgRO1cc/Iew3RRUKOtR2S6X/538OKRfvH+
         ReE4NcFKAMpb43EJHJCKVsP8cdv++Y+uXIWr5/XOjX50vZeh9RPYiF47H8fdapnQUNpC
         gflaQk+dWzGiCUY8klEEoJLa1CWCZdQf40FMO9P+C2n9UoZGRcxmfiESNsym53Gu/yru
         GzqLukOB0RdDrEqVOMWY/xZV66wChlyTMY0LKuzVnZXxHninr69ySXdxrfIlw0bHud0J
         +0ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437733; x=1798042533;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=q5PvlmsVZGjXy+Mv0iSptOEq/jdU7eZ6Xr16HoA0FkM=;
        b=JN2B4wZiAgkf7YeOqdcYxEyn10DzxoE18/ZfxiT6Nb3A9lgP6qpa5GpcetZ01oKtJN
         2xXWGuTKjPdad5kbwgsEcVgSam+TdmATGEJPIPo/9ej6lJcPfzeskXNtyo8npoDm5oo3
         32AUBkan0FqxItw0sQ/VtLVINvEjFjQ8x5tnQ4zt4pqA7WzQ76MyE6epKUzvR3VPYqDV
         4m8XThyg4qBN4nM+VLotlttcufLOq1OdndqTg8qWmgvd8pQ5GtWOl8u8AGWUenUzbfxa
         cK2AfuXuXCxzMJTtmUaMHOqXOfWYNeDq/mOyMZubbR+ua/6FtaZA914RLWv7SUbHx5Pz
         b4eg==
X-Gm-Message-State: AB4q+uE+w2m1Glq0eNbZOY5cOZdwmf79mQXDAIcWB/ZTr2P0zTKeC/hU
	75o2qmZkS9nF5tleVuAw14Fd9qOleiDKlsckZKMoMf8DGReuBux+TpaJiJ7bVtRA
X-Gm-Gg: AZFdTZcfDHjKA8tYTgKbocolASWiI+fkfYzibObC91kFG+erj6xQmx0XR3cwBMxdON9
	mAzj/LvKj/R51vYB8j/8l2S8mHGFKliHMlLEhYv2t8j/QjKb3ACJeIUTRrr6DR8XySqi9KAV/R6
	huab4YaCh2+QiZATk5Q/ROtui9IWPDTU+KkdUX/UassQOafd5cYGLL+RfnS1t9lfR2TexFgh3kf
	L6WTbE1qH5GZmwA/kPhJm81G12PDbnGyTFm5sVNWw8ZA7/d2uVlc4Gp/h8JqRuuD+IcBtdTOp3t
	qbtOXl/4ETqhnt0DEvCk6OLrKz7/SvClCyGVri3dqISWhWa7VbnqxbkLku5f7IHoHR2DhLOz1pI
	FrcIFIcu3UHP1oOSBOKiOgE97ggGjXOaa9Wdp6WqCBMygS01qaepz9TT85ABSj3hbIw+v0Ck78u
	IxTQh9wqkrVd/mUJaz1oAOW5FF5b2hR5r9oiYg6cVGsHBpVJ1U3hAgGU+dFdSeWFhMPgHeAb57f
	TLqgUQ0l0rfM3slJkt2ldJEX3Qg14SOpjpDjWz8GhgO5wj8Lw9U5+Rbt1WC/eG8dkoql8bwj2YE
	RnxtKswrutcW1bZ+NJE6mgErpVyDNFZdz/1qfZlC9i/Y9SYjqSbgpJS8MbsH4a88DMK2ysrbQ89
	hH6fCeE3nKwFtMrGWga6hg5r/XwvGCnh0F0gOVahMLzMVEzVF1O6nzrKijpQ4t4bVQa0pN9UZaO
	NRDtioNXv3YFnOHKe8qLUw+jvKy5uycjJXMB4wqPjVNKdSBoTWAv9bqBdbGB2KPkz6N9Xl
X-Received: by 2002:a05:6214:3106:b0:923:f3e5:2169 with SMTP id 6a1803df08f44-9243584aa9cmr53563206d6.25.1797437733230;
        Wed, 16 Dec 2026 08:15:33 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 09/34] policycoreutils: fixfiles: keep onboot options when SELinux is disabled
Date: Wed, 16 Dec 2026 11:14:44 -0500
Message-ID: <20261216161510.920406-9-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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
index 9186a9efe909..37fdd4cee30f 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -12,3 +12,4 @@ all install relabel clean:
 	done
 
 test:
+	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index bc876bb9b971..02df2e5aca30 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -426,14 +426,19 @@ case "$1" in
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

