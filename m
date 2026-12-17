Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522145;
	b=0bvkm1H+IZH6FgVf9ANXuLm7aXWa6ETzPsBuXplayi5P7jRnHglWAKtZGG4+QQed0NuK
	 9iHMkU6k2+toLqXZo3XmrbTX7UockpUAQyNRKAx+xLeaDL+lJ+yDFsCrczmlmcBucaMsD
	 PQJPyjEpgqZq8dDE5REmnzl8RhSFzCtPfemMrXuTbT5j71ncHG9k8CYmi8FF7MRM8ZUEb
	 /HJ452FqqAaZmMlRlHx8VJauIW1Jc/OvIAAVLuE9+PyxZxb03eMERqf+vRb8LTP8IJiV0
	 SdPJtGs1pVbipjUX8LnrrvnKFXQfwm/1mU7gOSfV+y0dx/5446LpvHso3N9qzV0E8/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522145;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qKZ0QweqrcBx2tfG3iguz02/TAAUsfGtO0ExRulnv+g=;
	b=PVVL2xJYnIifGkb4eKW71wNRDVnHsgMagkrPX6AgZzPkBR7mxLDeOQy1SeB3SXPXAuFE
	 ZiPCzwTAAYteACtrO2j0MFjbI/dvyNAx7IYeEhVbiYj2W325kbib66aVPbSJGukAasWCi
	 uAwa1GML971q+pfsjZ78OajTMQUyikw+3qcUtPU/eEMvcto3cUnIFc1uv+Qn+0212Dpb3
	 lVs/r98ck+t08A8gTMa+h4Ff6Ixe2erxrOtqFLDcHw/8sbSNz+pk/DbQ+XZeaonlyxpOA
	 WJ9QdsEHTZgORTNNZ0WZA+oIQKV0mVqLt51Rr+RAFusWk8Uo4nFB5PZVhdY4iOcovqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi5RCeuj;
	arc=none smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03D3C606A33C
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:42:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03D3C606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qi5RCeuj
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-921cf98f9e4so3448256d6.3
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:42:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522144; x=1798126944; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qKZ0QweqrcBx2tfG3iguz02/TAAUsfGtO0ExRulnv+g=;
        b=qi5RCeuj498gLWYsY1XiIesMOuGJ4HAuwHS7fIXc/QmyhzZY1M/InM1nmaVY8WHWNH
         TnXnZOIgbvmhunVqormcCorm/zt5qEk1EYTarpOprgwapAv/opEVcYANMa8i5LpWb90h
         cyYCjkWBwPL0tRn3uTOZ6ZRJA+MJAJeecKUCIsopLJ8qKvi69AF87c4e+bkK8sDwfX/z
         KnODE4MZgebDdj6LIYenXfXT0vDQyLBWpHSWPYQTSGLkWHb8LIU8BrRswl3BJH8/gvxq
         HLs1MPGBkUlWB3W/e1NHlasFm35Z/RaHUmIQLzi52DVHKl8hXwE6PNu/iGVFuJJrskOF
         hhIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522144; x=1798126944;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qKZ0QweqrcBx2tfG3iguz02/TAAUsfGtO0ExRulnv+g=;
        b=Y0jEbncUJwui3yJqbToosu+MMobDJNFEDosNhpyiuZXqQtsMshBVDZ7D36WYf06oMC
         Mhrp/tdfUJf3sihXYAI6PH9PJ2MCpmfJRQFrwrJAd8nBxd7ejUZ1ZKMhttikHtGAbFjK
         7YoS53NDJaiGQyuT9KadO47hKUvO5CdJ39osF4sDpaZ8tlsPeg4u3XJyZ9a8v4laHZxg
         Ft4CzX2tDATWAtFYTuORlat1xi8dtZ4KvXPVJXPCe5k03cAn+qGFSMk4gZu8/OuV23je
         9adQ5b5VbGSQAEvGhAsWOYUbVpZvdUWERx96XN1hO0tD9UPqVGNKNtQaTKaEjCnq8RhM
         PzKw==
