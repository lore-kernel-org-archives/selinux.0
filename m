Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365403;
	b=NUZkWnjErjKm/jWAnzQF0BNsP3snedQ42fYKhHbKt4QWzLqJ9aGkq0tFXL0vHhaSH6NB
	 kseKL5yMJeyen8extWCCgAjzJHOXJvqKGLJJV6i8M5FWLNWq6pmUwVXRCD9mxw6owXBsv
	 gXvTLrC3qfBbvVM8F+JB1yCw81+Iqx72mW6ZjLghz5EszFnCgxBeFYqRLx6OCFpc+2FWd
	 2F40vE0OptKt3eqEWftpdXGCTx29+tiRvmAayRi++WfouC21sVcRQZDBTX97O7zUXpqkx
	 XDBbaERr7ONakQ623zvUGsuNwewR5woumDs63h3YYjg34WtXp+ddZbUKrgneZmyZHOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365403;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3lkorxV3iTMrtA34vMBQr1n0Ue/rf5R9t94+R7F/D2c=;
	b=2FDfidFEeqrj2hIacKwAPCPeakmYlYe2fcLjeYhfFly07Gxj61EksmHSgyDhJD9sVyxF
	 iL63/KV7LySnX96N/a7/A5oxwO3if+ys8ypbgGupn3F99j1m38ZfDL53yxUZ8t/DPrjP+
	 yEuXp4/LL9G5wkt1nKuFxWQ1NOuyvHy0hGGMxqTKTRF+sTGTYthrTjOW9QQ/ggoaBG2ze
	 Ye7kKZVNlGEaPDXSt3HjhhhA25hyDD6IJ50gjRFr7ifo6T43aWFg724fjC2LeRzU5U40v
	 btm87qQ1zM20DwSPWy4EfFPvKHaeXx1yFLX5deoPnJ5l0Rzdh7XrdUZvHZMlNgc4ivg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKhR56e6;
	arc=none smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91521606A321
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:10:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91521606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rKhR56e6
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-921365696d9so9368166d6.1
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:10:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365401; x=1797970201; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3lkorxV3iTMrtA34vMBQr1n0Ue/rf5R9t94+R7F/D2c=;
        b=rKhR56e6YXKtSVjLcPkB1DuP+09fl547cd+Ou7Ds4ssPfyNXXDHEu3kHi25r4kkLQQ
         eWtJ6Tu68DunTeG0az1zXgJ9ppmSpQk5IOEq0MMcYHyPYK9vv20V9d5vSIxaLZE5/7sb
         Yghu6LVLTadNVTEaLugO9NZzQBcDm9LZwHbkMmWO7eEFCoo/Gpiq2lcI2p9U/z6D9oAD
         PscxMFgRh8CISZqHFYNFndTHnCgJs0a3ZUxiC1mLbzc5zRHI7NbGffMnAJkX3gfqvc97
         afJnktKxaG0igavxwPQcjq8PIJVqVXFdpb3zd7lwThFgirnayqQIGcmVA/4wPO2U3hX+
         HXIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365401; x=1797970201;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3lkorxV3iTMrtA34vMBQr1n0Ue/rf5R9t94+R7F/D2c=;
        b=Rn9QBu5FqIQAbw+j0U3IMAqxY7AE0UCxY4xQgehMoWZ8U3KtJyCCzYlixmZbE3A5dp
         PBgdgmLeIagZPwni+Sl7KXfP/CEsYaKYx3JrSw7ek7d95QI7PY64BEd0siKyDcjnefXY
         jK44YSm1qnsSTJWM4yvDCEx7GnkUIJIOch+5Ihts65hK0pHUjcpMt8ul8guUo8WG6hxW
         dFoqkdU1TBE4/zRJ9xGmIsjPkLy5CusemGkld8PSPZ5of41U7oPFTXnk9RRXcdqU7YxQ
         uFprjcLqxz1DSON1iV28c3/tE788LgaZCSlg5DC8bZ5FNFOPSxMmr/zHUvSXc11YxaK3
         lmGw==
X-Gm-Message-State: AB4q+uGxxXT18B7p6cV+w6bL3F0x2UbDqMVoRWXxwft8yHzgbniXkG2o
	nUxq7p72+aEqfekd3m+YeDSDGuiArqr8K12aAQLeOoPEA3Txgwv7gednkMkdKfVK
