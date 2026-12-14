Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268443;
	b=5htAKox9hD8RU1PBEu0GNT/oJ495EpbjjE1v7ltKw2ru2xQX0XmzYh6oLJNyBQlFOu2g
	 ffmQKH/LLyxNa8EkMEfoWoIPzGY9CMmDEEms7V894zcTG4Kh+WweRiDq9OB0UHNmhBZqH
	 HrAty9Y/wvzZFXx9hP43kp2qgw56vfqs5njYIeIJ1dztN7rKxM5ZN2/x4jEAXsFNBXteY
	 IQyA4RrCu/yZQVxPkaigLZfCFYH1VspRty6C6iwR2T8/Em9rK+pRbEA1LUpmTZ7y9ALAc
	 4m/evcJLBmlenBGrye8xuZNCC/FyZ/VoSmbZYv+HgzVM5tKf4aMQ4yqR+l92eridVJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1IcHOLS5cOf8hMaddVXggnCBZedQRA22PdQO+QNNO8g=;
	b=hZupd382iaQLPT5BIgWohOSW7ddSJSNeIOHrTcjBKlkvCIvP+bfQRqIfS2VSXcVxRyOz
	 wG2fKQcgGJtrJ1DO4S3OgXYu/3ajIRgHTq0rbc3qoBaVWDo09TcRCcYQiyXiDvs8Op3mD
	 ptTvyyqJSFuFMxb8iVDHR5WqRm3peifjGnmvPVrqjcc+ZPjSyy/2Wxu00mlV8bJmETTU6
	 Enyn55RqmJPQ6FYNrag0XSB3i+l1OoPeGpqBVE95CedhfmONqI59mMe68BUPCMhE9HDXI
	 RFam2ll9DGEWVk6nbJ9GdMQOZKPYEWzwKdAls8hoO7GmM2xaZFTJaDYFnvTY+RzurXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZ9qJbEb;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23342606A31D
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 17:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23342606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZ9qJbEb
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-53634b8328eso31869021cf.0
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 09:14:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797268442; x=1797873242; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1IcHOLS5cOf8hMaddVXggnCBZedQRA22PdQO+QNNO8g=;
        b=fZ9qJbEbQ409JmRq8iotw7BzUf1UgMXf4+MaAysNKRfjvhmHcoASiy7W65ZWKdhuwc
         kxPJT1f/ex5pCy0VfWXPEDFKsXpmhyFv9+AN3Hs6RF7aFS8DI38nJwwKMlqPDLZFjqSq
         5KpKgGihQdzd3s+VeTRh4opNWd6aF5z3wkcA8MuYkfziYXG99XGulNZwT/+gI+0sdi2E
         EKECXK43gR8ZWobFLUXCMDDaG7XjP3xQENnNSwiJnRUBTfBdLjRlf8HO+h8HZ6Ut4vjO
         OrZ3xBEsGx0BqntjrAqrJZCxs/wYuDhzg5g+ivTJ/XnhS76jmd0oFOLil10pkQPgV/TK
         Jrcw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268442; x=1797873242;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1IcHOLS5cOf8hMaddVXggnCBZedQRA22PdQO+QNNO8g=;
        b=d15yj0hh+MOEW7BsDvkkXm1uDSd1HtgGsZTzRccqGSoWoSLiNYynHIkceOhgkINX0K
         BVkb8ZflJUY16kihNtsBVZCO3Fd/zRJHiAsczACjblH36U3ltmXF/TSs/3x6L5+jr3G1
         0Q6CHqYtdVChPQJbcvlLWya0iloki7HAWQS6iiixeK7ES1MvVlMpSVVR3Kf3cPqro7iz
         0t9MnNSAE7je0naUUZ0QSWeLe4dBN9q1732W3XKVJndspkjwBiifaGwQiZJeocJodZsO
         0HoBnHWLq6AmxIxkDAhIowVqHKi8s5XxrxtVMpgZ2Qs6MIWO7a7CGs1xdSyWzE2Ogyj3
         ZMJw==
X-Gm-Message-State: APuU4Z+gn9A/0aHH5PoawY/ekYQk6MO5EauXK33uALQ1yCm1pRXu0LdD
	D1yuJr6B/fxcTWhCY8+xFPY7bJdL5JQAFhPN3tjLZ8KoYYMALYvFDjGpNtdsUPIw
