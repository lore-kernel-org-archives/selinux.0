Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531654;
	b=wQcb5FQm36IeNBxSoU1JUVwGf7MuISPdHj+UWNWZaxAir0BD/0chPqNbol/aGgh00u6F
	 cKIpTygKtvAXDzgtZd7zXxQFu5U8uALRPGQwxCalfylQLk4BWdQ1G9s1h6Byfm+2RBKzJ
	 TBYod4KzFB0u2+2ja8e19thBA3yPDVqjBnqOsxffWt0Yd1616MimpeAniPL563Nr2ThXp
	 hLkHmr+HpjPOHioYlJyyZAsXKkqBjXAJLzhdcwXL1pAQpPx8SlS2vu5wVOdHyxg8mmK34
	 QF1QzUDt9AlZs5bGAxy7ywygI16M3MHYfuJ4WQ+9uVl5oUy4b5OCubw1oNW3ECSyNBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531654;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=O+gptTrLfzVS735TjQxmMnvWh+eIiJqnx04TyTo66SI=;
	b=SJenQ7xKeHk0BU7+68HHDNnCbU/yg8QB8eUVjJ8xsB3lkG8svTAf8ixKuUd0qRRXKjBl
	 /iaLIsdxhgX8fbRgrQVWpXs4pLGBGTBJ9MMYAK1DwkJ4D9Mkaj5i7eMAliF5FhmGpyZC/
	 GlLJSa7V+HdtcMkKcmtg+Y6bf0lyiTJV8JB1a0HSMNu5hPgW5rq0AdRsCx01g4qSZeu0I
	 lDThDJQkDAYyz5o2l4LXr5M1YdcQ/4mGR7gwj0NMymxBcRl2urKaz2rDxwkCM0hCuLqIo
	 +vMdrUWeFJZoRH22iQY5NExvhouiZusx4JAAM7MVbuSlbKQ3v1DCECVbfv2j+sdx6Xw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H80S8r24;
	arc=none smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36936606A332
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:20:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36936606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H80S8r24
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-5364d86f7f0so14290881cf.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:20:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531653; x=1798136453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O+gptTrLfzVS735TjQxmMnvWh+eIiJqnx04TyTo66SI=;
        b=H80S8r24EVdr28ib6RXzTCVhZ0tsmL4EcjvpYY0z4ATZX9GdRMthj8Ee8HT6DdHLY5
         0REy7ceiqrn6bhHjwaym93zEmKh8pVAPEQDI/SrkW2A/eZBxeqk251zWSf/ksp4sNFzX
         80wYZPTu1KmaJjyy4+rs+zwu8T2GpzZeL3QoE24/9fYkh4dRlXRCK+7Y7NCD6h+Z/v1b
         S1sz2sKgUQTjURcOVVVQjtcMlRlk0vYJy7O/WxqmIyjkYCwRuH275nvOwC+mt/FLvNUu
         pRpgUneXzhImXP6J86EcmwGDc88DizTV5TK0s8LJ3FrZe1tLCR/JwHYPnVAX0b/GZ3QT
         KMEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531653; x=1798136453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O+gptTrLfzVS735TjQxmMnvWh+eIiJqnx04TyTo66SI=;
        b=guIDST3Q7wuNS38vD1vQ4f7vAdplk5wCSAljZe5aqPMYhxQwucHUy+onQYuNwOo6eX
         BwSxJ7kBpc5hQnJA6eDRzjfbqx+aNBy5PVsiHATdkXuK3soq/1oFdvieMD+bbVDgsPeb
         5n+dN0iXFPJ4RrVaSuOV13tBnLiUFOIIqAu9rSACVScNR7U8RPLRrUTQcG4N5ci6+cTx
         eLgA/1tTUG+t7xmJz6JPvZuzLYpeD2/rZPjE1LTlIstKmRYvCVlNX0uPU29jIPxEwkuN
         Mjbf3+43QQQb4es7k7pL47/dBYgmMgr3HYHRnsrIPc67rnBlsWnjfAxt884NFBYodap5
         SuPw==
X-Gm-Message-State: AB4q+uEassK5FvLQxlMN2fb/4fhiuNVVlIutrb5t/RcM4YcFjynFlUBu
	0T8fcwPnT/9yYaGsabqmGwc6JqIRLzKAWRisjRN/JNKLs7YOvJ7ucrSlPBTchtbE
X-Gm-Gg: AZFdTZeudBQt5oafn8OowqQo8BcCFTj9e2Hdxoqs1ORYs2Pi4koVynsUsxCn0pjCFGn
	cxaeE6fd5yXxUXwCNRqn6B/QDaosKc81im06ehFzRaVUiJCa4kVj70DYkltzsCHYIB2FCiro5Cz
	4I6GLi9cdK68QqPslar09p3H2T2KgZYTAT22KqAbRE6LUglA6OrRydP7Q+BijbJX7ihMPNG8WFL
	3Jtd2s7cty1cdq6p2vMivMhnJTYXRRfiAN2ouGAJxYn/P56RDNS8oxv9BKra1gGar/XXHHclT0I
	mCZJItiIJl67YmLWHI2Mq70QcpXQ38FyLKl9cnEp0YNcIyAsz9F9bTDJeRnpWCT5gTqPiUKSQDF
	ysLcXfz7uBtCKmaG28UD67kIxbQHW2ZMFwHE1EcooN17sQ0V8wX3V7ppcudjHbmIo7Dcndl6bHA
	/+kaNEqVwc4p6jPBT17XO3VAmuoQCcy9cx0gyAeXP0MwyZlzu3LN9JQzEyr69fEIuGExASaMSKN
	DadRFl5iRTo9nX8ZA3VTK/i9rZkCWq0AHqVeANHKBNZyu9assqmnaqKr0ySD3w9htrMkylQVFXn
	tvt6zO/woCvThwbtuoFhhjOig1n47Z5YNpDGpK+NQDxmnLQfVIUa8iXCnD4h1MvpFU+lWfeYFAL
	JSh4dY8QtOfenNwN1YbeK8Q57SNbOGf4YOUeiJ8xiO6QFPyn7npPsxlBrXntabIQsYBLeO8fNW4
	XGQWpeSARHrpoiluscFw/IVS6gK+bIV8GDYPbcjH5HLbh5OVs4gMka5tb8hTwWNAESQSL7