X-Gm-Gg: AZFdTZfNo24M493znsaLmB34TsDkOJ0W5ZJ+RNY06MdmbnIPQ4evrGuQoNKB+z3CubU
	E9W0xg7ESUL2VDLGZQf0byLFlCo4H7aLkMGZWq8IYD4SWOKQ9yfEEUnALrjakRglHQTneEp+zQ0
	j0IbxwXUx/wm4kvNS95cAff4woXOznJeV1QgcIgWPdQ6E85bxtrsTlM+xgzMhxAHmRHe9kQdMGH
	jWmFjaY4xdiTCeX0nWVpGvoCiDyoc+J1nWcr6sZIlbL8fsnNlG3t9kxndBe60+aVwlTD7bKPfB4
	83jyZ9s28M8mAMY+5ZrYRsfcrA1Y3eFDw9+e6u8+bzrNbyBQcOgfc481YKWy+RTyyXE/UbFGYrd
	BjwUlY8BKnxtTMm7SEvE2fFWYMzWCxFokpC+9XXDEzJDjISjN6HN9RFN2LuVnUU+UawT0rflKwe
	BJBQ+RTJcaVgUra0BmmdQLZpBk7up4YXuZHIEbV32qrXIphTsaiCZtxgJSqq9l05Dn/6wm9oZ5K
	vBo2U+xZQ+cTcRNQHiOKhk4rK97qJftwPOhz+4dn+I3qqW7PwZ/CZBQsrGgrmhQBy3dbt+0NKVl
	g6O+r28NaBzNwxEmixoFwRAtKb2WGx2SorwqdH8lBbCJHbFAD6FiCKSTgSBOABw1GZmiSZm6XqH
	Y2lq7ZThPbvOVtdAjAh3T9l0ZhVPcJZlpHWvqL8t0+AfdZKdcuUrHbAq7qkqI323X0k/4K9o9d4
	hMz4ZYavZuWdXJPXWsYrSLkNg+dKqJbVDl4T84DMci0MTNtf31PisBTYZhzP9FCd9Ze2T76GzJ1
	PRcGa5ys85Fg7+O0g==
X-Received: by 2002:a05:620a:3c8d:b0:94c:b1d0:3be9 with SMTP id af79cd13be357-94d461e3698mr39850185a.32.1797365401289;
        Tue, 15 Dec 2026 12:10:01 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.10.00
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
Subject: [PATCH v3 12/42] policycoreutils: fixfiles: honor fixfiles_exclude_dirs with -M
Date: Tue, 15 Dec 2026 15:09:07 -0500
Message-ID: <20261215200938.397364-12-stephen.smalley.work@gmail.com>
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

fixfiles -M relabels each file system through a bind mount below
/run/fixfiles.XXXXXXXXXX, but fix_labels_on_mountpoint() hands the
excluded directories to setfiles unchanged. setfiles compares -e with the
paths it walks, and -r only strips the alternate root for the
file_contexts lookup, so "-e /srv/data/payroll" never matches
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

Hand the names to the helper, which runs in a shell of its own, as
separate arguments and build the -e options as an array, so that names
with blanks or globbing characters stay as they are.

Add a regression test that runs fix_labels_on_mountpoint() the way
restore() does, on a scratch directory and with the setfiles of the
build, and checks what setfiles -n reports. It needs root and a private
mount namespace and is skipped otherwise; it passes under
"unshare -rm" and fails without this fix. Extend test_fixfiles_exclude.sh
to check, without root, what restore() passes on with -M.

Fixes: ba2d6c10635a ("fixfiles: correctly restore context of mountpoints")
Reference: ANT-2026-X936GZSD
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  5 +-
 policycoreutils/scripts/fixfiles              | 23 ++++-
 .../tests/test_fixfiles_bind_mount_exclude.sh | 91 +++++++++++++++++++
 .../tests/test_fixfiles_exclude.sh            | 23 ++++-
 4 files changed, 135 insertions(+), 7 deletions(-)
 create mode 100755 policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 1618c50de386..d86bd34707f5 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -11,7 +11,10 @@ all install relabel clean:
 		(cd $$subdir && $(MAKE) $@) || exit 1; \
 	done
 
+TEST_LD_LIBRARY_PATH = $(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}
+
 test:
 	bash ./tests/test_fixfiles_exclude.sh
 	(cd setfiles && $(MAKE) setfiles)
-	LD_LIBRARY_PATH="$(CURDIR)/../libselinux/src:$(CURDIR)/../libsepol/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" sh ./tests/test_setfiles_alt_root.sh
+	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_setfiles_alt_root.sh
+	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index a8a9bfba2652..aa39f48a2cb4 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -306,12 +306,27 @@ umount_TMP_MOUNT() {
 	exit 130
 }
 
