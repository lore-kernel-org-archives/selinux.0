Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438216;
	b=mloZ27VOOomOoq3nsnct95ygCTG8HoqFH8fR8+3IK5ooAHgEEtMT9QzX1pEK/+FqifPA
	 3cRce3EgcPoRuIazYr3zaJp9/18NMplQWyrI+nrACAuZgHaQ/kWSgS3rDzEq1hSnOaLLv
	 T+mRZ7MRrShi7E+JUPhiDl9P14BXn1aA9trfi38BM9dHEAUeWIRaxBnurfbpjVZgcUgqa
	 7JA443ZSOkXafJSE2TTJg/7WXcGAHavzBHkBKH1IyVkigev0+Jx1UcCDmZH3cAK+ag+Ya
	 1aRmBtN9+4DugfLGk5B+tdw1kZhaMBNaZUTYF7H0rBBQCGDYQ90yEuc9dFdhwGNDrSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HOnP1nDGoYQsCY3qxix+b58frNUYSPM1rTqcbdoJnB8=;
	b=ayWkd48ayt0ggCqP6MKaB8wZrF190jpGhuG98k71Hds4z5rWagzZYqB9fp5qRPv3tp/O
	 K8jI8GJQyblyZ++l3KuzUBwB9gea29a4PFtFF9xlh3dgYY/5zJ7+WuhC+u3sNTvh4elYS
	 LeLhgnlZQyhstSNYaO3EI9dJ7Z9/+6ekSZOJL8bRT1nhlzrgF6YWLzhkdSWmLA6hDxAPa
	 FRgJEq09UfWOmP6m6uqqjvlcW9kdsJN1kFZSkCI1LkXpUboBUogytcyi8+XmEofDGetIe
	 2UZkZ25Xd5SqWXmHOhuyxPsT5zozWRvPXV9oHLy4iudoGRzmjHIalrNXx7QzU3uQSEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g32LTwT1;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64EF8606A320
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:23:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64EF8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g32LTwT1
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55ece5e9717so2437591cf.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:23:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797438215; x=1798043015; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HOnP1nDGoYQsCY3qxix+b58frNUYSPM1rTqcbdoJnB8=;
        b=g32LTwT1bsYezLyeLm3F0BDQvoLqziZom6wFwImNrIc6BNPVhZeVJKvhR98A9CWUg2
         jkE7MV2MmPUDS2OfrsQUmx5gshQBktC0FXzsUTC1nJpE8QkzngqZbzYMAARsfYS5wymX
         6hGGHcBOWBFm6yn4zNQq0Rc8V17DHOCBsbf43tNIQJKBtJQ+G5147cOm9h0zf/Td0RGo
         KSprd6qAFnPovQHe5ZhYNcY/wnJRGI0KRXXBwS8g9c8lcv7vK4d2V4e5M/CI5gAlZUg5
         TCRPUuWKGfF2oZRiynjk9hDj3v4C7LmVovcTDXnFU36gb6D60HajOKOdWYHmQur4wpZd
         5Ypg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797438215; x=1798043015;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HOnP1nDGoYQsCY3qxix+b58frNUYSPM1rTqcbdoJnB8=;
        b=2qC3qj9eJb9BT4fPHcPxpkYUGFYWVW/pSPYxjyLvEmy0Cvb281XxwuBWRLg3+Z4zvm
         QRDHeL7y8Qn6ahdTPnccQx1PGKq/bqYCyXOV0FNpoCr6MnoRGxKNtBNdnAv5rfJKiAh2
         dGDijvgM0M2qPbsjlws+v/u+W+ZfFfyx6iYffDdDF2pL30uC4s839t89X74jqRl91NRm
         kt5WJsShfWhYP4jyJs9Dkbu9+1aAPR6ogjY65G+Y37xmWOJzK5rfir+70k2SLS6ApJ2d
         xALL/AO9BDECCHd7LT+Xe1A1s29mfnNKGGqV0jjj1ZjF/Qfu2Zi99U7DcCz5TxAA/nFM
         i/mw==
X-Gm-Message-State: AB4q+uHda1HnnYRTZ8uIUZFf5WIEDhVSI+KljB1IIBUWvEcv8f4iYgBW
	Ap5kFYCMJrazK3RAShkBzwqPn4VAza8JTMw3KjB6plWQMHikiB6hOiJpBKJ06v/J