X-Gm-Gg: AZFdTZdgQBsR8IlUPUFWuQ5DYN12rzyTrimKIxX+G2mpP+/shRB2MobhAeqK9faVzjv
	xcQsZkoaX6ibbV/sSahOFl98L5gfm4BvZh/awJtmtyVvf0opMEVhG8eHbEsRVVlXT5JDBc6Z9r+
	ORI41km8aUWzj1fGctYlJYFFaBnaVHRnfykLIuHNd+6edas+UEb3U+YjiwhGxVCSQQrQVfphBef
	H+9rs3lq42c1Jyl+btZKtjYIcysBdqvUdY+IpHn2rtxKpoKWbz+A7PEWjrd+sgxDB3so0ZVSL3Y
	YKCUcHbQZpJRyCmgjEOqx3EiXlMfpr6YRsTmwxYd1PkqJpFZfafHhFOUsD6ZmViCFsR82eqS24R
	K6MyyCfzoKvYF1da6KpfuerBTmzhGe7YDCJEv8qrTXJ5e47Sl5DzkdDbUJZDd0qDUPVBx49UnAb
	LztcJny6lYCLyQjwwI0bkPHFN8X/vL4e6yzu515Vabk5a4QRhY3fy3va0szdEV8Zu48ys6tTYmL
	+eTWsB60Sn6Cv0g3YpAQTdNz8SvYBF5AJY8kdwuQOFX0N9ph9YHEijFBXlft35V2YDui8O87LVd
	dVTsnxKUfpQudxq0HdBT32b2VLwoiknxzz6L8jxdsbK3omwIKSDQRDTytKbTaX4UE215Wf1z3MR
	qV2HqVVbWKrNbyMdPnnG1qlxjOgq6KKLRTIFDURtNJIPTBQ+P/zQyw4gBRquvO7NWWr3DHUquBH
	IX1FUbDz/QyWzrSaa2OGX8FTElLB3CrgqyXlpI2B3btd4h7o72tYvfXLXT9YfV6mMU9L8SeKNgf
	KZ5cUZpd3QY01vnww==
X-Received: by 2002:a05:620a:2808:b0:94a:7ada:a2f5 with SMTP id af79cd13be357-94b003f48d0mr1425008285a.62.1797268441981;
        Mon, 14 Dec 2026 09:14:01 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94c2e4edc76sm444066285a.34.2026.12.14.09.14.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:14:01 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	abjoshi@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] policycoreutils: fixfiles: tidy up the -N/-B exclude handling
Date: Mon, 14 Dec 2026 12:13:47 -0500
Message-ID: <20261214171347.186076-1-stephen.smalley.work@gmail.com>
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

Follow-up to "policycoreutils: honor fixfiles_exclude_dirs for fixfiles
-N and -B":

- Drop the EXCLUDEDIRS assignments in exclude_dirs_from_relabelling().
  Nothing on the -N/-B path reads EXCLUDEDIRS, and every other caller
  sets it from the function's output.
- Fix the comment on the pipeline status in newer(). Without pipefail
  the status of the pipeline is restorecon's, not find's, so use $?.
- Restore the original indentation of newer() to keep the diff small.

No change in behaviour. Note that restorecon -e alone already keeps the
excluded directories from being relabeled; the find -prune, and so the
escaping in escape_find_path(), only avoids walking those trees.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/scripts/fixfiles | 55 +++++++++++---------------------
 1 file changed, 19 insertions(+), 36 deletions(-)

diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index 99aad2343924..bc876bb9b971 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -81,10 +81,7 @@ exclude_dirs_from_relabelling() {
     local f i p
     EXCLUDE_PATHS=()
     exclude_from_relabelling=
-    f=$(selinux_resolve fixfiles_exclude_dirs) || {
-	EXCLUDEDIRS=
-	return 0
-    }
+    f=$(selinux_resolve fixfiles_exclude_dirs) || return 0
     while read -r i || [ -n "$i" ]
     do
 	# skip blank line and comment
@@ -106,9 +103,6 @@ exclude_dirs_from_relabelling() {
 	done
 	EXCLUDE_PATHS+=("$p")
     done < "$f"
-    # Callers that use command substitution only keep stdout. The -N/-B
-    # path calls this function directly so the array survives.
-    EXCLUDEDIRS=$exclude_from_relabelling
     echo "$exclude_from_relabelling"
 }
 
@@ -224,35 +218,24 @@ mount_excluded() {
 # Find files newer then the passed in date and fix the label
 #
 newer() {
-	DATE=$1
-	shift
-	LogReadOnly
-
-	local -a prune=()
-	local -a exclude_args=()
-	local e m escaped
-	local rc=0 status
-	for e in "${EXCLUDE_PATHS[@]}"; do
-		escaped=$(escape_find_path "$e")
-		prune+=(-path "$escaped" -prune -o)
-		exclude_args+=(-e "$e")
-	done
-
-	for m in ${FILESYSTEMSRW}; do
-		if mount_excluded "$m"; then
-			continue
-		fi
-		find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | \
-			${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} \
-				"${exclude_args[@]}" "$@" -i -0 -f -
-		# The pipeline status is find's. Remember restorecon's, including
-		# when a later mount is skipped with continue.
-		status=${PIPESTATUS[1]}
-		if [ "$status" -ne 0 ]; then
-			rc=$status
-		fi
-	done
-	return "$rc"
+    DATE=$1
+    shift
+    LogReadOnly
+    local -a prune=() exclude_args=()
+    local e m rc=0 status
+    for e in "${EXCLUDE_PATHS[@]}"; do
+	prune+=(-path "$(escape_find_path "$e")" -prune -o)
+	exclude_args+=(-e "$e")
+    done
+    for m in ${FILESYSTEMSRW}; do
+	mount_excluded "$m" && continue
+	find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | ${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} "${exclude_args[@]}" "$@" -i -0 -f -
+	# Without pipefail this is restorecon's status. Keep the last
+	# failure so a later mount cannot reset it.
+	status=$?
+	[ "$status" -ne 0 ] && rc=$status
+    done;
+    return "$rc"
 }
 
 #
-- 
2.56.1