-# The arguments are passed on to setfiles.
+#
+# Usage: fix_labels_on_mountpoint [excluded directory...] -- [setfiles option...]
+#
 fix_labels_on_mountpoint() {
+	local -a excludes=()
 	test -z ${TMP_MOUNT+x} && echo "Unable to find temporary directory!" && exit 1
 	mkdir -p "${TMP_MOUNT}${m}" || exit 1
 	mount --bind "${m}" "${TMP_MOUNT}${m}" || exit 1
-	${SETFILES} ${VERBOSE} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${m}"
+	# setfiles compares -e with the paths it walks, which are below
+	# ${TMP_MOUNT} here, so exclude the directories as seen through the
+	# bind mount.  Those on other file systems do not exist there, and an
+	# excluded / only covers the root mount, which filesystems_to_relabel
+	# has already dropped.
+	while [ "$1" != -- ]; do
+		if [ "$1" != / ] && [ -d "${TMP_MOUNT}$1" ]; then
+			excludes+=(-e "${TMP_MOUNT}$1")
+		fi
+		shift
+	done
+	shift
+	${SETFILES} ${VERBOSE} "${excludes[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${m}"
 	umount "${TMP_MOUNT}${m}" || exit 1
 	rm -rf "${TMP_MOUNT}" || echo "Error cleaning up."
 }
@@ -372,10 +387,10 @@ case "$RESTORE_MODE" in
 	            TMP_MOUNT="$(mktemp -p /run -d fixfiles.XXXXXXXXXX)"
 	            export SETFILES VERBOSE FORCEFLAG DIGESTFLAG THREADS FC TMP_MOUNT m
 	            if type unshare &> /dev/null; then
-	                unshare -m bash -c 'fix_labels_on_mountpoint "$@"' bash "${EXCLUDE_ARGS[@]}" "$@" || exit $?
+	                unshare -m bash -c 'fix_labels_on_mountpoint "$@"' bash "${EXCLUDE_PATHS[@]}" -- "$@" || exit $?
 	            else
 	                trap umount_TMP_MOUNT EXIT
-	                fix_labels_on_mountpoint "${EXCLUDE_ARGS[@]}" "$@"
+	                fix_labels_on_mountpoint "${EXCLUDE_PATHS[@]}" -- "$@"
 	                trap EXIT
 	            fi
 	        done;
diff --git a/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
new file mode 100755
index 000000000000..69d242b23ee5
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
@@ -0,0 +1,91 @@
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
+# Names that a shell would split, or replace by the name of a sibling.
+mkdir -p "$tmp/fs/private[1]/keep" "$tmp/fs/private1/peer" \
+	"$tmp/fs/with space/keep" "$tmp/fs/with/peer"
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
+# A file system without labels gives setfiles nothing to report.
+probe=$("$SETFILES" -n -F -v "$tmp/file_contexts" "$tmp/fs" 2>&1)
+if ! echo "$probe" | grep -F "Would relabel $tmp/fs/included " > /dev/null; then
+	echo "$probe"
+	echo "SKIP: setfiles -n does not report the test label on this host"
+	exit 0
+fi
+
+eval "$(sed -n '/^fix_labels_on_mountpoint() {$/,/^}$/p' "$FIXFILES")"
+type fix_labels_on_mountpoint > /dev/null 2>&1 ||
+	fail "fix_labels_on_mountpoint not found in $FIXFILES"
+export -f fix_labels_on_mountpoint
+
+# What restore() exports.
+VERBOSE=-v
+FORCEFLAG=-F
+DIGESTFLAG=
+THREADS=
+FC="$tmp/file_contexts"
+TMP_MOUNT="$tmp/root"
+m="$tmp/fs"
+export SETFILES VERBOSE FORCEFLAG DIGESTFLAG THREADS FC TMP_MOUNT m
+
+out=$(unshare -m bash -c 'fix_labels_on_mountpoint "$@"' bash \
+	/ "$tmp/elsewhere" "$tmp/fs/excluded" "$tmp/fs/private[1]" \
+	"$tmp/fs/with space" -- -n 2>&1) ||
+	fail "fix_labels_on_mountpoint failed: $out"
+echo "$out"
+
+echo "$out" | grep -F "Would relabel ${TMP_MOUNT}${m}/included " > /dev/null ||
+	fail "the file system was not examined"
+echo "$out" | grep -F "${m}/excluded" > /dev/null &&
+	fail "the excluded directory was examined"
+for name in private1/peer with/peer; do
+	echo "$out" | grep -F "Would relabel ${TMP_MOUNT}${m}/$name " > /dev/null ||
+		fail "$name, which is not excluded, was not examined"
+done
+echo "$out" | grep -F "/keep" > /dev/null &&
+	fail "an excluded directory was examined: its name was not taken literally"
+echo "$out" | grep -F "exclude path" > /dev/null &&
+	fail "an exclude from another file system was passed to setfiles"
+
+echo "PASS: fixfiles -M skips the excluded directories"
diff --git a/policycoreutils/tests/test_fixfiles_exclude.sh b/policycoreutils/tests/test_fixfiles_exclude.sh
index e12f1d3e9be3..e3950a7af958 100755
--- a/policycoreutils/tests/test_fixfiles_exclude.sh
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -18,7 +18,7 @@ fail() {
 	exit 1
 }
 
