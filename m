Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797276835;
	b=4JqfCK7wNc0MZcYzdH6JaAk37OO/j3wEJF3RBER6Wbdz63i5WOZHH2uywIKa8pDxkPep
	 eiBZDpsaT7kLfQ+GF1u9dQP20xgtI3EQvqSupxHyyJhUWxJgwKcyAXcJHAFNeQII+MYWd
	 +3/2rkgXyC1p8yTJP97CGCdJsz3bzU36obcM7yd7SO8zfVUpquiPKYnJT1X2mKOyZ1yOb
	 oW6sYHS7NA8dXiEvRK13tTrKDCyGMFIQINBKuDlEivITeQSFh+dTuq7/nVpstJ6J4pUH2
	 tTQw6ourDTpHa+1+HZyO9ZPaeZYxmF6hR6rCBIREid2ANM6noVZGZ3qWK7TogbEpGTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797276835;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0fG+QAfNi/QSbmOkKIgDS6VWuCOPY09Myw7qh0TrxIs=;
	b=SxV4wBHUAOfwJnhg2jTHlQJ9i1etEC9uEXhGYoXWSyE0pGrcLBa/NgmVApTQaFrY+Rzn
	 0Av2+dHl5i6v+IJtbu8+TbyDLWUGZ6kj5FMwDvCt4VmG/lpEqyC5IamsHF4QF4Wcxo+it
	 6CrAdt4bSOGpaP6LxNAP08etAikxZTmWRYyXOthF3yPaEX23MGtIIsVTDY8RMbb4ufePK
	 gjqZrIu5POHp7ZOkBv95ZJwbTnIX6L8p4DMGsJiwPEIJYzzkwQudZodC0aWDKpVSu/UBD
	 f5doMiLsjblKhGMz7saf9wX6pOIQVZUoqoZqJxaMcUhfjcOSy12N2EDKUsZuE+tTyBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwxhAv93;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D65DA606A326
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 19:33:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D65DA606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fwxhAv93
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5365d725440so30481621cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 11:33:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797276833; x=1797881633; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0fG+QAfNi/QSbmOkKIgDS6VWuCOPY09Myw7qh0TrxIs=;
        b=fwxhAv93stWm6kVNDQCpqepHsmY7ckFhgtamcpd9e5/yCwZdrALj8OEEkZtj9gJZ3D
         oIxj2OlKOGbKXi6i95IXbXa24oRTwnJXUmPAe6RChzshu82SZSpJwCm/V0fLhdbB4A1d
         vsfC3n/QReH0poPAV5SL8xTWypgaw6/IYVfsX9P4IKNjzPPb+84bgTMF+u0uKtpf/IAI
         OPCF3RvTg08xj+C6Lndts0sw63ee2Xqq/wYQU8U6mRyZ1q8CVtEueiWlnQol9lnWa28T
         I9QMEx7cgU+1r7py38dzARvenPxCCHp6qa5YVBhMOLB6lsPk2TTOoKsJi7wD9UjA+7Gs
         TKGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797276833; x=1797881633;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0fG+QAfNi/QSbmOkKIgDS6VWuCOPY09Myw7qh0TrxIs=;
        b=Vv/zESZkwhu4OxiQZUJ4lZgaNxL1kwODWCYUze0UW3B+LsrxyN3N9dZEVvwmqtms0R
         tnNRmRuA/uoFSsawaHvQC5NXJ180w5Ip2JksglJx0YSn2SONyToTdHBCPxk1qH2CTXi4
         OOgDsyZf6v5mKZ5Ik89EQLHbzhTztWBWEBrhewNcZ5AMPT4+rmuADVEuwQFaj6zBIfbd
         SUzr0h3qopN35okakBslviAUdxGO3fh+SuTBlCEWlHKGJqc59b9Hr2o2D0xuUTs2qf8p
         p4e5+haooU7tH/1K/UAwTex0DzrtmvPG3FcP+x8z0QqgZM8ptVSpeHbuDjnJ3IczdGt0
         vfLA==
X-Gm-Message-State: APuU4Z9DnqN2ypYv65jPPIN4BEt1ZyBZJPufvSJ7Ydb8MzxjCqIX/rDx
	9/jNxJt+Mz08KqLrU9uT6+RjQRrWYY+I2O8o09OtyJ7HJgGwBXbsiLRo/jS7ty6d
X-Gm-Gg: AZFdTZchCCa8BJ2/FdFMtvTlbg5MTLWzynx4xQDfM3pcSBS99NFLhewELhwwNDR7peD
	FErTxBlhs25Rb1zzgXABz9TYl1cIefb0bdNJUVU1OViURFjcQ0gz+3g6lwsRJ3N3C5DYl/3kO+7
	fhpNPovX8ROAw2r6bw4RsYIED03cYiJT0X03p2CUmJ4ikVKJkJUW/WLziAyDyzNt4VYdhNpnDGt
	+O1ydqhdXkypMpgQ+yD8sl9SAtw0VgIHdpJID1da+I5rbc10KSUX4aMtOkKW7/cKHKle8f4FHBr
	VLYNqSvkLlrBg25xm0RPotwPLbg6PaXl0o24FH7Cm5vmMb/LTnMvx+juyAqJYWRG/M5D0s+Iman
	3KYxLx+DSL0RGj0idb3rqZGAYMd061cU+AzlmZxx1KSsIAMvjSuUivogUkVXJy4gOYsFGpCvhsO
	g9tjIWTfeAyDgJvpZ5CG1wDnrK7NWOtVDIKDVZHxZQ7ecGhED2zpTeOAjY6UFpBlsJxujsAxkao
	QgiNe9S90K7wvYjU2MqiMMY44+b8hyFArqFtdyeRwa6NKaYOM1CF+9lXMOpxF8xBAl4oM6xO0gP
	z9T/a70MpxjqVcMffn4ZGOYhu8RgGydX0Bdb+wvU6m4I/kVxsQ/F3ZXmblbm6go6Hr6cvhSSqIX
	/UueI642JOsRqvM7cb4KDBDxe6x9xQxXWQJu+e15GA6+OOiVg8aHpzzrfJPOVuX/8Y8BAWcpfLq
	DZKlKq8BFtmNVooi4Bu2niLtaZBSaPj/PgdPtKAkkGX17bw6hpBuSGUns0cEqPgV6ARZr0
X-Received: by 2002:a05:622a:14ca:b0:537:5488:a633 with SMTP id d75a77b69052e-55eab5d6097mr146855191cf.70.1797276832747;
        Mon, 14 Dec 2026 11:33:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2a4e198esm47996151cf.3.2026.12.14.11.33.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 11:33:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH v2 04/33] policycoreutils: fixfiles: honor fixfiles_exclude_dirs with -M
Date: Mon, 14 Dec 2026 14:32:23 -0500
Message-ID: <20261214193253.234257-4-stephen.smalley.work@gmail.com>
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

