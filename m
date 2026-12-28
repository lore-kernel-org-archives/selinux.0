Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492046;
	b=Q/npMzofBHnspF+Ar+Jcds1pYOi+KPyNcJaDk+DAKJnb5ukKErK9UezeTB9GY2UUm9or
	 Ehpj6VrjtIY63fbhPf9ZpYPOreHwfHEVvJrH2X9oP8s+h1YHnjhR7b9So9+9YyW+EwPs0
	 pw6jt/mF17/Vek7waroavTSjGNtHFdaGNg7QisxT6TusRMsfkdVWYtDHtLsQRObii63tb
	 suS0Vbezv+gnhNwQD8tuvw8jrFJrGl2PEYLpg9PItm420XA5DpREdvnCuah/+QkMagvGA
	 JxhXEbKDQNvuVYCNO878T9Y8PelxvQZf8f/BRfaZyrjc01ILECckvJpmv1ejEY9w+cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492046;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=75zfFn7wSqIFjpL073Vg2v79nlKVJ2oBkK/C4Posq5k=;
	b=SphZv6vflhxaHi8VuRF12GiBThYXeeJebOVq1r1oO3JflEE+tglZRI0mIP4SVW92XMHv
	 RbJ7Ssv5kOuf2+bWi0gCcCW0uqdoMoED8OwhDbzvhN1FJdMJVqM/tS6DsruxWW1jpHTeO
	 A20WHYcUX7oZiWGxq3kDiN/avMLIEXK2BleuNgoCtE+U1j53szmov4hP4ebNYT+X6DH+9
	 K5AqBZgAxsjNg6JEBugXJzFI3kubidfG/2rQcXUhZZNlsYEjRU2Yzvyo847Qn3czt/cvN
	 IFzY1L+sOBY2e63x+DKr5b3AihRs+eOeRLZw+nS80GbUbIeRe3IIo4kUeHlh/G9kYkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rmWFqffl;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8776B606A684
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8776B606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rmWFqffl
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-952e8420bdbso584553085a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492045; x=1799096845; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=75zfFn7wSqIFjpL073Vg2v79nlKVJ2oBkK/C4Posq5k=;
        b=rmWFqffljIoOH16+kBQSyNu/fYkficFxGvfcPHzoOpfcUJz6Ump6KxUuIiNKvJoQCW
         vEz9YGSrLJxfs6LFacUsmU3t9hUse9JIZkrCnU22u1+5sBd0b3FuVWtsbQCgdskmF3Gj
         Z4RrtF/x/9kyfSzB2+aKRFXy6Y+Vb3LBsx/ZnRn/nDqEbtYw+BcZsmYG39VLEnxUf5RI
         4yRdzKhZnIErZUAS1fN6aDUSPSUl8lEgi3zzBkKwIBF1aHCXI5OGyaE4fzgTUoVB4DFm
         dQlew7qwChUGptmwUVHIeNGTmU7xQHaAZ+2aSbJcu1hh1Z+v1m7UJaOBcSFUBkBqdNn7
         M2xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492045; x=1799096845;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=75zfFn7wSqIFjpL073Vg2v79nlKVJ2oBkK/C4Posq5k=;
        b=1oRnLrq0ZMi33CMwjCkh0KkAqIpfBcug512Gqcd5KYl8ODYZ1KAy6WqehMPAJxo+5X
         eQ7SI+oA82e/ve9pVWCju5sKp/cdMsnjv7qqZulLdqTCunLEAj7blu5c4QYCj5edSybu
         zGI05m45A/qtU2rizkLKLubyGfTIrD45s3xTwP1rR+F9yjrtdzSdeEAHYjdqA/Xbq+w7
         vZKpIcMzvJOov3TgAkFgZ6jOYLhsbg0ja4Bu4nrYhMDvUF7A3DU3blnx2w53kip0ryIH
         l6UPtFit/WlBbokSSMlFtNAa0eYtDto9RmwBJ1X/ftHr7sBkjWNYYPEAEubiWlHTf7Mp
         OTwA==
X-Gm-Message-State: AB4q+uH8AHYlMa7EYcUC1+u6T0b5CaXLk2AhQgb1GJqRzmFbxusGou1t
	JGO81Q1XaVfRLWTNrEY8NV0+GssUy8OjjWx8sh/u8d8jmZtLhfAQtwdSXy/nONyM
