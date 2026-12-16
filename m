Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452778;
	b=HQir2NRh42rj6ybt9qytilMaPcerixto5ZOoVF3h640nO0Uc7lg33oan1JxoqsPSH0iH
	 VMZ5+YiOkM3XnkcZwHWEdXUr4VftK1nVLyg32OLm0UdXO/7UvlXkuIeCqoTVNkKodcFnz
	 iYUBF2QI3ppr/MX5uELbhtvcdWZeqzmF8pAQwYWf45fTHugpYhdiGkgyYZBhOLt08pbab
	 7qs3gA+uYgkPK99zl0VW4aVAmjB+wJWTUCwrqN82Y8sZxbIRU6AaxZNIzaQHT+i+wx6kY
	 Y0j1iJal3fq2vw9uuqN0/FPJGDBOOvQQPWdo1dfh4YAkWco2nrvKYDj1rR6yPtWHdyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=N78OaIKnOI2tK8pVfjzgkTvGS5P2/e493ALm2wJ+95A=;
	b=IRTz6bvQtuRRg9T0CrBjnfbNy6kSUYBAmqW/nXbGRW1w/DJabk4ogUSkIsW33I3KOVCk
	 wfqCeim4NSh+KWdpPahj2StzzNIHlrpdU3xA4ck4e6f0DzG0QWz2e8JdqVRjW6hhhbq+j
	 /bAqd2zTNx0ITCFO4CneO4iV/bktVQMdewMP49jL2BFrmznkfzs5oBvkUoTGxlEQx08Ok
	 xuXrhys7y2nkwiCLsWZ7vXPhIzdZ82dbvQjkytHFA1D2QjhiVCIzHL7zuTIWlyi4UTfRI
	 BPvnKfheC/ibPccXmCUaPJviT8m8dMCmkvOImraUd9wEfe5RNOZmSwW84gCQVM6UI1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wi6uVpw0;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 459EB606A6AC
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:26:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 459EB606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wi6uVpw0
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55ece5e9717so562351cf.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:26:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452777; x=1798057577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N78OaIKnOI2tK8pVfjzgkTvGS5P2/e493ALm2wJ+95A=;
        b=Wi6uVpw0Uf4mOHlBrBEbISDiHsSiGz1GFmkZyR5lRETAaemAdNQJaFAbMI5s1LKeYD
         PzLvOwyo6ZuqPBpkDIv9Np1B93eXHuLR1tcHzuAxnhCMk5czZcbyk/oCrsrWLx/bN/Ab
         kv1YYmNPczAmXTAMcLku7uMX8LjTLRyCspQvJEo7drFSIznm1hWO8153JrdEy/T1BGWM
         ZwZYGSBwoIIMUl7ACR6Eeb9RYEyEHlvdpDF+x12Y9gB7JC4XvBcLpj39uoNvPophvdd5
         KAORPtUW+ECn+o5402M+G2oS6BknXQmDZ/bydJxWDLXplNNT6oISPNQBISwpRnAJmUbJ
         +HgQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452777; x=1798057577;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N78OaIKnOI2tK8pVfjzgkTvGS5P2/e493ALm2wJ+95A=;
        b=UY8boWggZ/mP1s+Umly3jugdayh7yA5mChWw0PPflbOt36pIGZa/5dN2keqtYMGX7M
         Ln1OFNi9rw7heNz2meyqPnCDiyo4CqqK8IEcwHbiuFCGHSnikN/Fe2MtlceLR3ZnKQr5
         GWybGSt/iA4v0KBqlK8Zh88Y2jHj+kVelvdgf9lbPauIIEu2x6CTgjv4n8Kiw3P7dUa/
         rYfYeqIkcXXprCWsVLwL7sKYgd8aTX/E1xBIzi+7NZH+h+gdZol0nuLvG3TuRrcAjpTK
         MsDK8pXZGuy2Y351XvGItRK90EmW83Pn/vlKgZfNC/RXBh4L0RUoKaj+80erWHJ6W4Wt
         7cEQ==
X-Gm-Message-State: AB4q+uHfjtkqQ5dLPNS5RDjgM5aeYcIxVSh618GwEucDEJ5jC12XDHtV
	twclMzVMQCmz3kjOzuLg6/12AffOjDuHZdy7D1eZNMKMMogSpRm7CRyIdpfix40v
