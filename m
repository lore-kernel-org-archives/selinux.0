Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797219569;
	b=g4DHW3YUQ8O7LkgsDtcj6HeuQYlZycabDGKytfSMRLBzRTpf8gp6n7Wm/XcOrojCRRWD
	 BsODUoUU7D+Vmb+nAaGm8/RJsxcPwRW0fVdXJrRFBZfCSXYNcw2wrgma1yo9xnYEScD/K
	 E9V8j0zINzutzZhuGJmBAgnOvY7dTLMubWizRDqelwDq48PryKlFQ5gpOwmDnQGzvNx/b
	 vjHFWjmJAwFcuqT/7t0iPrjQUQ727Fuqv6lPG57nR3IM6bYdHUyoRutTG/yMNKyDLpv4+
	 tQ8OTlZw6c88ELtpodT2b2T0pHTJdAAFg7+Dt2iXjaGRjIO2SmUZCLVDLyIuGrcmg+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797219569;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=jCSLp88OlAPTsvd8DJdu+Rm8FM14x/JXkUs6Ggl2+CY=;
	b=cVw9k9RAUpIoXa6jbNLz/wLvPII+GkSFSzuSNWQvFdlNiqLOy3wtc71Oul4/vMkMr4Iz
	 VzDKAP+dm4UxgMwAefFfQLWDxVojXH6sJVGhhXqLfKAZHTj5uHGDwx7Ie3UJYPhygT9aS
	 CBQIa7Lwmb3HuZYIGB5jG33/v7Gevd2cZvmUOgUgvs/qAzcrm8eyUgholRUecQYTVc5SM
	 +iJuUfmCXMY6SbQUasImdvGkdV7/d4c+I3rgINpJLk6AY7tuAV17/C1Dof8/lgOArPsA7
	 PZdOxW900KSpRo9bXw79MsjvahcCZskCeb2tS3y46t7nZ+tj89iqkYIi0N+bwb+ICmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iX5vdrGQ;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C69F7606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 03:39:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C69F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=iX5vdrGQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797219568;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=jCSLp88OlAPTsvd8DJdu+Rm8FM14x/JXkUs6Ggl2+CY=;
	b=iX5vdrGQzPJVkxURHM8sXAcC7wSEGwAXv3dw6e0ZRgMSttwO6AIdRpxlO1nddFcDXtyUGZ
	3JMzK68Dt8UpfcqS+u5C1rD5U9+LAUUFd2f+vsmLj+T3uT40zjp5NEbTaOOKSvu9ofe91W
	DYljn4Ra0q4QKAAvqoCt/AYfu/9Bwiw=
Received: from mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-623-Ha_-nRqjPkqPqPJ9MVVo6A-1; Mon,
 14 Dec 2026 03:39:24 +0000
X-MC-Unique: Ha_-nRqjPkqPqPJ9MVVo6A-1
X-Mimecast-MFC-AGG-ID: Ha_-nRqjPkqPqPJ9MVVo6A_1797219563
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 1949E1800476;
	Mon, 14 Dec 2026 03:39:23 +0000 (UTC)
Received: from abjoshi-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 2183430002D3;
	Mon, 14 Dec 2026 03:39:20 +0000 (UTC)
From: Abhijeet Joshi <abjoshi@redhat.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com,
	Abhijeet Joshi <abjoshi@redhat.com>
Subject: [PATCH userspace v4] policycoreutils: honor fixfiles_exclude_dirs for fixfiles -N and -B
Date: Mon, 14 Dec 2026 09:08:22 +0530
Message-ID: <20261214033913.96663-1-abjoshi@redhat.com>
In-Reply-To: <20261211032737.54834-1-abjoshi@redhat.com>
References: <20261211032737.54834-1-abjoshi@redhat.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

restore() returns through newer() before EXCLUDEDIRS is set, so
fixfiles -N and fixfiles -B walk and relabel directories listed in
/etc/selinux/fixfiles_exclude_dirs. Load that list first, prune those
directories in find, and pass them to restorecon with -e.

Quote the timestamp. man fixfiles documents -N as YYYY-MM-DD HH:MM, and
the unquoted value was split across find and restorecon.

Keep the validated paths in an array and build the restorecon -e
arguments from that array. Escape find -path metacharacters. Leave the
original spelling in the legacy exclude string, and strip every trailing
slash from the array copy while preserving /. Skip a mount root that is
equal to or below an excluded directory. Call
exclude_dirs_from_relabelling directly so the array is not discarded by
a command substitution. Return the last non-zero restorecon status from
newer(); an all-excluded walk still succeeds.

Resolves: https://redhat.atlassian.net/browse/RHEL-279400
Signed-off-by: Abhijeet Joshi <abjoshi@redhat.com>
---
v4:
- Keep the summary as the subject. A blank line separates it from
  the description.

v3:
- Leave the original exclude spelling, including a trailing slash, in
  the legacy EXCLUDEDIRS string so private[1]/ does not expand to private1.
