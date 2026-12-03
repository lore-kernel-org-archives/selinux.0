Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796318491;
	b=tiGfdJb108vS0Wlxe2NeMSiskWLo07lLy9JI4cG63UFR7cel3yxFn3zVAbnvydSl3lbT
	 GT/5XXfB1twlFhLj6Ob5hIDFuGfyWVH2NH1tcvbp9w2o9W5sx09Pk12Xm2fLhHj67CcmY
	 vx3Y4gXXgNlCI8gQJyet5t76As0ZaC00c5IPWkLw5PsrWwg/IjJO1CLUEN7Af1pS/HUmE
	 LejAMsEg/86bRS2ydflmjf+ai98noIDp5NWvaOcmGuDPHDMhRZktxruDE3kCJ6pysJ+Uh
	 3QHwHIAch38zhjlcMwMP1Obr3YJ8+lLJAYT0tqBf3KfPP51cTkvs83qIQ5oOudPiuBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796318491;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=yASPYE0N8myMJwK99i4k4+KVw7NPWT65W1EVFJxRfC8=;
	b=qCBvTEalKVDXm1eJgZX9w2/bzca4HT0khktF4VGdpcglxaNta9WMLyijx1l+0AW+EwEO
	 iVjnZro+TIspU0qBICfVH3ZCj8RH+j/XTQt3OFHnrarkSLqvX0IiUZasya/+CjuJRic53
	 w58dd/lo51+B1ln6vB/IyJhKoeNDQloz3zAC8e8IgyEij0pERy82e8q75iXw5MexroKJE
	 tpNzrYY8ZqnUN4y21MjumvXuVbg8xnyMCpr50AwlGzP/SeTyNJ2GcMSJkwTDHgpYx+GXF
	 yLnIi9Vyz1AapyKJ/6LCiPIKST1B2PrOWb66maDVhuEQ5NjkHD4NqHqyBhZYT+/cxWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4isblEJ;
	arc=none smtp.remote-ip=209.85.219.44
