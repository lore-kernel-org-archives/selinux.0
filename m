Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797365400;
	b=X4GnHj6GhL1kG88H/3BNI2rvwAUSsvfRyVRiC8AK9yLmBvfApxFnE+ql6fwmDZvwCdLx
	 ep/81rE0gKEuQvVUIWqW7DHSF5CYvNOAM0+43bEJFZlrKTLPx+LD7AK6uj9yEaWsmNqqs
	 S+Xl2nHVYdWy5HTAHZS77WvEgbeRI7htwe6DIxwiVRTCNN+87YceplnYFeme/WPEpxqrK
	 4so1NPxuKjNOuAEhT/Bmw3d8lZwTEZqABU353xwxxMTfp1fZcO7jNlAsIwkZ/blswKiFb
	 OzHQkaRWurXr7GFzGUyVxRnnhDy6FvjI0HcveFl4XBfQSr9vjF2lRBLEuidAOwTUVnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797365400;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Y+a55R3fia7PvJS+gHQZYmLlw6WS6hDxgOVKtI+3lig=;
	b=3dspxc+lWwSfBstjcs/s8tX6qzF/0BOj1NzqsP52Jnb1uAnKjo21qWGHcLeYgIfzFXbG
	 /UvdHRy9Txb03yEx4D1MydEQZ0IJ61tXK7CHkr4/1Dq7gZl2BH6jArrDowYU2Z9yeiX+K
	 riPeVFEH6Wl94XLqnFCwKPULbAtWJs6iaiPGjBSu8CwLAnYZEQU4M/ZGg3oc0H2NONOLY
	 iVAeYmKZd7XQYTpKFviRi/q/2pdEN10B5OIyAYA7enJabQu/r0QurESCT2aLEecjrij1y
	 AlviJhUkwhpFeFKP0LbSjDc2XoZ/5BMJ/7Di8V/O5E9cXQjc1Y7D/QFu/qF68juzVEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPR1NNC0;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1A37606A31F
	for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 20:09:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1A37606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sPR1NNC0
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-93f2049ea7aso81831985a.2
        for <selinux@vger.kernel.org>; Tue, 15 Dec 2026 12:09:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797365399; x=1797970199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y+a55R3fia7PvJS+gHQZYmLlw6WS6hDxgOVKtI+3lig=;
        b=sPR1NNC0Le9pPgGIsHvRHfAxqpIi2SxSLdX91ORnVPN1YaIr+lDdVsNtBF4mDRLync
         gpUDKVDM3rBm99Prm+h/0pDhLUA+Z8C+Cp5CeztvJQswawTD1DNsN3lyZlc1/q3XT+kw
         6y2h+OJJpLlhXlwDqt+cDoUwg+2vs+XRc7bAPr60DmZXV0nebDubwxiPjoKtKsu/0qiN
         Dklh9fO8kZX8s1CqjLF3Y0uZa1jsmu1eMabu7O91npLLpXBbN0MIuQYQdhBQR5lqp9/A
         3/U763oW66i4Js6E3FpKi+OSk5sdqWbC9m0HxCkyZidjO4FUDNmKN9DszxW6emqgh6Ta
         SGGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797365399; x=1797970199;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Y+a55R3fia7PvJS+gHQZYmLlw6WS6hDxgOVKtI+3lig=;
        b=mLOKBgr5yuskQC/HDrzPA2Grb1764X63CVc+BvKR5e34lvRQ/L3lkxen0GEUKsxjDF
         KxOc3AJQBfsPoABzOm+dx1sQeWU5mcAUtxpT++GCmieUPsv/tuOXfLsu8f0en50szglG
         ySJtpUSuBJHht44kAdWMqnDFfL2PSBQ5dZdD5dub0o7Lf7pUaljswjpQALT3RxJkokwj
         20FbNp5uLiwcGcYg8v4hPiP59a0GFaeDxkMp2Fol655ejAoskUsolkUac2nGIJyIR+rx
         mTcFqzOF2zcB2BcvvKhaWNkHqnyw+uV19/pL8l5g+Tc4Y5HzB06TQ/FevxB2e48w51eU
         ns+w==