X-Received: by 2002:a05:622a:454:b0:536:702c:f8e0 with SMTP id d75a77b69052e-56050a5161fmr47400711cf.49.1797531652854;
        Thu, 17 Dec 2026 10:20:52 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm50920381cf.15.2026.12.17.10.20.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:52 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v7 09/13] policycoreutils: fixfiles: honor fixfiles_exclude_dirs with -M
Date: Thu, 17 Dec 2026 13:20:26 -0500
Message-ID: <20261217182031.1937041-9-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
References: <20261217182031.1937041-1-stephen.smalley.work@gmail.com>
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
 .../tests/test_fixfiles_bind_mount_exclude.sh | 115 ++++++++++++++++++
 .../tests/test_fixfiles_exclude.sh            |  29 ++++-
 4 files changed, 165 insertions(+), 7 deletions(-)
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
index 76d6d88b39e0..3333567fa38c 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -311,13 +311,28 @@ umount_TMP_MOUNT() {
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
 	escape_pattern "$m"
-	${SETFILES} ${VERBOSE} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${ESCAPED_NAME}"
+	${SETFILES} ${VERBOSE} "${excludes[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${ESCAPED_NAME}"
 	umount "${TMP_MOUNT}${m}" || exit 1
 	rm -rf "${TMP_MOUNT}" || echo "Error cleaning up."
 }
@@ -383,10 +398,10 @@ case "$RESTORE_MODE" in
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
index 000000000000..80c8c8e7e2a7
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_bind_mount_exclude.sh
@@ -0,0 +1,115 @@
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
+for name in escape_pattern fix_labels_on_mountpoint; do
+	eval "$(sed -n "/^$name() {\$/,/^}\$/p" "$FIXFILES")"
+	type "$name" > /dev/null 2>&1 || fail "$name not found in $FIXFILES"
+	export -f "${name?}"
+done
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
index 80d724a44d4f..70f4aa47d43c 100755
--- a/policycoreutils/tests/test_fixfiles_exclude.sh
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -24,7 +24,7 @@ fail() {
 	exit 1
 }
 
-mkdir -p "$tmp/conf/targeted/contexts/files" "$tmp/bin" "$tmp/fs" \
+mkdir -p "$tmp/conf/targeted/contexts/files" "$tmp/bin" "$tmp/run" "$tmp/fs" \
 	"$tmp/fs/private[1]" "$tmp/fs/private1" "$tmp/fs/with space" \
 	"$tmp/fs/my-e dir" "$tmp/fs/dots/sub" "$tmp/fs/slashes" \
 	"$tmp/fs/peer " "$tmp/fs/peer" "$tmp/fs/blank " "$tmp/fs/blank" \
@@ -52,8 +52,9 @@ sed -e "s|^SELINUX_CONFDIRS=.*|SELINUX_CONFDIRS='$tmp/conf'|" \
 	-e "s|^RESTORECON=.*|RESTORECON='$tmp/bin/restorecon'|" \
 	-e "s|/proc/self/mounts)|'$tmp/mounts')|" \
 	-e 's|/usr/sbin/genhomedircon|/nonexistent|g' \
+	-e "s|mktemp -p /run|mktemp -p '$tmp/run'|" \
 	"$FIXFILES" > "$tmp/fixfiles"
-[ "$(grep -c -F "$tmp" "$tmp/fixfiles")" = 4 ] &&
+[ "$(grep -c -F "$tmp" "$tmp/fixfiles")" = 5 ] &&
 	grep -q -F "'$tmp/mounts')" "$tmp/fixfiles" &&
 	! grep -q genhomedircon "$tmp/fixfiles" ||
 	fail "cannot redirect $FIXFILES"
@@ -127,6 +128,27 @@ for name in "private[1]" "with space" "my-e dir" dots/sub slashes peer \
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
+# The name of the mount point is escaped there as well.
+mkdir "$tmp/fs/a[b] c"
+set_mounts "$tmp/fs/a[b] c"
+run -M check
+[[ $args == *"/fs/a\\[b\\] c]" ]] ||
+	fail "-M does not pass the mount point literally: $args"
+
 # Only the mounts that are excluded, or below an excluded directory, go.
 set_mounts "$tmp/fs/private1" "$tmp/fs/slashes" "$tmp/fs/dots" \
 	"$tmp/fs/dots/sub/mount"
@@ -168,6 +190,9 @@ for name in / // /. /./; do
 	run check
 	[[ $args == *"[-e][/]"*"file_contexts][$tmp/fs]" ]] ||
 		fail "wrong mounts are relabeled with $name excluded: $args"
+	run -M check
+	[[ $args != *"[-e]"* ]] ||
+		fail "-M with $name excluded skips a file system: $args"
 done
 
 # A link can lead to a name that ends with newlines, which is not its sibling.
-- 
2.56.1

