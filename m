Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797275862;
	b=bKcb8S+e3NlmJ5vv7h8QNEIKGMG/CmFzDnnlfe0rEsXJWqeHhhky0TD9CuDtAYRw2/KS
	 KWe2r7EGdA/DFAUjtVT2mUjSNHDIWMYDz115c0zP2zgkq/vE6wChjCOqlBhAFRBz0mb2m
	 WjjbSgDt8Q9KM919oEDoKz9SpdKxb6XtGm7O1BesoQf0bTl9eMKJ3qAExeOrCT34/vwzY
	 I/TB7cMArtCP+u4X1vGqZcUKGlD3ahmuGO+2cNbBhCks8wCri/57hHODyWZrEpTC+G/j1
	 B9czKLgTiSS6H45EmmKFiF24IKqMEnIRO+MzqiQ4kUt4fKAopxZJL3ThC7dtuUODHbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797275862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0fG+QAfNi/QSbmOkKIgDS6VWuCOPY09Myw7qh0TrxIs=;
	b=YKXJqyx6LPdnET4yX4VlCaxnc93fnVKezPRUn9jv3EbmDLlXcPpXSHVGfJYhSDcqCr86
	 5KUhjI5E71PPyulKMMn8avMy7pNds2O0zE1PBl28RJMw13eM6hajwA6OHUObfXwS438yB
	 Xo5CBOY5DUypMl3RybB7OxRHJv0C8r6JokClUw+VypT3e1HFqWJNDBb3sg8cRd/+g6WzD
	 WaLXWhktpY4zzjsMTnH1HmmPeZJRgOjQ3bItIbUF1g/JocnFPxsniKEwFhyfuwprti//W
	 YUiSaIJ/lT7RybqowwyfGGFtxv1p15B2S+EWHOmGldgxNYTWSNLkHnMx9y6V29yA0pQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtJmRdpp;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52856606A32D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:17:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52856606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WtJmRdpp
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5601f4d41eeso3920951cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797275861; x=1797880661; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fG+QAfNi/QSbmOkKIgDS6VWuCOPY09Myw7qh0TrxIs=;
        b=WtJmRdppoQPsXix7XrIAH/3sRB+gTx41NmExqUMaODESr6a3LMgNdTJuaV3voeLwxL
         2bZURW3D1Svc9/lzjdlXuYw4BVEwFAboZNrbC/Fv1BtdZamQ21eSbHLkJFp1THWJ+gn2
         6TQ5e817XZpnqfDdxsSzztYK5gb6BOdq08UIHwCvg0eQ9B69Fd/gnLjFHg2rrCYRDZrN
         nPcRRqb2NNSHrbvTH6DXbIS9akMKQsEOQP0QNyE6lYb8ZthQcEMNmG63xfrVMh0+oSmk
         0Dv4q+TyiKcUAEbwOw/S79WVO4QZok2UVnKnaEM7BCSW86gFeijzabiMiO0ybSQ02lly
         /tPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797275861; x=1797880661;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0fG+QAfNi/QSbmOkKIgDS6VWuCOPY09Myw7qh0TrxIs=;
        b=jKyjlUhgBKvLbSL5SNXjQCSCbFxw/VCeoUww56r2UODKW6aqGk7Td7ureS/cuxpA1p
         HQOUwEBA8Brh1CK0gJLAHnK5qYOouTfYz0yZNwlR44QLnir/XdVEGg5LC44+DIsPkfYq
         po2k+mRAbxzsXfVftsbDAg1s7s+XSBq0CsBRb4GmHOXp5XLCJ4vof36Mtn3Iqkvg+uOm
         ASa7rri0VKmverQs5Usk9K8dPc4msdBLRv/0t4dBQ3xacxpcH3GWIdxYjNQsk+1bHwph
         vVN/2qRSeJCHhoq1ziQKPBfnVEQCcjmQgfW2kMappGO28urQGcv4itaOszykzR8yM1V4
         BPzg==
X-Gm-Message-State: APuU4Z+LEW3b8LgtSYHMxfL5Usq5qGp5d9LO1EiNym2rmdLXkJnyq0RF
	MKnbDAMt4Jnd4ocqKa55sdpZfd5e6bREKmnbWQAONx7WSZ6jqcBKW2GbGaJBOhxv
