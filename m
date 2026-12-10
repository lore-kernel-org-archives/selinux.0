Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796873533;
	b=AOTZzp7XQkV33VfoYL+V1NWWttixcqQRgNPdBfeOc4DpfPq8asFR3cVdIW4U0pVRZ9s3
	 0rJsnhY9ra3l4xAkcIKUz0sT9NJoyUNFvULFlw8NgjGtVtyBLemFS4nukmFP9Pu6bP/LH
	 gn+HYnxgWXldVPu/W1zg/WbFKvShufGgRh2m9VOBow9oDuXN9zdMBgURtbYDyzKqpqhGG
	 KGLSQ6Ia1xtMtTA5Y0iM11A1YpJlplrFE+oHTjTYYN+btYslUrQB1TXUS9+gYyyYqBNIB
	 Dky4ZaE6N3nxp9I6nVFazJ0FpSORlen4NAM9uc+3QMzzjlaFG77PZJj5lwOc3kcmvaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796873533;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=MQiR5AC9kt1Be0zhfNMFDNVd4jhQrMt/ahQB4mW8QDI=;
	b=QDulge1oQlFWYXH2CHBILDcpzgBOlK0cqhFpFqJ3UtWSpQqD4NVKKud1h8g0EVtc9xEb
	 RBrId554B94z6QuUEvC4IVAsSTuKqSjSedABm2yrBkRJJxWaXPQTi1benqhaSiLZY1h+b
	 iknqXV21FDaWNVDLaAM9c9U/cKaFCDRi/nWeTcnGVmukBxTJo6P/rtEyy/pUKiPdIrBHE
	 CdWOx1XOUcl+mH3yixsfFINIv41cW64X7OAO4D8xvHuw0W3n8UthWCPdHz3O/EAtCiVXZ
	 RQ582oviBMQcZpJolf5atuVJSUdS94Au+8hGH5TnU6ycKVEhMfAwYYcc6jRiv/nDnPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gie5V3YZ;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0890C606A31A
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 03:32:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0890C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Gie5V3YZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796873533;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=MQiR5AC9kt1Be0zhfNMFDNVd4jhQrMt/ahQB4mW8QDI=;
	b=Gie5V3YZpSIrhrFKb6psSL/jo4pftNLjzT7TfpwchgeV44NHTkZiza4fDChyxE4O6TdxBL
	YHA3haLm6D6P+AjHErDBL9qFkPh4keuJaImKr6SimMnFxV6Wq4LwXsm8djWX0v9h8jJo41
	ciZIMe/vRooTxHNESYd51+C8I+79zqI=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-434-KaaplqjxMh2Sm5eP_Gp_qA-1; Thu,
 10 Dec 2026 03:32:08 +0000
X-MC-Unique: KaaplqjxMh2Sm5eP_Gp_qA-1
X-Mimecast-MFC-AGG-ID: KaaplqjxMh2Sm5eP_Gp_qA_1796873527
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 782BB19D5DBA;
	Thu, 10 Dec 2026 03:32:07 +0000 (UTC)
Received: from abjoshi-mac.redhat.corp (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 528421800240;
	Thu, 10 Dec 2026 03:32:04 +0000 (UTC)
From: Abhijeet Joshi <abjoshi@redhat.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com,
	Abhijeet Joshi <abjoshi@redhat.com>
Subject: [PATCH userspace v2] policycoreutils: honor fixfiles_exclude_dirs for fixfiles -N and -B
Date: Thu, 10 Dec 2026 09:01:38 +0530
Message-ID: <20261210033158.31371-1-abjoshi@redhat.com>
In-Reply-To: <20261203172115.9176-1-stephen.smalley.work@gmail.com>
References: <20261203172115.9176-1-stephen.smalley.work@gmail.com>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

restore() returns through newer() before EXCLUDEDIRS is set, so
fixfiles -N and fixfiles -B walk and relabel directories listed in
/etc/selinux/fixfiles_exclude_dirs. Load that list first, prune those
directories in find, and pass them to restorecon with -e.

Quote the timestamp. man fixfiles documents -N as YYYY-MM-DD HH:MM, and
the unquoted value was split across find and restorecon.

Keep the validated paths in an array and build the restorecon -e
arguments from that array. Escape find -path metacharacters, drop one
trailing slash while preserving /, and skip a mount root that is equal
to or below an excluded directory. Call exclude_dirs_from_relabelling
directly so the array is not discarded by a command substitution.

Resolves: https://redhat.atlassian.net/browse/RHEL-279400

Signed-off-by: Abhijeet Joshi <abjoshi@redhat.com>
---
v2:
- Keep validated fixfiles_exclude_dirs entries in an array and build
  the restorecon -e arguments from that array.
- Escape find -path metacharacters so private[1] does not match private1.
- Drop one trailing slash, preserving /.
- Skip a mount root that is equal to or below an excluded directory.
- Call exclude_dirs_from_relabelling directly so the array is not lost
  in a command-substitution subshell.



 policycoreutils/scripts/fixfiles | 80 ++++++++++++++++++++++++++++----
 1 file changed, 71 insertions(+), 9 deletions(-)

diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index d6ce37aa..39b3b3af 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -78,20 +78,31 @@ selinux_resolve() {
 }
 
 exclude_dirs_from_relabelling() {
-    local f
+    local f i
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
 	# skip not absolute path
 	# skip not directory
+	# drop one trailing slash; "/" alone must stay "/"
 	[ -z "${i}" ] && continue
 	[[ "${i}" =~ ^[[:blank:]]*# ]] && continue
 	[[ ! "${i}" =~ ^/.* ]] && continue
+	i="${i%/}"
+	[ -z "$i" ] && i=/
 	[[ ! -d "${i}" ]] && continue
+	EXCLUDE_PATHS+=("$i")
 	exclude_from_relabelling="$exclude_from_relabelling -e $i"
     done < "$f"
+    # Callers that use command substitution only keep stdout. The -N/-B
+    # path calls this function directly so the array survives.
+    EXCLUDEDIRS=$exclude_from_relabelling
     echo "$exclude_from_relabelling"
 }
 
@@ -141,6 +152,16 @@ for i in ${EXCLUDEDIRS//-e / }; do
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
@@ -167,16 +188,55 @@ filesystems_to_relabel() {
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
+	for e in "${EXCLUDE_PATHS[@]}"; do
+		escaped=$(escape_find_path "$e")
+		prune+=(-path "$escaped" -prune -o)
+		exclude_args+=(-e "$e")
+	done
+
+	for m in ${FILESYSTEMSRW}; do
+		mount_excluded "$m" && continue
+		find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | \
+			${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} \
+				"${exclude_args[@]}" "$@" -i -0 -f -
+	done
 }
 
 #
@@ -258,7 +318,9 @@ shift
 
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

