Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452776;
	b=N1i4uZdHu2KqqUgh67kgbT1YumUV16TJTtoVCRMXcxobVATen87/3cr4jPEGR0A+/8L3
	 MMHyoUAmHTBsD5TT049rVkUBmCvh2FI3AQGHL+VjLIB9jtmRX6g2oosg4DVOr9veuaLaT
	 26m7uVjL6S7ctQeiay41GcqWLaj0p33a3voMOoXwGorQ3HhmgyuM46/cgd3AVq17AwdzY
	 qeIa5PIeTJIDSyW2OWW9e4t726fxHn0SWlLyBO/FElh748vovKX2aTtB8aZUB2gD84DPp
	 3KoIg00/wfDiA8ADPKMuuuxI+Jze8UiI6OgR5tHG/AzVyFb5riEqm5oSmSZPdqND5cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452776;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ry1cI91dTsy0UlLra/m18HJ1pjBdZXN+iFbHHL8yx9o=;
	b=SCn/olhmQvhhebivtT8MnbL2LxMANSfQy49Kdy2w0ik7M2Zei9DE1/0z83dHtko0npyn
	 falp6RvkGREj3yrz+n1x0Y3MqDD4R6H4qtmmiH4BjJyXLlHQy4K+4ghyNZ4I21GljxZKv
	 SXPlLQ/e/mYw83UH0eL4P1MUNTxmqVe7dYwj7QtWuxSXgRAGOo97LuqRwyugBjRnR0ecT
	 yEVfwU+ew3NgV75w6JF2ncavsg3jIsAMZk6RIfEiKB5jB8MFkooNd0bUebPy230eOvjYJ
	 Ql9zor61LvzEqOtM7ck2Q1ZFQRVmZIE2zNPUxjhrTaIRrwLvo5nuYfQKpdQD0p2FxWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adHQPz54;
	arc=none smtp.remote-ip=209.85.160.180