X-Gm-Message-State: AB4q+uGSkUi/XRm+f+C9sunXhePrO5KvElTntXmT2Zx3UxOQKG1bDNzh
	P7noufOQsl9rKEmtWZQOo7WZRyyIKfrDQCMYfEjQ/ucZhKEMeeNrk4lyrPxRVqh8
X-Gm-Gg: AZFdTZfBXd0Q0ZzGsdLkWuS6QwcW0TnYy7I3pbsTgLyc+GopgQKdvhUrA/yccuVC0A3
	BgaPw+vsfdpLkaF19PEJZ8etjSVzCSiWq67Obcp/ZlMON7CD2qqG1S5RtjQxDjqeJfv6NWNQxBQ
	vsKSdkdO7Nvju6UYH20nAyX3CURsv/i0/trIEgpOhXmUNlW8pr09igOfn9Jr30xUfuYLfgmcOTO
	KXgG/S8yELhX2GFd9TZpKQg4KXTJN0ChffUmqeLRGUM2Ut8ofyQvZoffzXY+tOl3t7hD34/3FAH
	dE06XKHTsVI8GafR0pq05EI5tKZfZh5kPw0l97MZO9AwA3i6vnn3z8jE7LFHrYKkUCy6oTbjIPe
	b0z3j0ijxNTB/tBhIwv6duYPAU46cjW6KJK8XIvBDGg7S8TMHJ096Tr7p9VrTRWvF8zJ7kwSp7b
	H09PszXHXUz/511GHH5o2wUJxZqWic3HjeMbxhnr/hwsBRPLqLvqb/4u2Q7KS+WrAHBZYcU2Ljs
	BtVKohJphxb36JEc5m37ZcvhacPNCmuimOQTNe7KlHlK5M1qQB3pfNNNABx2VE4G8qP1zEKE2/E
	hIRzi4OG+vO+4FezcZt52Xe972AXwarqYfyiWxpZ+Ojygg44KzxvYnm4grtSbNceaKvLOLEnTVN
	hTY03NnFD+fxMAv3NqLxuU5W8wpnFMTLChxheh8vZWBLCZHJs38ctkcW7sUHCpkEPJd5Lxy1mWC
	cX1DFvY7f++nGbLUi7/KMN37uPn/zaPlBMls6OQHiO6pLKpq9oSIY73RhHkUuUpaUkyUt/mg==
X-Received: by 2002:ad4:5c47:0:b0:924:5280:fd95 with SMTP id 6a1803df08f44-92453213e07mr46024766d6.0.1797522143521;
        Thu, 17 Dec 2026 07:42:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9243586fee6sm46795566d6.42.2026.12.17.07.42.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:42:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v6 01/12] policycoreutils: fixfiles: take fixfiles_exclude_dirs literally
Date: Thu, 17 Dec 2026 10:41:56 -0500
Message-ID: <20261217154207.1621860-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

The mount points have the same problem. They are kept in strings that are
expanded unquoted, and in the notation of /proc/self/mounts, where a blank
is written as \040. An excluded mount point "with space" is therefore not
recognized as excluded, and setfiles is told to relabel "with\040space"
instead, which is a different directory if it exists. Read the mount table
once, decode the names and keep them in arrays. setfiles expands its
arguments with glob(3), so escape the pattern characters for it, as for
find -path. The options of a mount are now taken from its own line, rather
than from any line that contains the name of the mount point.

Blanks around a name in fixfiles_exclude_dirs are still ignored, as they
are more likely left there by accident than part of the name. A name that
does end with a blank can be given with a slash after it. Say so in
fixfiles(8).

setfiles and restorecon compare the excluded directories with the canonical
pathnames that they walk. An entry such as /srv//data or /srv/./data, or one
that leads through a symbolic link, is therefore ignored, although fixfiles
prints that it skips the directory. Resolve the entries with realpath(1).

Add a test that runs fixfiles with a scratch mount table and stand-ins for
setfiles and restorecon and checks their arguments.

Fixes: 275560b2a380 ("policycoreutils: fixfiles: introduce /etc/selinux/fixfiles_exclude_dirs")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/Makefile                      |   1 +
 policycoreutils/scripts/fixfiles              | 220 ++++++++++--------
 policycoreutils/scripts/fixfiles.8            |   6 +-
 .../tests/test_fixfiles_exclude.sh            | 173 ++++++++++++++
 4 files changed, 299 insertions(+), 101 deletions(-)
 create mode 100755 policycoreutils/tests/test_fixfiles_exclude.sh

diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index 37fdd4cee30f..897065a4f680 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -12,4 +12,5 @@ all install relabel clean:
 	done
 
 test:
+	bash ./tests/test_fixfiles_exclude.sh
 	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index 02df2e5aca30..779a69f00e22 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -36,34 +36,48 @@ function useseclabel {
 }
 
 #
-# Get all mount points that support labeling.  Use the 'seclabel' field if it
-# is available.  Else fall back to known fs types which likely support xattrs
-# and we know were not context mounted.
-#
-get_all_labeled_mounts() {
-FS="`cat /proc/self/mounts | sort | uniq | awk '{print $2}'`"
-for i in $FS; do
-	if [ `useseclabel` -ge 0 ]
-	then
-		grep -F " $i " /proc/self/mounts | awk '{print $4}' | grep -E --silent '(^|,)seclabel(,|$)' && echo $i
-	else
-		grep -F " $i " /proc/self/mounts | grep -v "context=" | grep -E --silent '(ext[234]| ext4dev | gfs2 | xfs | jfs | btrfs )' && echo $i
-	fi
-done
-}
-
-get_rw_labeled_mounts() {
-FS=`get_all_labeled_mounts | sort | uniq`
-for i in $FS; do
-	grep -F " $i " /proc/self/mounts | awk '{print $4}' | grep -E --silent '(^|,)rw(,|$)' && echo $i
-done
+# Set DECODED_NAME to a name from /proc/self/mounts, where the kernel writes
+# blanks, newlines and backslashes as octal escapes.  The backslash comes
+# last, so that its result is not taken for the start of another escape.
+#
+decode_mount_name() {
+    DECODED_NAME=${1//\\040/ }
+    DECODED_NAME=${DECODED_NAME//\\011/$'\t'}
+    DECODED_NAME=${DECODED_NAME//\\012/$'\n'}
+    DECODED_NAME=${DECODED_NAME//\\134/\\}
 }
 
-get_ro_labeled_mounts() {
-FS=`get_all_labeled_mounts | sort | uniq`
-for i in $FS; do
-	grep -F " $i " /proc/self/mounts | awk '{print $4}' | grep -E --silent '(^|,)ro(,|$)' && echo $i
-done
+#
+# Set the arrays FILESYSTEMSRW and FILESYSTEMSRO to the mount points that
+# support labeling.  Use the 'seclabel' field if it is available.  Else fall
+# back to known fs types which likely support xattrs and we know were not
+# context mounted.  Always expand the arrays quoted: the names may contain
+# blanks and globbing characters.
+#
+get_labeled_mounts() {
+    local dev dir type opts rest seclabel lastrw= lastro=
+    FILESYSTEMSRW=()
+    FILESYSTEMSRO=()
+    seclabel=$(useseclabel)
+    # Sorted by mount point, so that repeated ones are next to each other.
+    # Not with <(...), which needs /dev/fd: a chroot may lack it.
+    while read -r dev dir type opts rest; do
+	if [ "$seclabel" -ge 0 ]; then
+	    [[ ,$opts, == *,seclabel,* ]] || continue
+	else
+	    [[ $opts != *context=* ]] || continue
+	    [[ $type =~ ^(ext[234]|ext4dev|gfs2|xfs|jfs|btrfs)$ ]] || continue
+	fi
+	decode_mount_name "$dir"
+	if [[ ,$opts, == *,rw,* && $dir != "$lastrw" ]]; then
+	    FILESYSTEMSRW+=("$DECODED_NAME")
+	    lastrw=$dir
+	fi
+	if [[ ,$opts, == *,ro,* && $dir != "$lastro" ]]; then
+	    FILESYSTEMSRO+=("$DECODED_NAME")
+	    lastro=$dir
+	fi
+    done <<< "$(LC_ALL=C sort -k2,2 /proc/self/mounts)"
 }
 
 SELINUX_CONFDIRS="/etc/selinux /usr/lib/selinux"
@@ -77,11 +91,18 @@ selinux_resolve() {
     return 1
 }
 
+#
+# Set the array EXCLUDE_PATHS to the directories listed in
+# fixfiles_exclude_dirs.  Always expand it quoted: the names may contain
+# blanks and globbing characters.  The names are canonical, so that they can
+# be compared with the mount points and the ones setfiles, restorecon and find
+# walk, also below the temporary root of -M.
+#
 exclude_dirs_from_relabelling() {
     local f i p
     EXCLUDE_PATHS=()
-    exclude_from_relabelling=
     f=$(selinux_resolve fixfiles_exclude_dirs) || return 0
+    # read drops the blanks around a name.  They are hardly ever intended.
     while read -r i || [ -n "$i" ]
     do
 	# skip blank line and comment
@@ -91,19 +112,20 @@ exclude_dirs_from_relabelling() {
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
+	p=$(realpath -- "$i") || p=$i
 	EXCLUDE_PATHS+=("$p")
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
@@ -121,8 +143,7 @@ RESTORE_MODE=""
 BIND_MOUNT_FILESYSTEMS=""
 SETFILES=/sbin/setfiles
 RESTORECON=/sbin/restorecon
-FILESYSTEMSRW=`get_rw_labeled_mounts`
-FILESYSTEMSRO=`get_ro_labeled_mounts`
+get_labeled_mounts
 SELINUXTYPE="targeted"
 SELINUXCONFIG=$(selinux_resolve config)
 if [ -n "$SELINUXCONFIG" ]; then
@@ -137,21 +158,12 @@ fi
 # Log all Read Only file systems
 #
 LogReadOnly() {
-if [ ! -z "$FILESYSTEMSRO" ]; then
+if [ "${#FILESYSTEMSRO[@]}" -gt 0 ]; then
     echo "Warning: Skipping the following R/O filesystems:"
-    echo "$FILESYSTEMSRO"
+    printf '%s\n' "${FILESYSTEMSRO[@]}"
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
@@ -163,43 +175,41 @@ LogExcludedPaths() {
 }
 
 #
-# Drop mount points that are excluded, or that sit under an excluded
-# directory, from the list printed and passed to setfiles.  -e is still
-# passed so the same paths are skipped if reached from a parent mount.
+# Set the array FILESYSTEMS_TO_RELABEL to the mount points to print and pass
+# to setfiles: those that are not excluded and do not sit under an excluded
+# directory.  -e is still passed so the same paths are skipped if reached
+# from a parent mount.
 #
 filesystems_to_relabel() {
-    local m e skip result
-    result=
-    for m in ${FILESYSTEMSRW}; do
-        skip=
-        for e in ${EXCLUDEDIRS//-e /}; do
-            e="${e%/}"
-            [ -z "$e" ] && e=/
+    local m e
+    FILESYSTEMS_TO_RELABEL=()
+    for m in "${FILESYSTEMSRW[@]}"; do
+        for e in "${EXCLUDE_PATHS[@]}"; do
+            # An excluded / only covers the root mount
             case "$m" in
             "$e"|"$e"/*)
-                skip=1
-                break
+                continue 2
                 ;;
             esac
         done
-        [ -n "$skip" ] && continue
-        result="${result} ${m}"
+        FILESYSTEMS_TO_RELABEL+=("$m")
     done
-    echo "${result# }"
 }
 
 #
-# Escape find -path metacharacters so the exclude entry stays a literal path.
+# Set ESCAPED_NAME to a name with the pattern metacharacters escaped, so that
+# it stays a literal path for find -path and for setfiles, which expands its
+# arguments with glob(3).
 #
-escape_find_path() {
-	local p=$1
-	p=${p//\\/\\\\}
-	p=${p//\*/\\*}
-	p=${p//\?/\\?}
-	p=${p//\[/\\[}
-	p=${p//\]/\\]}
-	printf '%s' "$p"
+escape_pattern() {
+	ESCAPED_NAME=${1//\\/\\\\}
+	ESCAPED_NAME=${ESCAPED_NAME//\*/\\*}
+	ESCAPED_NAME=${ESCAPED_NAME//\?/\\?}
+	ESCAPED_NAME=${ESCAPED_NAME//\[/\\[}
+	ESCAPED_NAME=${ESCAPED_NAME//\]/\\]}
+	ESCAPED_NAME=${ESCAPED_NAME//\{/\\\{}
 }
+export -f escape_pattern
 
 #
 # True when this mount root is an exclude entry, or is already inside one.
@@ -221,15 +231,16 @@ newer() {
     DATE=$1
     shift
     LogReadOnly
-    local -a prune=() exclude_args=()
+    local -a prune=()
     local e m rc=0 status
     for e in "${EXCLUDE_PATHS[@]}"; do
-	prune+=(-path "$(escape_find_path "$e")" -prune -o)
-	exclude_args+=(-e "$e")
+	escape_pattern "$e"
+	prune+=(-path "$ESCAPED_NAME" -prune -o)
     done
-    for m in ${FILESYSTEMSRW}; do
+    set_exclude_args
+    for m in "${FILESYSTEMSRW[@]}"; do
 	mount_excluded "$m" && continue
-	find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | ${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} "${exclude_args[@]}" "$@" -i -0 -f -
+	find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | ${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} "${EXCLUDE_ARGS[@]}" "$@" -i -0 -f -
 	# Without pipefail this is restorecon's status. Keep the last
 	# failure so a later mount cannot reset it.
 	status=$?
@@ -243,11 +254,12 @@ newer() {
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
@@ -278,7 +290,7 @@ if [ -f ${PREFC} -a -x /usr/bin/diff ]; then
 		  esac;
 	       fi;
 	    done |
-	${RESTORECON} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -i -R -f -;
+	${RESTORECON} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -i -R -f -;
 	rm -f ${TEMPFILE} ${PREFCTEMPFILE}
 fi
 }
@@ -297,11 +309,13 @@ umount_TMP_MOUNT() {
 	exit 130
 }
 
+# The arguments are passed on to setfiles.
 fix_labels_on_mountpoint() {
 	test -z ${TMP_MOUNT+x} && echo "Unable to find temporary directory!" && exit 1
 	mkdir -p "${TMP_MOUNT}${m}" || exit 1
 	mount --bind "${m}" "${TMP_MOUNT}${m}" || exit 1
-	${SETFILES} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${m}"
+	escape_pattern "$m"
+	${SETFILES} ${VERBOSE} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -q ${FC} -r "${TMP_MOUNT}" "${TMP_MOUNT}${ESCAPED_NAME}"
 	umount "${TMP_MOUNT}${m}" || exit 1
 	rm -rf "${TMP_MOUNT}" || echo "Error cleaning up."
 }
@@ -317,7 +331,7 @@ shift
 
 # [-B | -N time ]
 if [ -n "$BOOTTIME" ]; then
-	exclude_dirs_from_relabelling >/dev/null
+	exclude_dirs_from_relabelling
 	LogExcludedPaths
 	newer "$BOOTTIME" "$@"
 	return
@@ -325,46 +339,52 @@ fi
 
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
-	if [ -n "${FILESYSTEMSRW}" ]; then
+	if [ "${#FILESYSTEMSRW[@]}" -gt 0 ]; then
 	    LogReadOnly
-	    FILESYSTEMS_TO_RELABEL="`filesystems_to_relabel`"
-            if [ -z "${FILESYSTEMS_TO_RELABEL}" ]; then
+	    filesystems_to_relabel
+            if [ "${#FILESYSTEMS_TO_RELABEL[@]}" -eq 0 ]; then
                echo >&2 "fixfiles: No suitable file systems found"
             else
-            echo "${OPTION}ing `echo ${FILESYSTEMS_TO_RELABEL}`"
+            echo "${OPTION}ing ${FILESYSTEMS_TO_RELABEL[*]}"
 
 	    if [ -z "$BIND_MOUNT_FILESYSTEMS" ]; then
-	        ${SETFILES} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} $* -q ${THREADS} ${FC} ${FILESYSTEMS_TO_RELABEL}
+	        local -a mounts=()
+	        for m in "${FILESYSTEMS_TO_RELABEL[@]}"; do
+	            escape_pattern "$m"
+	            mounts+=("$ESCAPED_NAME")
+	        done
+	        ${SETFILES} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} "$@" -q ${THREADS} ${FC} "${mounts[@]}"
 	    else
 	        # we bind mount so we can fix the labels of files that have already been
 	        # mounted over
-	        for m in `echo $FILESYSTEMS_TO_RELABEL`; do
+	        for m in "${FILESYSTEMS_TO_RELABEL[@]}"; do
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
diff --git a/policycoreutils/scripts/fixfiles.8 b/policycoreutils/scripts/fixfiles.8
index 00cfd3e74440..4b0663af77e3 100644
--- a/policycoreutils/scripts/fixfiles.8
+++ b/policycoreutils/scripts/fixfiles.8
@@ -40,7 +40,11 @@ jfs and btrfs file systems as long as they do not have a security context mount
 option.  You can use the \-R flag to use rpmpackages as an alternative.
 The file /etc/selinux/fixfiles_exclude_dirs (or
 /usr/lib/selinux/fixfiles_exclude_dirs if that does not exist) can
-contain a list of directories excluded from relabeling.
+contain a list of directories excluded from relabeling, one absolute
+pathname per line.  Blanks at the start and at the end of a line are
+ignored; add a slash after a name that does end with a blank.  Apart from
+that, the names are taken literally.  If a name leads through symbolic links,
+the directory that it leads to is excluded.
 .P
 .B fixfiles onboot
 will setup the machine to relabel on the next reboot.
diff --git a/policycoreutils/tests/test_fixfiles_exclude.sh b/policycoreutils/tests/test_fixfiles_exclude.sh
new file mode 100755
index 000000000000..92e5a84e32b8
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -0,0 +1,173 @@
+#!/bin/bash
+#
+# Check that fixfiles passes the directories in fixfiles_exclude_dirs to
+# setfiles and restorecon literally, whatever characters they contain, and
+# in the form that these compare with the paths they walk.
+#
+# Check as well that the mount points are told apart and passed to setfiles
+# literally, although /proc/self/mounts escapes their names and setfiles
+# expands its arguments with glob(3).
+#
+# Run a copy of fixfiles that reads a scratch configuration and a scratch
+# mount table and runs stand-ins that record their arguments.
+#
+set -u
+
+FIXFILES=${FIXFILES:-./scripts/fixfiles}
+tmp=$(mktemp -d "${TMPDIR:-/tmp}/fixfiles-exclude.XXXXXX") || exit 1
+trap 'rm -rf "$tmp"' EXIT
+# fixfiles passes on the canonical names.
+tmp=$(cd -- "$tmp" && pwd -P) || exit 1
+
+fail() {
+	echo "FAIL: $*" >&2
+	exit 1
+}
+
+mkdir -p "$tmp/conf/targeted/contexts/files" "$tmp/bin" "$tmp/fs" \
+	"$tmp/fs/private[1]" "$tmp/fs/private1" "$tmp/fs/with space" \
+	"$tmp/fs/my-e dir" "$tmp/fs/dots/sub" "$tmp/fs/slashes" \
+	"$tmp/fs/peer " "$tmp/fs/peer" "$tmp/fs/blank " "$tmp/fs/blank" \
+	"$tmp/fs/data/linked" "$tmp/fs/target"
+ln -s "$tmp/fs/data" "$tmp/fs/absolute"
+ln -s fs/target "$tmp/link"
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
+	-e "s|/proc/self/mounts)|'$tmp/mounts')|" \
+	-e 's|/usr/sbin/genhomedircon|/nonexistent|g' \
+	"$FIXFILES" > "$tmp/fixfiles"
+[ "$(grep -c -F "$tmp" "$tmp/fixfiles")" = 4 ] &&
+	grep -q -F "'$tmp/mounts')" "$tmp/fixfiles" &&
+	! grep -q genhomedircon "$tmp/fixfiles" ||
+	fail "cannot redirect $FIXFILES"
+
+# set_mounts NAME... - set the mount table, with the names as the kernel
+# writes them
+set_mounts() {
+	local name
+	for name; do
+		name=${name//\\/\\134}
+		name=${name// /\\040}
+		name=${name//$'\t'/\\011}
+		name=${name//$'\n'/\\012}
+		printf '%s\n' "/dev/vda $name ext4 rw,seclabel,relatime 0 0"
+	done > "$tmp/mounts"
+}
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
+$tmp/fs/absolute/linked
+$tmp/link
+EOF
+# Blanks around a name are ignored, unless a slash follows them.
+printf ' \t%s \t\n' "$tmp/fs/peer" >> "$tmp/conf/fixfiles_exclude_dirs"
+echo "$tmp/fs/blank /" >> "$tmp/conf/fixfiles_exclude_dirs"
+excludes="[-e][$tmp/fs/private[1]][-e][$tmp/fs/with space]"
+excludes+="[-e][$tmp/fs/my-e dir][-e][$tmp/fs/dots/sub][-e][$tmp/fs/slashes]"
+excludes+="[-e][$tmp/fs/data/linked][-e][$tmp/fs/target]"
+excludes+="[-e][$tmp/fs/peer][-e][$tmp/fs/blank ]"
+set_mounts "$tmp/fs"
+
+count=0
+check() {
+	run "$@"
+	[[ $args == *"$excludes"* ]] ||
+		fail "fixfiles $*: expected $excludes, got $args"
+	[[ $args != *private1* ]] || fail "fixfiles $*: excluded private1: $args"
+	[[ $args != *"[$tmp/fs/peer ]"* && $args != *"[$tmp/fs/blank]"* ]] ||
+		fail "fixfiles $*: excluded the wrong sibling: $args"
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
+for name in "private[1]" "with space" "my-e dir" dots/sub slashes peer \
+	"blank " data/linked target; do
+	grep -q -x -F "skipping the directory $tmp/fs/$name" <<< "$out" ||
+		fail "$name is not reported: $out"
+done
+
+# Only the mounts that are excluded, or below an excluded directory, go.
+set_mounts "$tmp/fs/private1" "$tmp/fs/slashes" "$tmp/fs/dots" \
+	"$tmp/fs/dots/sub/mount"
+run check
+[[ $args == *"file_contexts][$tmp/fs/dots][$tmp/fs/private1]" ]] ||
+	fail "wrong mounts are relabeled: $args"
+
+# A mount point whose name looks like the escaped name of an excluded one, or
+# like a pattern, is a different one.  setfiles gets the names escaped.
+set_mounts "$tmp/fs/with space" "$tmp/fs/with space/below" \
+	"$tmp/fs/with\\040space" "$tmp/fs/a b"$'\t\n' "$tmp/fs/[x]*?{y,z}"
+run check
+expected="[$tmp/fs/\\[x\\]\\*\\?\\{y,z}][$tmp/fs/a b"$'\t\n'"]"
+expected+="[$tmp/fs/with\\\\040space]"
+[[ $args == *"file_contexts]$expected" ]] ||
+	fail "mount points are not passed literally: expected $expected, got $args"
+# With -N there is one restorecon for each mount point that is not excluded.
+run -N 2000-01-01 check
+[ "$(wc -l < "$tmp/args")" = 3 ] ||
+	fail "-N does not check the three mounts that are not excluded: $args"
+
+# Each mount point is listed once, and only if it supports labeling.
+cat > "$tmp/mounts" <<EOF
+/dev/vda $tmp/fs ext4 rw,seclabel 0 0
+/dev/vdb $tmp/fs/nolabel ext4 rw,relatime 0 0
+/dev/vdc $tmp/fs/ro\\040only ext4 ro,seclabel 0 0
+/dev/vda $tmp/fs ext4 rw,seclabel 0 0
+EOF
+run check
+[[ $args == *"file_contexts][$tmp/fs]" ]] ||
+	fail "wrong mounts are relabeled: $args"
+grep -q -x -F "$tmp/fs/ro only" <<< "$out" ||
+	fail "the read-only mount is not reported: $out"
+
+# An excluded / is only the root mount, however it is spelled.
+for name in / // /. /./; do
+	echo "$name" > "$tmp/conf/fixfiles_exclude_dirs"
+	set_mounts / "$tmp/fs"
+	run check
+	[[ $args == *"[-e][/]"*"file_contexts][$tmp/fs]" ]] ||
+		fail "wrong mounts are relabeled with $name excluded: $args"
+done
+
+echo "PASS: fixfiles excludes directories literally in $count modes"
-- 
2.56.1