X-Gm-Message-State: AB4q+uH0ZONhf4pvITpdCH2Uhsq9cWo4eYq14kJHhxzDLq7k2kHmJH/b
	jsPYvWnuLXIGwD/EXALpRSa67LzdBc0V21irX6OG/wbKAxX7QH81RB+X9V+/aRdg
X-Gm-Gg: AZFdTZe31uEg/UCItwx0h/8Cs6L6JkeMnRfjQ8C1UsnUQKqIHqiVfJS+iVU5WVManEG
	v2Txcre/2zdQHFIoRWYiK5Wifld3NJo0AgD10Sq80PQFfMC5AR0gEtkm5/zNwfEmk7qR2Yb5wHI
	ZZMxwfpUAF6zc9iNx7QY0zim9TWCOO7sVzWCB4PxiIr4hsgChyCJZL6TF41/cVE2iYGhQqJjIFj
	LgtrDPUpnX9mxDh8SAxqxKaeekqWOJ+SHe6Ejh1vlUGPNiBlcdJl+XdU7mvNQCAZel547n2TNiw
	1hDEhDdMdgne8TN40+2VmEENIgoIXC+Z2FvWbDNhBjCZ6wLA7QQeoVY/1Me+16zIMHjXXIjSXb4
	Ow4s9lFHzDDmfzYw1q75u1Mkf1DYDFwK/JlmTPEaerkeWgUUEQvS7jzurzJtATZ/5QGaQWN2wus
	476SWGyxS4UP11OH5OtILNRFppYPjlG3M8TGV08j6H0rU+XT8LD3X2/SlUGnUnWRjzZRTewn7OA
	+UeOBJnEhHVNAtQj97NNGDj69dzuMgbJ6UdsUigprxF5npradk0bX8G0z8mxWzcpfTf8TLwKDEZ
	rfCLC4UQjihRFbeLGI66KXuxp07BtNFyQi9/XQ8nyGtTn1M8hg3aIiDVEQJCBtmJVYXWXTsQpmj
	GQv86cIcVJFuFwZrIGe4L+6LgKBghp3HETbPVkBxiVZynzf1DfdVQI5qafUuzU1yCwlzR0D6CBK
	nXRjFNuTtlF/9vWkB9R7UOooQwWiAqM2lZwYskK1erS9fL2WTIsi11j4U1KV1hsyLALpmT
X-Received: by 2002:a05:620a:5411:10b0:93f:17e6:6ee2 with SMTP id af79cd13be357-94d43fdc585mr42241885a.6.1797365398648;
        Tue, 15 Dec 2026 12:09:58 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94d3f26c51csm23112685a.36.2026.12.15.12.09.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 12:09:58 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 08/42] policycoreutils: fixfiles: take fixfiles_exclude_dirs literally
Date: Tue, 15 Dec 2026 15:09:03 -0500
Message-ID: <20261215200938.397364-8-stephen.smalley.work@gmail.com>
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

Except with -N and -B, fixfiles collects the directories listed in
fixfiles_exclude_dirs in a string of -e options and expands it unquoted.
A name with a blank is split, and one with globbing characters is
replaced by the names that match it: with private[1] excluded and a
directory private1 next to it, setfiles and restorecon relabel the former
and skip the latter. filesystems_to_relabel() drops the wrong mount in
the same way, and also breaks names that contain "-e ".

Use the array that -N and -B already use in all modes, always quoted.
Nothing can depend on the globbing: an entry that does not name a
directory literally has always been skipped.

setfiles and restorecon compare the excluded directories with the paths
they walk, where redundant slashes and "." components do not occur. Drop
these from the entries, so that e.g. /srv//data and /srv/./data work.
".." and symbolic links are still not resolved.