-mkdir -p "$tmp/conf/targeted/contexts/files" "$tmp/bin" "$tmp/fs" \
+mkdir -p "$tmp/conf/targeted/contexts/files" "$tmp/bin" "$tmp/run" "$tmp/fs" \
 	"$tmp/fs/private[1]" "$tmp/fs/private1" "$tmp/fs/with space" \
 	"$tmp/fs/my-e dir" "$tmp/fs/dots/sub" "$tmp/fs/slashes"
 echo '/.* system_u:object_r:default_t:s0' > \
@@ -43,8 +43,9 @@ sed -e "s|^SELINUX_CONFDIRS=.*|SELINUX_CONFDIRS='$tmp/conf'|" \
 	-e 's|^FILESYSTEMSRW=.*|FILESYSTEMSRW=$MOUNTS|' \
 	-e 's|^FILESYSTEMSRO=.*|FILESYSTEMSRO=|' \
 	-e 's|/usr/sbin/genhomedircon|/nonexistent|g' \
+	-e "s|mktemp -p /run|mktemp -p '$tmp/run'|" \
 	"$FIXFILES" > "$tmp/fixfiles"
-[ "$(grep -c -F "$tmp" "$tmp/fixfiles")" = 3 ] &&
+[ "$(grep -c -F "$tmp" "$tmp/fixfiles")" = 4 ] &&
 	grep -q -F 'FILESYSTEMSRW=$MOUNTS' "$tmp/fixfiles" &&
 	! grep -q genhomedircon "$tmp/fixfiles" ||
 	fail "cannot redirect $FIXFILES"
@@ -95,6 +96,21 @@ for name in "private[1]" "with space" "my-e dir" dots/sub slashes; do
 		fail "$name is not reported: $out"
 done
 
+# With -M setfiles walks a bind mount of the file system below a temporary
+# directory.  The stand-in for mount copies the directories there.
+printf '#!/bin/bash\n[ "$1" = -m ] && shift && exec "$@"\n' > "$tmp/bin/unshare"
+printf '#!/bin/bash\ncp -r "$2/." "$3"\n' > "$tmp/bin/mount"
+printf '#!/bin/bash\n' > "$tmp/bin/umount"
+chmod +x "$tmp/bin/"*
+# An excluded directory on another file system is not there.
+mkdir "$tmp/other"
+echo "$tmp/other" >> "$tmp/conf/fixfiles_exclude_dirs"
+run -M check
+args=$(sed "s|$tmp/run/fixfiles\.[^]/]*||g" <<< "$args")
+[[ $args == "[-v]$excludes[-n][-q]["*"/file_contexts][-r][][$tmp/fs]" ]] ||
+	fail "fixfiles -M check: expected $excludes, got $args"
+count=$((count + 1))
+
 # Only the mounts that are excluded, or below an excluded directory, go.
 MOUNTS="$tmp/fs/private1 $tmp/fs/slashes $tmp/fs/dots $tmp/fs/dots/sub/mount"
 run check
@@ -108,6 +124,9 @@ for name in / // /. /./; do
 	run check
 	[[ $args == *"[-e][/]"*"file_contexts][$tmp/fs]" ]] ||
 		fail "wrong mounts are relabeled with $name excluded: $args"
+	run -M check
+	[[ $args != *"[-e]"* ]] ||
+		fail "-M with $name excluded skips a file system: $args"
 done
 
 echo "PASS: fixfiles excludes directories literally in $count modes"
-- 
2.56.1