X-Gm-Gg: AZFdTZc0+LXH7qLIfG1YJK0H502Sh9Fh7YfyktduJ5GQh+ZxICLVKi29xtzO/b+016U
	f6vLLldMthZMsN0G1oK3/d6pA7MYI9zRoXShW3WGx0VMBvq33pwt5iobC65nVPEHJM07eXkd8YW
	mUcBfdIPZD1B9L1LGVxxGnWbcliHRQ21cDBHNlKqdXidKOGdklRFsoD4Eh/UsXSjucdRhwblCG7
	D9xOyxaQoZ3j7atS2CLIc8DZiO9zmhuD3kgPqmtIK4ydv3r1C2X76S+KP4XZmy1MQNgtZVDwhg1
	7SeNAqjsvX8KcaUE1sbK4PAlRlfoQ1ki8nI6Sk/FnlTcFdFKCp0YMTKiSjYaGzI7pPA6oTkeLUL
	L/pWyzVBX7EjDiYjzKBuYnZVoLIDVtElZMjOG10xdD00oAsG4ex/FotD6LQXX961Sw39XgP7BH6
	Y558MM3x+rOiCkwEWfIjY8ZDmIOKxII9/uPHtDRWjpR4JcfuDT4ZJDm35hCs6Rj6K4hKte76u2e
	w1yaEhPtpICJ8/wB8whcc4Ip3vX5YmuhSbCd7qOoitXRgREM7WVEPPw/zgd3RGFvpN5xDeQd1Jt
	Ba+7yeZJBSg3EHNI0HdIFNq5mwjSrM/+fK0lY3a26UFWncIq2+CcXxaTqjQIjXfjjn2mqY+aaYI
	9SofnvfS3NbTuccGeA5Pty/SQXRbYmBR7X3pu7rJe2zjozM0gALNzjoHcVlCTzklRGZnoVAGFk6
	mSS0nKTU1HV3y0nujG9g8pSLD0Upco9QPJSkj191CGkICrvP252QYyuFntwCVliJDTSWjm
X-Received: by 2002:a05:622a:a882:b0:55c:840:1305 with SMTP id d75a77b69052e-5602ff8231bmr133301cf.31.1797275861008;
        Mon, 14 Dec 2026 11:17:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd49a91sm47384401cf.13.2026.12.14.11.17.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:17:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 04/33] policycoreutils: fixfiles: honor fixfiles_exclude_dirs with -M
Date: Mon, 14 Dec 2026 14:16:32 -0500
Message-ID: <20261214191702.217800-4-stephen.smalley.work@gmail.com>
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

fixfiles -M relabels each file system through a bind mount below
/run/fixfiles.XXXXXXXXXX, but fix_labels_on_mountpoint() hands
EXCLUDEDIRS to setfiles unchanged. setfiles compares -e with the paths
it walks, and -r only strips the alternate root for the file_contexts
lookup, so "-e /srv/data/payroll" never matches
/run/fixfiles.XXXXXXXXXX/srv/data/payroll. A directory listed in
fixfiles_exclude_dirs is therefore reset to its file_contexts default
by "fixfiles -M relabel", right after fixfiles printed "skipping the
directory" for it. Only excluded mount points, and mounts below an
excluded directory, were left alone, because filesystems_to_relabel()
drops them from the list (since commit 0231ba75e83c).

Pass the excluded directories to setfiles as they appear below the
temporary root. Directories that are not on the file system being
relabeled do not exist there and are left out, so that setfiles does
not complain that it cannot stat them. An excluded "/" is left out as
well: without -M it only keeps setfiles off the root mount, which
filesystems_to_relabel() already omits, whereas below the temporary
root it would exclude every file system.

Add a regression test that runs fix_labels_on_mountpoint() the way
restore() does, on a scratch directory and with the setfiles of the
build, and checks what setfiles -n reports. It needs root and a private
mount namespace and is skipped otherwise; it passes under
"unshare -rm" and fails without this fix.

Fixes: ba2d6c10635a ("fixfiles: correctly restore context of mountpoints")
Reference: ANT-2026-X936GZSD
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  5 +-
 policycoreutils/scripts/fixfiles              | 12 ++-
 .../tests/test_fixfiles_bind_mount_exclude.sh | 74 +++++++++++++++++++
 3 files changed, 89 insertions(+), 2 deletions(-)
 create mode 100755 policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index e3a06dffe487..16c22dfd9ad7 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -11,6 +11,9 @@ all install relabel clean:
 		(cd $$subdir && $(MAKE) $@) || exit 1; \
 	done
 
+TEST_LD_LIBRARY_PATH = $(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}
+
 test:
 	(cd setfiles && $(MAKE) setfiles)