Add a test that runs fixfiles with stand-ins for setfiles and restorecon
and checks their arguments.

Fixes: 275560b2a380 ("policycoreutils: fixfiles: introduce /etc/selinux/fixfiles_exclude_dirs")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   1 +
 policycoreutils/scripts/fixfiles              |  99 ++++++++-------
 .../tests/test_fixfiles_exclude.sh            | 113 ++++++++++++++++++
 3 files changed, 169 insertions(+), 44 deletions(-)
 create mode 100755 policycoreutils/tests/test_fixfiles_exclude.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 9186a9efe909..d33a19055986 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -12,3 +12,4 @@ all install relabel clean:
 	done
 
 test:
+	bash ./tests/test_fixfiles_exclude.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index bc876bb9b971..a8a9bfba2652 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -77,10 +77,28 @@ selinux_resolve() {
     return 1
 }
 
+#
+# Drop redundant slashes and "." components, so that a name can be compared
+# with the ones setfiles, restorecon and find walk.
+#
+normalize_path() {
+    local p=$1/
+    while [[ $p == *//* || $p == */./* ]]; do
+	p=${p//\/.\//\/}
+	p=${p//\/\//\/}
+    done
+    [ "$p" = / ] || p=${p%/}
+    printf '%s' "$p"
+}
+
+#
+# Set the array EXCLUDE_PATHS to the directories listed in
+# fixfiles_exclude_dirs.  Always expand it quoted: the names may contain
+# blanks and globbing characters.
+#
 exclude_dirs_from_relabelling() {
-    local f i p
+    local f i
     EXCLUDE_PATHS=()
-    exclude_from_relabelling=
     f=$(selinux_resolve fixfiles_exclude_dirs) || return 0
     while read -r i || [ -n "$i" ]
     do
@@ -91,19 +109,19 @@ exclude_dirs_from_relabelling() {
 	[[ "${i}" =~ ^[[:blank:]]*# ]] && continue
 	[[ ! "${i}" =~ ^/.* ]] && continue
 	[[ ! -d "${i}" ]] && continue
-	# Legacy callers expand this string unquoted. Keep the file's
-	# spelling, including a trailing slash, so private[1]/ does not
-	# match the sibling file private1.
-	exclude_from_relabelling="$exclude_from_relabelling -e $i"
-	# The array is quoted. Drop every trailing slash, but leave "/"
-	# alone. One slash would turn /// into // and private// into private/.
-	p=$i
-	while [[ $p != / && $p == */ ]]; do
-		p=${p%/}
-	done
-	EXCLUDE_PATHS+=("$p")
+	EXCLUDE_PATHS+=("$(normalize_path "$i")")
     done < "$f"
-    echo "$exclude_from_relabelling"
+}
+
+#
+# Set the array EXCLUDE_ARGS to the options that exclude EXCLUDE_PATHS.
+#
+set_exclude_args() {
+    local e
+    EXCLUDE_ARGS=()
+    for e in "${EXCLUDE_PATHS[@]}"; do
+	EXCLUDE_ARGS+=(-e "$e")
+    done
 }
 
 #
@@ -143,15 +161,6 @@ if [ ! -z "$FILESYSTEMSRO" ]; then
 fi
 }
 
-#
-# Log directories excluded from relabelling by configuration file
-#
-LogExcluded() {
-for i in ${EXCLUDEDIRS//-e / }; do
-    echo "skipping the directory $i"
-done
-}
-
 #
 # Log exclude paths without word-splitting or globbing the names.
 #
@@ -172,9 +181,8 @@ filesystems_to_relabel() {
     result=
     for m in ${FILESYSTEMSRW}; do
         skip=
-        for e in ${EXCLUDEDIRS//-e /}; do
-            e="${e%/}"
-            [ -z "$e" ] && e=/
+        for e in "${EXCLUDE_PATHS[@]}"; do
+            # An excluded / only covers the root mount
             case "$m" in
             "$e"|"$e"/*)
                 skip=1
@@ -221,15 +229,15 @@ newer() {
     DATE=$1
     shift
     LogReadOnly
-    local -a prune=() exclude_args=()
+    local -a prune=()
     local e m rc=0 status
     for e in "${EXCLUDE_PATHS[@]}"; do
 	prune+=(-path "$(escape_find_path "$e")" -prune -o)
-	exclude_args+=(-e "$e")
     done
+    set_exclude_args
     for m in ${FILESYSTEMSRW}; do
 	mount_excluded "$m" && continue
-	find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | ${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} "${exclude_args[@]}" "$@" -i -0 -f -
+	find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | ${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} "${EXCLUDE_ARGS[@]}" "$@" -i -0 -f -
 	# Without pipefail this is restorecon's status. Keep the last
 	# failure so a later mount cannot reset it.
 	status=$?
@@ -243,11 +251,12 @@ newer() {
 # run restorecon on all files affected by the differences.
 #
 diff_filecontext() {
-EXCLUDEDIRS="`exclude_dirs_from_relabelling`"
+exclude_dirs_from_relabelling
 for i in /sys /proc /mnt /var/tmp /var/lib/BackupPC /home /root /tmp; do
-    [ -e $i ]  && EXCLUDEDIRS="${EXCLUDEDIRS} -e $i";
+    [ -e $i ]  && EXCLUDE_PATHS+=("$i")
 done
-LogExcluded
+LogExcludedPaths
+set_exclude_args
 
 if [ -f ${PREFC} -a -x /usr/bin/diff ]; then
 	TEMPFILE=`mktemp`
@@ -278,7 +287,7 @@ if [ -f ${PREFC} -a -x /usr/bin/diff ]; then
 		  esac;
 	       fi;
 	    done |
-	${RESTORECON} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -i -R -f -;
+	${RESTORECON} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -i -R -f -;
 	rm -f ${TEMPFILE} ${PREFCTEMPFILE}
 fi
 }
@@ -297,11 +306,12 @@ umount_TMP_MOUNT() {
 	exit 130
 }
 
+# The arguments are passed on to setfiles.
 fix_labels_on_mountpoint() {
 	test -z ${TMP_MOUNT+x} && echo "Unable to find temporary directory!" && exit 1
 	mkdir -p "${TMP_MOUNT}${m}" || exit 1
 	mount --bind "${m}" "${TMP_MOUNT}${m}" || exit 1
-	${SETFILES} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${m}"
+	${SETFILES} ${VERBOSE} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${m}"
 	umount "${TMP_MOUNT}${m}" || exit 1
 	rm -rf "${TMP_MOUNT}" || echo "Error cleaning up."
 }
@@ -317,7 +327,7 @@ shift
 
 # [-B | -N time ]
 if [ -n "$BOOTTIME" ]; then
-	exclude_dirs_from_relabelling >/dev/null
+	exclude_dirs_from_relabelling
 	LogExcludedPaths
 	newer "$BOOTTIME" "$@"
 	return
@@ -325,23 +335,24 @@ fi
 
 # -C PREVIOUS_FILECONTEXT
 if [ "$RESTORE_MODE" == PREFC ]; then
-	diff_filecontext $*
+	diff_filecontext "$@"
 	return
 fi
 
 [ -x /usr/sbin/genhomedircon ] && /usr/sbin/genhomedircon
 
-EXCLUDEDIRS="`exclude_dirs_from_relabelling`"
-LogExcluded
+exclude_dirs_from_relabelling
+LogExcludedPaths
+set_exclude_args
 
 case "$RESTORE_MODE" in
     RPMFILES)
 	for i in `echo "$RPMFILES" | sed 's/,/ /g'`; do
-	    rpmlist $i | ${RESTORECON} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -i -R -f -
+	    rpmlist $i | ${RESTORECON} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -i -R -f -
 	done
     ;;
     FILEPATH)
-	${RESTORECON} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -R -- "$FILEPATH"
+	${RESTORECON} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -R -- "$FILEPATH"
     ;;
     *)
 	if [ -n "${FILESYSTEMSRW}" ]; then
@@ -353,18 +364,18 @@ case "$RESTORE_MODE" in
             echo "${OPTION}ing `echo ${FILESYSTEMS_TO_RELABEL}`"
 
 	    if [ -z "$BIND_MOUNT_FILESYSTEMS" ]; then
-	        ${SETFILES} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} $* -q ${THREADS} ${FC} ${FILESYSTEMS_TO_RELABEL}
+	        ${SETFILES} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} "$@" -q ${THREADS} ${FC} ${FILESYSTEMS_TO_RELABEL}
 	    else
 	        # we bind mount so we can fix the labels of files that have already been
 	        # mounted over
 	        for m in `echo $FILESYSTEMS_TO_RELABEL`; do
 	            TMP_MOUNT="$(mktemp -p /run -d fixfiles.XXXXXXXXXX)"
-	            export SETFILES VERBOSE EXCLUDEDIRS FORCEFLAG DIGESTFLAG THREADS FC TMP_MOUNT m
+	            export SETFILES VERBOSE FORCEFLAG DIGESTFLAG THREADS FC TMP_MOUNT m
 	            if type unshare &> /dev/null; then
-	                unshare -m bash -c "fix_labels_on_mountpoint $*" || exit $?
+	                unshare -m bash -c 'fix_labels_on_mountpoint "$@"' bash "${EXCLUDE_ARGS[@]}" "$@" || exit $?
 	            else
 	                trap umount_TMP_MOUNT EXIT
-	                fix_labels_on_mountpoint $*
+	                fix_labels_on_mountpoint "${EXCLUDE_ARGS[@]}" "$@"
 	                trap EXIT
 	            fi
 	        done;
diff --git a/policycoreutils/tests/test_fixfiles_exclude.sh b/policycoreutils/tests/test_fixfiles_exclude.sh
new file mode 100755
index 000000000000..e12f1d3e9be3
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -0,0 +1,113 @@
+#!/bin/bash
+#
+# Check that fixfiles passes the directories in fixfiles_exclude_dirs to
+# setfiles and restorecon literally, whatever characters they contain, and
+# in the form that these compare with the paths they walk.
+#
+# Run a copy of fixfiles that reads a scratch configuration, finds scratch
+# mount points and runs stand-ins that record their arguments.
+#
+set -u
+
+FIXFILES=${FIXFILES:-./scripts/fixfiles}
+tmp=$(mktemp -d "${TMPDIR:-/tmp}/fixfiles-exclude.XXXXXX") || exit 1
+trap 'rm -rf "$tmp"' EXIT
+
+fail() {
+	echo "FAIL: $*" >&2
+	exit 1
+}
+
+mkdir -p "$tmp/conf/targeted/contexts/files" "$tmp/bin" "$tmp/fs" \
+	"$tmp/fs/private[1]" "$tmp/fs/private1" "$tmp/fs/with space" \
+	"$tmp/fs/my-e dir" "$tmp/fs/dots/sub" "$tmp/fs/slashes"
+echo '/.* system_u:object_r:default_t:s0' > \
+	"$tmp/conf/targeted/contexts/files/file_contexts"
+echo '/old system_u:object_r:default_t:s0' > "$tmp/previous"
+
+# Record each argument in brackets, so that split names show.
+for name in setfiles restorecon; do
+	cat > "$tmp/bin/$name" <<-EOF
+	#!/bin/bash
+	printf '[%s]' "\$@" >> "$tmp/args"
+	echo >> "$tmp/args"
+	EOF
+done
+printf '#!/bin/bash\necho "0 /some/file"\n' > "$tmp/bin/rpm"
+chmod +x "$tmp/bin/"*
+export PATH="$tmp/bin:$PATH"
+
+sed -e "s|^SELINUX_CONFDIRS=.*|SELINUX_CONFDIRS='$tmp/conf'|" \
+	-e "s|^SETFILES=.*|SETFILES='$tmp/bin/setfiles'|" \
+	-e "s|^RESTORECON=.*|RESTORECON='$tmp/bin/restorecon'|" \
+	-e 's|^FILESYSTEMSRW=.*|FILESYSTEMSRW=$MOUNTS|' \
+	-e 's|^FILESYSTEMSRO=.*|FILESYSTEMSRO=|' \
+	-e 's|/usr/sbin/genhomedircon|/nonexistent|g' \
+	"$FIXFILES" > "$tmp/fixfiles"
+[ "$(grep -c -F "$tmp" "$tmp/fixfiles")" = 3 ] &&
+	grep -q -F 'FILESYSTEMSRW=$MOUNTS' "$tmp/fixfiles" &&
+	! grep -q genhomedircon "$tmp/fixfiles" ||
+	fail "cannot redirect $FIXFILES"
+
+# run OPTION... - run fixfiles with stdout in $out and the recorded
+# arguments in $args
+run() {
+	rm -f "$tmp/args"
+	out=$(bash "$tmp/fixfiles" "$@" < /dev/null 2>&1) ||
+		fail "fixfiles $*: $out"
+	args=$(cat "$tmp/args" 2>/dev/null) || fail "fixfiles $* ran nothing"
+}
+
+cat > "$tmp/conf/fixfiles_exclude_dirs" <<EOF
+# a comment
+relative
+$tmp/fs/missing
+$tmp/fs/private[1]
+$tmp/fs/with space
+$tmp/fs/my-e dir/
+$tmp/.//fs/././dots//sub/.
+$tmp///fs/slashes///
+EOF
+excludes="[-e][$tmp/fs/private[1]][-e][$tmp/fs/with space]"
+excludes+="[-e][$tmp/fs/my-e dir][-e][$tmp/fs/dots/sub][-e][$tmp/fs/slashes]"
+export MOUNTS="$tmp/fs"
+
+count=0
+check() {
+	run "$@"
+	[[ $args == *"$excludes"* ]] ||
+		fail "fixfiles $*: expected $excludes, got $args"
+	[[ $args != *private1* ]] || fail "fixfiles $*: excluded private1: $args"
+	count=$((count + 1))
+}
+
+check check
+check check "$tmp/fs"
+check -R some-package check
+check -N 2000-01-01 check
+if [ -x /usr/bin/diff ]; then
+	check -C "$tmp/previous" check
+fi
+
+run check
+for name in "private[1]" "with space" "my-e dir" dots/sub slashes; do
+	grep -q -x -F "skipping the directory $tmp/fs/$name" <<< "$out" ||
+		fail "$name is not reported: $out"
+done
+
+# Only the mounts that are excluded, or below an excluded directory, go.
+MOUNTS="$tmp/fs/private1 $tmp/fs/slashes $tmp/fs/dots $tmp/fs/dots/sub/mount"
+run check
+[[ $args == *"file_contexts][$tmp/fs/private1][$tmp/fs/dots]" ]] ||
+	fail "wrong mounts are relabeled: $args"
+
+# An excluded / is only the root mount, however it is spelled.
+for name in / // /. /./; do
+	echo "$name" > "$tmp/conf/fixfiles_exclude_dirs"
+	MOUNTS="/ $tmp/fs"
+	run check
+	[[ $args == *"[-e][/]"*"file_contexts][$tmp/fs]" ]] ||
+		fail "wrong mounts are relabeled with $name excluded: $args"
+done
+
+echo "PASS: fixfiles excludes directories literally in $count modes"
-- 
2.56.1