X-Gm-Gg: AZFdTZdISxZqvAFtGG/04wI7Tq5E4jJlDWGwJrnc+xuzO+3jP/m9WlS7KaDFh555/Il
	3ouEVNBbd2sCDK+YaqpNXVxvdGTYmIyWKKRa/QAl5GC45wNwd6AXOsRQfVD98ot38iSThZC+hJk
	yPG2qCgxnV9EeXOTQUn5YJC47rSveqoz93I77QXCfcHPcTUDaFjrjpZCxXLmw+eDEkyZ4IYmOxr
	I0eFGYX6W9vahvmvlo3TVokCZnq/RtKqmsNc1WI34VA1lF6jsLccejSax4tCwqaMTGL7XSMn6Fx
	+O9Lq1qW+AfYPTH6tprCWM6L5k4NJL706X2+S2cCVVfYv/q0Lc4lW7X+oeS99Pk6UPlR7wB+asn
	y951G9BiJJcnheZ/2bIF2jL9gz5G1PToWs674I7Knm70xA7mSrWLtx9NWQWsC4fX4nxedPFbIMb
	mSLtPnX2JpzmyRzlLTQF1o4qirLvs3RBTtPjzEXvJD48VmxoiHmszzxL7BXL44BJ6eK+8CvxTq/
	BiP/xREdPy5/JVRo3AN6Dw6/MBCKaQyB3gJHKlWX3i6C0pKFA01s2YZGIpxbLhh0nESV5rfLPzz
	oUTCDF/ciaxMeMNeoKbgBdbBiBEqNKUhNOZeq4+GH/MD4p4IkA5d2Z5TFE/NRn5Tmn1m5Kpk2k/
	sVPZaBIO82u0Jaw+zSR1G5WiCOYUiBZTgfXl+LbiX5o5hTVhRasBca8q30cpVC5s0vwRmKB0+GG
	noeqU89ZsfDp6Cct6/QCWOA+nJmBsqaDpWQOirJbEQkwxSi310k7kKE6RG9UMzqKncVL7nmA==
X-Received: by 2002:ac8:5985:0:b0:560:22c8:a165 with SMTP id d75a77b69052e-56048cb0b58mr8902131cf.17.1797438215229;
        Wed, 16 Dec 2026 08:23:35 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e086ad4sm22638641cf.8.2026.12.16.08.23.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:23:34 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 5/9] policycoreutils: fixfiles: honor fixfiles_exclude_dirs with -M
Date: Wed, 16 Dec 2026 11:23:12 -0500
Message-ID: <20261216162317.923345-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
References: <20261216162317.923345-1-stephen.smalley.work@gmail.com>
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
restore() does, on a scratch directory and with the setfiles of the build,
and checks what setfiles -n reports. It needs root and a private mount
namespace and is skipped otherwise; it passes under "unshare -rm" and
fails without this fix. A setfiles that cannot be run fails it, too.
Extend test_fixfiles_exclude.sh to check, without root, what restore()
passes on with -M.

Fixes: ba2d6c10635a ("fixfiles: correctly restore context of mountpoints")
Reference: ANT-2026-X936GZSD
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |  5 +-
 policycoreutils/scripts/fixfiles              | 23 ++++-
 .../tests/test_fixfiles_bind_mount_exclude.sh | 88 +++++++++++++++++++
 .../tests/test_fixfiles_exclude.sh            | 23 ++++-
 4 files changed, 132 insertions(+), 7 deletions(-)
 create mode 100755 policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 132c1d3051c8..5d8a83ac6c30 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -11,8 +11,11 @@ all install relabel clean:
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
 	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index 1bc89e65dea5..d0db20bee5a9 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -307,12 +307,27 @@ umount_TMP_MOUNT() {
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
@@ -373,10 +388,10 @@ case "$RESTORE_MODE" in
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
index 000000000000..a1bdb81a19e9
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
@@ -0,0 +1,88 @@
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
+. "$BASEDIR/setfiles_probe.sh"
+probe_setfiles "$context" "$tmp/fs/included" \
+	"$SETFILES" -n -F -v "$tmp/file_contexts" "$tmp/fs"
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
index 47ea286b7eeb..4c6cf588237d 100755
--- a/policycoreutils/tests/test_fixfiles_exclude.sh
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -18,7 +18,7 @@ fail() {
 	exit 1
 }
 
-mkdir -p "$tmp/conf/targeted/contexts/files" "$tmp/bin" "$tmp/fs" \
+mkdir -p "$tmp/conf/targeted/contexts/files" "$tmp/bin" "$tmp/run" "$tmp/fs" \
 	"$tmp/fs/private[1]" "$tmp/fs/private1" "$tmp/fs/with space" \
 	"$tmp/fs/my-e dir" "$tmp/fs/dots/sub" "$tmp/fs/slashes" \
 	"$tmp/fs/peer " "$tmp/fs/peer"
@@ -44,8 +44,9 @@ sed -e "s|^SELINUX_CONFDIRS=.*|SELINUX_CONFDIRS='$tmp/conf'|" \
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
@@ -101,6 +102,21 @@ for name in "private[1]" "with space" "my-e dir" dots/sub slashes "peer "; do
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
@@ -114,6 +130,9 @@ for name in / // /. /./; do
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