-	LD_LIBRARY_PATH="$(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" sh ./tests/test_setfiles_alt_root.sh
+	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_setfiles_alt_root.sh
+	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index bc876bb9b971..fdcaa60d7838 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -298,10 +298,20 @@ umount_TMP_MOUNT() {
 }
 
 fix_labels_on_mountpoint() {
+	local e excludes=
 	test -z ${TMP_MOUNT+x} && echo "Unable to find temporary directory!" && exit 1
 	mkdir -p "${TMP_MOUNT}${m}" || exit 1
 	mount --bind "${m}" "${TMP_MOUNT}${m}" || exit 1
-	${SETFILES} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${m}"
+	# setfiles compares -e with the paths it walks, which are below
+	# ${TMP_MOUNT} here, so exclude the directories as seen through the
+	# bind mount.  Those on other file systems do not exist there, and an
+	# excluded / only covers the root mount, which filesystems_to_relabel
+	# has already dropped.
+	for e in ${EXCLUDEDIRS//-e /}; do
+		e="${e%/}"
+		[ -n "$e" ] && [ -d "${TMP_MOUNT}${e}" ] && excludes="${excludes} -e ${TMP_MOUNT}${e}"
+	done
+	${SETFILES} ${VERBOSE} ${excludes} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${m}"
 	umount "${TMP_MOUNT}${m}" || exit 1
 	rm -rf "${TMP_MOUNT}" || echo "Error cleaning up."
 }
diff --git a/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
new file mode 100755
index 000000000000..7db7bebe8070
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
@@ -0,0 +1,74 @@
+#!/bin/bash
+#
+# fixfiles -M relabels every file system through a bind mount below a
+# temporary directory.  Check that a directory from fixfiles_exclude_dirs
+# is skipped there as it is without -M, and that its siblings are not.
+#
+# fixfiles has the locations of its configuration and of setfiles built in
+# and relabels all mounted file systems, so this runs only its
+# fix_labels_on_mountpoint(), the way restore() does, on a scratch tree and
+# with the setfiles of this build.  setfiles is given -n and changes no
+# label.  The bind mount needs root; the test is skipped otherwise.
+#
+
+set -u
+
+BASEDIR=$(dirname -- "$0")
+FIXFILES=${FIXFILES:-${BASEDIR}/../scripts/fixfiles}
+SETFILES=${SETFILES:-${BASEDIR}/../setfiles/setfiles}
+
+if [ "$(id -u)" != 0 ] || ! unshare -m true 2>/dev/null; then
+	echo "SKIP: fixfiles -M needs root and a private mount namespace"
+	exit 0
+fi
+
+tmp=$(mktemp -d "${TMPDIR:-/tmp}/fixfiles-bind-mount-exclude.XXXXXX") || exit 1
+trap 'rm -rf "$tmp"' EXIT
+
+fail() {
+	echo "FAIL: $*" >&2
+	exit 1
+}
+
+# One file system to relabel, with one excluded directory in it and one
+# excluded directory outside of it.
+mkdir -p "$tmp/fs/excluded/sub" "$tmp/fs/included" "$tmp/elsewhere" "$tmp/root"
+
+# With SELinux enabled setfiles validates the context against the policy:
+# take one that is in use.  It only has to differ from the scratch tree's.
+context=$(ls -dZ /etc 2>/dev/null | awk '{print $1}')
+case "$context" in
+*:*:*) ;;
+*) context=system_u:object_r:etc_t:s0 ;;
+esac
+printf '/.*\t%s\n' "$context" > "$tmp/file_contexts"
+
+eval "$(sed -n '/^fix_labels_on_mountpoint() {$/,/^}$/p' "$FIXFILES")"
+type fix_labels_on_mountpoint > /dev/null 2>&1 ||
+	fail "fix_labels_on_mountpoint not found in $FIXFILES"
+export -f fix_labels_on_mountpoint
+
+# What restore() exports; EXCLUDEDIRS as exclude_dirs_from_relabelling
+# builds it.
+VERBOSE=-v
+EXCLUDEDIRS=" -e $tmp/elsewhere -e $tmp/fs/excluded"
+FORCEFLAG=-F
+DIGESTFLAG=
+THREADS=
+FC="$tmp/file_contexts"
+TMP_MOUNT="$tmp/root"
+m="$tmp/fs"
+export SETFILES VERBOSE EXCLUDEDIRS FORCEFLAG DIGESTFLAG THREADS FC TMP_MOUNT m
+
+out=$(unshare -m bash -c "fix_labels_on_mountpoint -n" 2>&1) ||
+	fail "fix_labels_on_mountpoint failed: $out"
+echo "$out"
+
+echo "$out" | grep -F "Would relabel ${TMP_MOUNT}${m}/included " > /dev/null ||
+	fail "the file system was not examined"
+echo "$out" | grep -F "${m}/excluded" > /dev/null &&
+	fail "the excluded directory was examined"
+echo "$out" | grep -F "exclude path" > /dev/null &&
+	fail "an exclude from another file system was passed to setfiles"
+
+echo "PASS: fixfiles -M skips the excluded directory"
-- 
2.56.1