Received: from mail-qv1-f44.google.com (mail-qv1-f44.google.com [209.85.219.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A92606A322
	for <selinux@vger.kernel.org>; Thu,  3 Dec 2026 17:21:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84A92606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p4isblEJ
Received: by mail-qv1-f44.google.com with SMTP id 6a1803df08f44-920fed989b2so561716d6.2
        for <selinux@vger.kernel.org>; Thu, 03 Dec 2026 09:21:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796318490; x=1796923290; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=yASPYE0N8myMJwK99i4k4+KVw7NPWT65W1EVFJxRfC8=;
        b=p4isblEJj62+qoLvm2oXQUU85OOaeRtsh8Rs7dFrjZ0Zl0DhN/v/bSrKkxOt0xif8f
         6oGnSoElq7z28Fn+kkO5jsx4111a4Jc6xreDNIuAp6s7pDnwVSCn2moJjgUDXQ6uWVta
         8oKfEqVp8E0WO8cF0ZOJ3QJuXBab7GuKSdq4O1A7hXS8Z/WmwDWR+t8h0J5gDUzQmTjd
         9oRd9sql329gwPkAh6DEpWoIYxr8CECF0+pl5ZD/uMAddkM6QAtyS3FaUg8AOzDq9sZ+
         j+/iQ1io9bEAEPegNnn1p6i41AI/ljW2POCSY/L/NstcdnLSrJYA4NBDfVK49eTngmMe
         PfFg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796318490; x=1796923290;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yASPYE0N8myMJwK99i4k4+KVw7NPWT65W1EVFJxRfC8=;
        b=oRqjTazfLEMtk08ctbZ4svK58a2ebqv6CUtbQjJPm9/ingYPSXUsS5hN302PP3cDjh
         F+SiddM5E4Ig/4ua+qGZDvaVvTACeOdYKcnrKS4wkwACOI0uKFYl6+2Kw9S8/2iD0aq4
         x7+PUkUpLMiaMSDQed0uIPaxveB0vrXuBAGs61vyUydRoW24V9fQknOB6kyFrYcOK6ih
         jh7NlhWbJdDmlR+GthMMXCP3uc5OWzlXddRpttg4MdVqwcTmPIgOSXYabOCbq2NyyjN/
         5BE/xVGrvSzL+vKIX0J50CAhhk4uQDc19YDtmDZEx13tX8gd66SJZvYXd2HQD7S4wecs
         wW3A==
X-Gm-Message-State: APuU4Z9Kpn9cWQOxpS/irBfNWH5WSfd7dk+Xqx0kvEBGq57kFcXitumq
	NY3Fr1FsFrMYUGAvoL7ToDrE4B8rHdArtfrKrUTOf0gTVVl07TajiW/3PasIKw08
X-Gm-Gg: AZFdTZfAk9I81h0JYhCq+Lf5BbisLkIYOnlaC3UC6l9aVguXFp+Y1zqORnNfL/FfYah
	wTSc6O3vXmwduqtqDDhPUXD1tDIDDiY7b81jOsR4yGxkFMVrvwmiOm0YI+I1TfB91P8StaO0JER
	5bXz0GDbiItv3zvu1k00EmAv7sqsrvFItbG2CvAFQIHaJpNOUC2fAIsj/5QAKMhhuKVcrWE34it
	t0WTAJxL91Iy6YlsuZ5yI44NAc+dX8uceliF5lzBQ9UV/MdjRfURc9Zv7Yg3t3cRrTdzXdopK4W
	Ckph5lOh+ET9v8dDZYxzvHFECgjX2KjLqomvmawn7O7KekISYmaa0/fmMQTCnrsl87UwkLtPOxY
	T354rZ2Ot9zrcnWz9DOjnsgN0X/kQ6zJb7ywRek4xhWk9dS1FMt+kHTCu3+JdAWC+32tHRPiWmx
	6r47cUzEnqfUOSb7arCJH+i6Yonjp9vVxgXDTmoa06V6MsxMxz27d1soQyAxUEvoRqZKl38tzyI
	c5zRhBrcBaLBnxxnCUQ0V+bmac4Mus7U5CwbnquuinYO96VpIIBMAve96KRDVxhZoMYWLZXzl3E
	WJ6RsPihOXmmjjwzWwUCh7QVokOKBDaGqyPKfjBFQDvA0Q9kc/Tt62shJJ/6DjI/D2A6ZhMLXjj
	lpxRYPXkC2B4v49/JI+sx3sbDqdXcrjkAc5pQo/uKmI83VNVw+g/yakR9soaJRd7S4e5/aYbxFK
	9djMlpE3T4KcJEmtPFhe8X3ZisKFroVEswxA3jkOHyCBdspQ==
X-Received: by 2002:a05:6214:3216:b0:921:152a:b102 with SMTP id 6a1803df08f44-921349cde0dmr885303126d6.3.1796318490141;
        Thu, 03 Dec 2026 09:21:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a058aasm377220606d6.33.2026.12.03.09.21.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 09:21:29 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Abhijeet Joshi <abjoshi@redhat.com>
Subject: [PATCH] policycoreutils: honor fixfiles_exclude_dirs for fixfiles -N and -B
Date: Thu,  3 Dec 2026 12:21:15 -0500
Message-ID: <20261203172115.9176-1-stephen.smalley.work@gmail.com>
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

From: Abhijeet Joshi <abjoshi@redhat.com>

restore() returns through newer() before EXCLUDEDIRS is set, so
fixfiles -N and fixfiles -B walk and relabel directories listed in
/etc/selinux/fixfiles_exclude_dirs. Load that list first, prune those
directories in find, and pass them to restorecon with -e.

Quote the timestamp. man fixfiles documents -N as YYYY-MM-DD HH:MM, and
the unquoted value was split across find and restorecon.

Resolves: https://redhat.atlassian.net/browse/RHEL-279400

Signed-off-by: Abhijeet Joshi <abjoshi@redhat.com>
---
 policycoreutils/scripts/fixfiles | 25 ++++++++++++++++++-------
 1 file changed, 18 insertions(+), 7 deletions(-)

diff --git a/policycoreutils/scripts/fixfiles b/policycoreutils/scripts/fixfiles
index d6ce37aa..ea8745a9 100755
--- a/policycoreutils/scripts/fixfiles
+++ b/policycoreutils/scripts/fixfiles
@@ -171,12 +171,21 @@ filesystems_to_relabel() {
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
+	local e m
+	for e in ${EXCLUDEDIRS//-e /}; do
+		[ -z "$e" ] && continue
+		prune+=(-path "$e" -prune -o)
+	done
+
+	for m in ${FILESYSTEMSRW}; do
+		find "$m" -mount \( "${prune[@]}" -newermt "$DATE" -print0 \) 2>/dev/null | \
+			${RESTORECON} ${FORCEFLAG} ${DIGESTFLAG} ${VERBOSE} ${THREADS} ${EXCLUDEDIRS} "$@" -i -0 -f -
+	done
 }
 
 #
@@ -258,7 +267,9 @@ shift
 
 # [-B | -N time ]
 if [ -n "$BOOTTIME" ]; then
-	newer $BOOTTIME $*
+	EXCLUDEDIRS="`exclude_dirs_from_relabelling`"
+	LogExcluded
+	newer "$BOOTTIME" "$@"
 	return
 fi
 
-- 
2.56.1