- Normalize a separate array copy, removing every trailing slash while
  preserving /.
- Return the last non-zero restorecon status from newer(). An
  all-excluded walk with no restorecon failure still exits 0.



 policycoreutils/scripts/fixfiles | 96 +++++++++++++++++++++++++++++---
 1 file changed, 87 insertions(+), 9 deletions(-)

diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index d6ce37aa..99aad234 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -78,9 +78,13 @@ selinux_resolve() {
 }
 
 exclude_dirs_from_relabelling() {
-    local f
+    local f i p
+    EXCLUDE_PATHS=()
     exclude_from_relabelling=
-    f=$(selinux_resolve fixfiles_exclude_dirs) || return 0
+    f=$(selinux_resolve fixfiles_exclude_dirs) || {
+	EXCLUDEDIRS=
+	return 0
+    }
     while read -r i || [ -n "$i" ]
     do
 	# skip blank line and comment
@@ -90,8 +94,21 @@ exclude_dirs_from_relabelling() {
 	[[ "${i}" =~ ^[[:blank:]]*# ]] && continue
 	[[ ! "${i}" =~ ^/.* ]] && continue
 	[[ ! -d "${i}" ]] && continue
+	# Legacy callers expand this string unquoted. Keep the file's
+	# spelling, including a trailing slash, so private[1]/ does not
+	# match the sibling file private1.
 	exclude_from_relabelling="$exclude_from_relabelling -e $i"
+	# The array is quoted. Drop every trailing slash, but leave "/"
+	# alone. One slash would turn /// into // and private// into private/.
+	p=$i
+	while [[ $p != / && $p == */ ]]; do
+		p=${p%/}
+	done
+	EXCLUDE_PATHS+=("$p")
     done < "$f"
+    # Callers that use command substitution only keep stdout. The -N/-B
+    # path calls this function directly so the array survives.
+    EXCLUDEDIRS=$exclude_from_relabelling
     echo "$exclude_from_relabelling"
 }
 
@@ -141,6 +158,16 @@ for i in ${EXCLUDEDIRS//-e / }; do
 done
 }
 
+#
+# Log exclude paths without word-splitting or globbing the names.
+#
+LogExcludedPaths() {
+	local e
+	for e in "${EXCLUDE_PATHS[@]}"; do
+		echo "skipping the directory $e"
+	done
+}
+
 #
 # Drop mount points that are excluded, or that sit under an excluded
 # directory, from the list printed and passed to setfiles.  -e is still
@@ -167,16 +194,65 @@ filesystems_to_relabel() {
     echo "${result# }"
 }
 
+#
+# Escape find -path metacharacters so the exclude entry stays a literal path.
+#
+escape_find_path() {
+	local p=$1
+	p=${p//\\/\\\\}
+	p=${p//\*/\\*}
+	p=${p//\?/\\?}
+	p=${p//\[/\\[}
+	p=${p//\]/\\]}
+	printf '%s' "$p"
+}
+
+#
+# True when this mount root is an exclude entry, or is already inside one.
+#
+mount_excluded() {
+	local m=$1 e
+	for e in "${EXCLUDE_PATHS[@]}"; do
+		if [ "$e" = / ] || [ "$m" = "$e" ] || [[ "$m" == "$e"/* ]]; then
+			return 0
+		fi
+	done
+	return 1
+}
+
 #
 # Find files newer then the passed in date and fix the label
 #
 newer() {
-    DATE=$1
-    shift
-    LogReadOnly
-    for m in `echo $FILESYSTEMSRW`; do
-	find $m -mount -newermt $DATE -print0 2>/dev/null | ${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} $* -i -0 -f -
-    done;
+	DATE=$1
+	shift
+	LogReadOnly
+
+	local -a prune=()
+	local -a exclude_args=()
+	local e m escaped
+	local rc=0 status
+	for e in "${EXCLUDE_PATHS[@]}"; do
+		escaped=$(escape_find_path "$e")
+		prune+=(-path "$escaped" -prune -o)
+		exclude_args+=(-e "$e")
+	done
+
+	for m in ${FILESYSTEMSRW}; do
+		if mount_excluded "$m"; then
+			continue
+		fi
+		find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | \
+			${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} \
+				"${exclude_args[@]}" "$@" -i -0 -f -
+		# The pipeline status is find's. Remember restorecon's, including
+		# when a later mount is skipped with continue.
+		status=${PIPESTATUS[1]}
+		if [ "$status" -ne 0 ]; then
+			rc=$status
+		fi
+	done
+	return "$rc"
 }
 
 #
@@ -258,7 +334,9 @@ shift
 
 # [-B | -N time ]
 if [ -n "$BOOTTIME" ]; then
-	newer $BOOTTIME $*
+	exclude_dirs_from_relabelling >/dev/null
+	LogExcludedPaths
+	newer "$BOOTTIME" "$@"
 	return
 fi
 
-- 
2.50.1 (Apple Git-155)