Received: from mail-qt1-f180.google.com (mail-qt1-f180.google.com [209.85.160.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A151606A689
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A151606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=adHQPz54
Received: by mail-qt1-f180.google.com with SMTP id d75a77b69052e-5430f70c827so618161cf.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:26:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452773; x=1798057573; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ry1cI91dTsy0UlLra/m18HJ1pjBdZXN+iFbHHL8yx9o=;
        b=adHQPz54WGiMs/6aAlbTSH8c9L7BvbkXe34vztuQLyK/BTEO8Qgp5Eq4E8U56BOSWE
         8dX+DLOxF5Q31JxQlCX37K+rjLDCVdoH7Q1Kd7vmMPM4Q/7oAnpPRnqkDic1CWIq+sfh
         GeLZ9/RX4fuOWPbxOwGWxX8s4Qd8Vgc6meheM/pY/48Z0wHEIYLOmOm5U1C7eF1Wn0FL
         2HoDODpLySuKb9DDdUmaOt1YhEg49sp0fLhcyhc7BfdaMmro0ZPiFizutpETXAB7muMC
         SWlMEZX7yd0lEsQqQIHonBwFDFEa1r82aGC1q9sRMADrDdG1JT+yph5b1A0clzI896N/
         kIfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452773; x=1798057573;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ry1cI91dTsy0UlLra/m18HJ1pjBdZXN+iFbHHL8yx9o=;
        b=yFh9JA//2wHdZe6Lmtap4LOH0+fz3Cln7qrpHYjjHZWPVfU8PtUl+gV5okqcsFafEu
         NbdSdqN3UAuvL56cQU1J3uHLMCvavi6w4GD+If4SIn72mCC/qvLH7zBVDXTQaAklgKcZ
         TTnfAOzSDVUbE57hZcIDwjIddbL0iY+L+D4H/OCiT44r5oq8qO38k9OJq9XIX8PN9zJH
         l4HCcONO78mDN7oJ41c+kFYcD8TPM9ztg1BUz6zwTYSVHvUyoh5R+EsJvZQbEvs3pOJ2
         48y9xhJxnklc/l7U9BFMvNOmtzjNVHGBapFGBcmbKPzp7I5OFDkt4ObqQZuzubafNBHk
         mW8g==
X-Gm-Message-State: AB4q+uE2HYa6KRJQZAkzLeq/1rZNJxqWuF7KGoWNdKTJbg1S0jdcR+QH
	8OfRr8sSjQ52GTVgk6SkZyWZc1FKjVnrwf0Jb7JhIKyW1IZ6Tu/ne7mgismPPVeH
X-Gm-Gg: AZFdTZe1/Ot9k8Sf6UAU0sOsQTb6s1tNJRIXAUF6Y54GmkRt1HOWDOn3NMXDwui6qfy
	ScRdTcIyVRq4mWaN3dL2yzlo8Plp8to/zMe0/H7xilPJma/dGY0W8yhpiZJYPKygm7RoSrFnwmu
	CTHilhCEuXVlBRwfcFsCzYCR9GgHHeS/tH7UjWU3b5URhUkFm2DBVFCB08zeXR+g14sWT5tFhxw
	LkLXAWDM0l4M6/2YQwZgYa7TQXNdS9aTgWC14JFUq4Z85pnTI0WuOqoM5wrvTNj87n7dfuzSgIf
	ur9x+66oCp9QkO9xZpL4Jeg2uVozFTboKD/AAQPtm/3ye/Bta2duJgNOwAM5PwuUf6dM2Pf2o6D
	eVkOaBLBpK1HtEXgstLY1MJMfO8nMtxNxPqBrJes+2J2T+6aTZa/8Ni/vbvpyqAuKbMsV9bADyL
	iL1neuAcikmCKiuKR5s6KK7RQfx6HVlOSzzpTYqbtV81t1nS0CFvUXgrVz0I8Naq+8eylWeDhdr
	8/KRBpBgDEVTd6TIEdGTOaeZ7EgOn9noNu7E4mGYYmudDyZcRmbkmuhO5HNeMzWF2+WPMKe50go
	tPpkmoZzsSrQ2pYNeHAMJ7e/ZCyHkhzoLmAdIf70uUzoksDnB/EkeObBtfwwILiMoTF0qbvTvLT
	7UrVMpGuv0tjKP7SMZ4lIiT2SbG9hrcBwOa0mWBTPcgQJV0rRL+wERQSugmwxlVkpe3oRN6X/CN
	rNqT0LT6/BD+WVbzM0tT6qXP9iWEsQwwElW7vAtqQ807NwshmkFbmNe9FZbQ5yYgG8xu+tyHN0/
	6FIuZXonrVJz/74kQ==
X-Received: by 2002:a05:622a:346:b0:560:2734:70ba with SMTP id d75a77b69052e-5603fe3a1e1mr56473861cf.24.1797452773203;
        Wed, 16 Dec 2026 12:26:13 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm26717041cf.19.2026.12.16.12.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:26:12 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v5 01/11] policycoreutils: fixfiles: take fixfiles_exclude_dirs literally
Date: Wed, 16 Dec 2026 15:25:44 -0500
Message-ID: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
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

Read the names with IFS= as well. Otherwise the blanks around a name are
lost, and "/srv/peer " excludes its sibling /srv/peer instead. A line with
a blank before the slash is therefore no longer accepted, and one with a
blank after the name no longer excludes the directory without it. Say so
in fixfiles(8).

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
 policycoreutils/scripts/fixfiles              | 102 ++++++++-------
 policycoreutils/scripts/fixfiles.8            |   4 +-
 .../tests/test_fixfiles_exclude.sh            | 119 ++++++++++++++++++
 4 files changed, 180 insertions(+), 46 deletions(-)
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
index 02df2e5aca30..1bc89e65dea5 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -77,12 +77,31 @@ selinux_resolve() {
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
-    while read -r i || [ -n "$i" ]
+    # Without IFS= the blanks around a name would be lost.
+    while IFS= read -r i || [ -n "$i" ]
     do
 	# skip blank line and comment
 	# skip not absolute path
@@ -91,19 +110,19 @@ exclude_dirs_from_relabelling() {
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
@@ -143,15 +162,6 @@ if [ ! -z "$FILESYSTEMSRO" ]; then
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
@@ -172,9 +182,8 @@ filesystems_to_relabel() {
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
@@ -221,15 +230,15 @@ newer() {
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
@@ -243,11 +252,12 @@ newer() {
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
@@ -278,7 +288,7 @@ if [ -f ${PREFC} -a -x /usr/bin/diff ]; then
 		  esac;
 	       fi;
 	    done |
-	${RESTORECON} ${VERBOSE} ${EXCLUDEDIRS} ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} $* -i -R -f -;
+	${RESTORECON} ${VERBOSE} "${EXCLUDE_ARGS[@]}" ${FORCEFLAG} ${DIGESTFLAG} ${THREADS} "$@" -i -R -f -;
 	rm -f ${TEMPFILE} ${PREFCTEMPFILE}
 fi
 }
@@ -297,11 +307,12 @@ umount_TMP_MOUNT() {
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
@@ -317,7 +328,7 @@ shift
 
 # [-B | -N time ]
 if [ -n "$BOOTTIME" ]; then
-	exclude_dirs_from_relabelling >/dev/null
+	exclude_dirs_from_relabelling
 	LogExcludedPaths
 	newer "$BOOTTIME" "$@"
 	return
@@ -325,23 +336,24 @@ fi
 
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
@@ -353,18 +365,18 @@ case "$RESTORE_MODE" in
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
diff --git a/policycoreutils/scripts/fixfiles.8 b/policycoreutils/scripts/fixfiles.8
index 00cfd3e74440..0d61ba1898b4 100644
--- a/policycoreutils/scripts/fixfiles.8
+++ b/policycoreutils/scripts/fixfiles.8
@@ -40,7 +40,9 @@ jfs and btrfs file systems as long as they do not have a security context mount
 option.  You can use the \-R flag to use rpmpackages as an alternative.
 The file /etc/selinux/fixfiles_exclude_dirs (or
 /usr/lib/selinux/fixfiles_exclude_dirs if that does not exist) can
-contain a list of directories excluded from relabeling.
+contain a list of directories excluded from relabeling, one absolute
+pathname per line.  The names are taken literally, including any blanks
+at the end of the line.
 .P
 .B fixfiles onboot
 will setup the machine to relabel on the next reboot.
diff --git a/policycoreutils/tests/test_fixfiles_exclude.sh b/policycoreutils/tests/test_fixfiles_exclude.sh
new file mode 100755
index 000000000000..47ea286b7eeb
--- /dev/null
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -0,0 +1,119 @@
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
+	"$tmp/fs/my-e dir" "$tmp/fs/dots/sub" "$tmp/fs/slashes" \
+	"$tmp/fs/peer " "$tmp/fs/peer"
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
+# The blank at the end is part of the name: there is a sibling without it.
+echo "$tmp/fs/peer " >> "$tmp/conf/fixfiles_exclude_dirs"
+excludes="[-e][$tmp/fs/private[1]][-e][$tmp/fs/with space]"
+excludes+="[-e][$tmp/fs/my-e dir][-e][$tmp/fs/dots/sub][-e][$tmp/fs/slashes]"
+excludes+="[-e][$tmp/fs/peer ]"
+export MOUNTS="$tmp/fs"
+
+count=0
+check() {
+	run "$@"
+	[[ $args == *"$excludes"* ]] ||
+		fail "fixfiles $*: expected $excludes, got $args"
+	[[ $args != *private1* ]] || fail "fixfiles $*: excluded private1: $args"
+	[[ $args != *"[$tmp/fs/peer]"* ]] ||
+		fail "fixfiles $*: excluded the sibling without a blank: $args"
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
+for name in "private[1]" "with space" "my-e dir" dots/sub slashes "peer "; do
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