X-Gm-Gg: AZFdTZdXP7W/3Sc63hJ3j4cunDbaFv+7lS8QjesiwJZV+2rhcKJLrMjIfPGzfTRJMws
	y9JpMIL2z3OMMEZeRcUCqepYOdLf8gqtWLSbbyy1FpiLARyYguqtiRCquyX1h8R4dRCjbxViGJV
	+S+cmxxUnNxihRGJrw3JQ90iLfcoQV7zfxFycFEvWfrHLBCKl4EcLOkgHqQVvEk3sL6cRvIMoOi
	pt/5nPfW/sh/QgMNu4SfVDm8dJK66lgZHwQD+wcDBHEe3o6tBr8RiJMd0T16Hn2NRlDYQs2R1/7
	rMTyIF3x4QIyxEAVOx8+5c8rBnyKs/uQTYvuWSu8+K3gLC7nwNVzcLtrxjedLRCP+JoqtoFdpY0
	VZuK3Ies7rbwmt9CFJ+VpJR4/FBy4RBLBm1xTXJmBrLX7/R3zr1NPwGDSqZFMV0GtJUDY5FqhrG
	mHyI60vO/8Ym9wnXNiV4onuOeG/fwg8C6mpDznla3c3CIFvkvhgxSkor5H/6zlbHjx81m4pE9HW
	NAVq1Pgo08U7G7Qap6tVapOBjDEp7GZ3nuPIp4akDPr3/wAKxNobsLJH9TLK6uS/oCseLMO4eik
	YYCApABa+FXYE8gUZDWvLePZdCw4JWD//mbtJ5uaVpowDQDjsdQo60/p8SpIa2bMChe4gfvqHNv
	FLZ8WkIsDHWxzNRoWnoAHUmLpP87r8vsiNmdhUeIuFTyHbkzL9vxaLsD0vmohGbPezrnlKS0kRa
	W8A5j5uXtIkl3orkJAN3a5sYvxti/hPgwaGQbp/nSi3FQ3HvjLR5FJKavfGgC5w4M2kiZ0
X-Received: by 2002:a05:620a:44c8:b0:94f:2cf:74f1 with SMTP id af79cd13be357-9562bf0c712mr3860716485a.25.1798492045585;
        Mon, 28 Dec 2026 13:07:25 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:25 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 026/423] fixfiles: an excluded / only excludes the root mount for -N and -B
Date: Mon, 28 Dec 2026 15:59:37 -0500
Message-ID: <20261228210648.3758819-26-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
References: <20261228210648.3758819-1-stephen.smalley.work@gmail.com>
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

With "/" in fixfiles_exclude_dirs, "fixfiles check", "restore" and
"relabel" leave out the root file system and go on with the other
mounted file systems, since the excluded directories are compared with
the mount points as names. With -N and -B, mount_excluded() takes "/"
as the parent of every mount point instead: no file system is searched
for newer files, nothing is relabeled, and fixfiles exits with status 0
after "skipping the directory /".

Use filesystems_to_relabel() in newer() as well, so that all modes
choose the file systems in the same way, and drop mount_excluded().

Check in test_fixfiles_exclude.sh that -N with "/" excluded still runs
restorecon for the other file system.

Fixes: 8715fa074546 ("policycoreutils: honor fixfiles_exclude_dirs for fixfiles -N and -B")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/scripts/fixfiles               | 17 ++---------------
 policycoreutils/tests/test_fixfiles_exclude.sh |  4 ++++
 2 files changed, 6 insertions(+), 15 deletions(-)

diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index 7a22bdc96e19..edfb7bba7fab 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -292,19 +292,6 @@ escape_pattern() {
 }
 export -f escape_pattern
 
-#
-# True when this mount root is an exclude entry, or is already inside one.
-#
-mount_excluded() {
-	local m=$1 e
-	for e in "${EXCLUDE_PATHS[@]}"; do
-		if [ "$e" = / ] || [ "$m" = "$e" ] || [[ "$m" == "$e"/* ]]; then
-			return 0
-		fi
-	done
-	return 1
-}
-
 #
 # Find files newer then the passed in date and fix the label
 #
@@ -319,8 +306,8 @@ newer() {
 	prune+=(-path "$ESCAPED_NAME" -prune -o)
     done
     set_exclude_args
-    for m in "${FILESYSTEMSRW[@]}"; do
-	mount_excluded "$m" && continue
+    filesystems_to_relabel
+    for m in "${FILESYSTEMS_TO_RELABEL[@]}"; do
 	find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | ${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} "${EXCLUDE_ARGS[@]}" "$@" -i -0 -f -
 	# Without pipefail this is restorecon's status. Keep the last
 	# failure so a later mount cannot reset it.
diff --git a/policycoreutils/tests/test_fixfiles_exclude.sh b/policycoreutils/tests/test_fixfiles_exclude.sh
index e7a08870c3ba..b936a0b5f791 100755
--- a/policycoreutils/tests/test_fixfiles_exclude.sh
+++ b/policycoreutils/tests/test_fixfiles_exclude.sh
@@ -209,6 +209,10 @@ for name in / // /. /./; do
 	run -M check
 	[[ $args != *"[-e]"* ]] ||
 		fail "-M with $name excluded skips a file system: $args"
+	# -N, and -B with it, look at the same mounts: one restorecon.
+	run -N 2000-01-01 check
+	[ "$(wc -l < "$tmp/args")" = 1 ] && [[ $args == *"[-e][/]"* ]] ||
+		fail "-N with $name excluded checks the wrong mounts: $args"
 done
 
 # A link can lead to a name that ends with newlines, which is not its sibling.
-- 
2.56.1