X-Gm-Gg: AZFdTZel0I7UVX0Vo2L+MxNZaPX8yU8U+Ol8zJn0ijY69h58fMBaaMt5w+BYQDXQnKd
	8NzDCzFQimq9j9cz3Hp3zhOyXA7wXLHtK/GQJv6S8pfIAVOyWULU7QfM6cgmpY91SVTZ1rH1lAu
	NEXjJmnOn4V7SVOGboZr45KVQ/DGMzPzKbVjmBWe10c/DWpLRXdsaONEdFhMTkxruu51gwInkRH
	Qv426GFz0KCE6TiShwWd0IQOYTxDWqjGyjkWQcIOp1A5AN4YN8Ur+z4y6GXwLKIYj+0nAfR2UZV
	JIo3gECGuiuYWwwn1BElc1JptlZPjBPmeYmSzSE/bvdIC95Y56HLMYZIQu536UT/cvb7lSsu/5g
	6cCqMPPOdzmtDdsCGIkdfrZN+DFXDkx04pKzqam7kLsm211dHzfNB//2N5GHSFnwH52GEf+JM9b
	Y1dlIdncKAEnkY7OAzDWbBgDU7u75mniiLcO/cL7ae89fvJO8Y/1RVXMpFNLxPIGxuex7AjlNwg
	KZwF8gfKmvzfyvgexYcEABII5foPHsnMrugiP13NZzwmYnFGSjt2bcnqLcQjSwrWLamAIsER++N
	xiqTXSC2LB4Mpw+ZbWw/z5F4pl0bJgG8OngbRR7qJkmQUWE29CdFyvzd7J0XrESngQ3csBp2bHb
	3FRr8KyAt7q5I/JShY8IavaDv+0qeXhH6c6GyzE+kSrZUq8QaHN5T4cqWaC2QAk7ggq0tAggu7j
	M5B/Y4Xl7LgWBKF0Wu8JyO/GBt6poUFR1o3eUkozyuKaCgCO9gPWU0jIKNr1anYUOVhz9J
X-Received: by 2002:ac8:5fc6:0:b0:560:495:1dda with SMTP id d75a77b69052e-56048d6911amr20193001cf.21.1797452777039;
        Wed, 16 Dec 2026 12:26:17 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm26717041cf.19.2026.12.16.12.26.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:26:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v5 07/11] policycoreutils: fixfiles: honor fixfiles_exclude_dirs with -M
Date: Wed, 16 Dec 2026 15:25:50 -0500
Message-ID: <20261216202554.1160380-7-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
References: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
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
fails without this fix. A setfiles that cannot be run fails it, too. It
picks a context that is valid and differs from that of the scratch
directory, as setfiles would have nothing to report otherwise, and is
skipped if there is none.
Extend test_fixfiles_exclude.sh to check, without root, what restore()
passes on with -M.

Fixes: ba2d6c10635a ("fixfiles: correctly restore context of mountpoints")
Reference: ANT-2026-X936GZSD
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   5 +-
 policycoreutils/scripts/fixfiles              |  23 +++-
 .../tests/test_fixfiles_bind_mount_exclude.sh | 114 ++++++++++++++++++
 .../tests/test_fixfiles_exclude.sh            |  23 +++-
 4 files changed, 158 insertions(+), 7 deletions(-)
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
index 000000000000..83a17b756da9
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
@@ -0,0 +1,114 @@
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
+. "$BASEDIR/setfiles_probe.sh"
+
+context_of() {
+	LC_ALL=C ls -dZ "$1" 2>/dev/null | awk '{print $1}'
+}
+
+# distinct_context DIR: print a context that differs from that of DIR, as
+# setfiles reports only what it would change, and that the policy knows, as
+# setfiles validates it with SELinux enabled.
+distinct_context() {
+	local current candidate
+	current=$(context_of "$1")
+	for candidate in "$(context_of /etc)" "$(context_of /usr/bin)" \
+		"$(context_of /tmp)" system_u:object_r:etc_t:s0 \
+		system_u:object_r:bin_t:s0; do
+		case $candidate in
+		"$current") continue ;;
+		*:*:*) ;;
+		*) continue ;;
+		esac
+		if [ -e /sys/fs/selinux/context ] &&
+			! printf '%s' "$candidate" 2>/dev/null >/sys/fs/selinux/context; then
+			continue
+		fi
+		echo "$candidate"
+		return 0
+	done
+	return 1
+}
+
+if ! context=$(distinct_context "$tmp/fs/included"); then
+	echo "SKIP: found no valid context that differs from that of $tmp/fs/included"
+	exit 0
+fi
+printf '/.*\t%s\n' "$context" > "$tmp/file_contexts"
+
+# A file system without labels gives setfiles nothing to report.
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

