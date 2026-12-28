Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492058;
	b=H/zLO1VwVBzucc7opTIgY78urveLVzli44lvyZFdgexZbgxSnDFjtBnZnQoFFmjL+4fo
	 yk7QK9eEYpu6GMMIlAfKxdSdTQ6IAzgHPFDUsmJUu6loKByiySL9aflqgIql7WApjephx
	 GvNyv2/+fj7WxwI1O6LlMK9/XLIZP80hO+Zn6V3r5LRYhKvi5ztOVxr6Ribyrxl99uONs
	 uxmyaTMWIXkaYfV2iTv4In+rQA/XD4Hqs6tm/uNpiRdUYNs0GMyPse/INuvLCsMNuTxnH
	 8t6v7HeEinh4vv6KsA0xNo7G+jgLfvk4dSpi6ZKCaik5JxOj+/J/9dfB9zXgHIVFvKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492058;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=H65xQhBL4fKNbzTk/sgNt2MQ8wJTFj4rcn/rRRCqRsc=;
	b=KFkJS2pINjtDnybge2+D+jAkDmZXjtxjguIjKNKmpPvt+EkgZvrBWIo7P/ZgOmVQAe/v
	 XPVLXgKtNIxJO4aMbuD0zdilqT+Au0nrcfbdsk2Iuf/NoKcZhnyrb2kcsjb+DDF73j3Oj
	 u4RNZdb9+OSAeNW1sx3/mgoODrsyIDY9UCYNrw9Hz9LUHhErq5+7KLNuCjdE25kztbuyR
	 CTVHn8B62XH3/VnYaA+u9TVyR9X/7xiw7TWyTWAY+bahwdsHdi0y9Apn2UQ8gl5j+TrHo
	 1GPp3/bZyudmGaRqgR3KSG8CaSNQZloD/Qig3RaMlJ8cHoYB6V8ZrUMvL3dT4ZsBHYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdvKjoBH;
	arc=none smtp.remote-ip=209.85.222.172
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com [209.85.222.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5526606A68D
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5526606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jdvKjoBH
Received: by mail-qk1-f172.google.com with SMTP id af79cd13be357-94c91e29ebaso753033285a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492057; x=1799096857; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H65xQhBL4fKNbzTk/sgNt2MQ8wJTFj4rcn/rRRCqRsc=;
        b=jdvKjoBHJgIj5L/VBkMOYGIItBNOXY6rU46W08FWVyrC0niJMxRdc31OXqJIzyw/dq
         DlslKoCBOiHRsBgLBbL7Zwl2on46lQ9ZP57FUS9cPNifwI3ydwJMOxk1P99du5UFp49U
         7lpj9gBuzBYhMxl6DNZNJZpm9sgyc9VYSFJ9w2jnsyOJNdth+NIhPa+EkHwKFXWF4vOF
         T9zlrWjXObkiEAr0bB9cdIGqX9eVAoT02u0sGrN8Sb9kk5cR5s8EyRxD6BzDGSiUcc7t
         EI7XLY1fjnPs8MOtY50r6qG2UWyKT9i+460mEwYIbJMn74ncpI7Kg8bz+r4dwte9xu4y
         o1Uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492057; x=1799096857;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=H65xQhBL4fKNbzTk/sgNt2MQ8wJTFj4rcn/rRRCqRsc=;
        b=u/SqEIKlyZvzum/uQ8Mx/yUH8BQtBA2yLl7QbnRzCE7zw/O1SaHJWhHRB8G22WCytZ
         85F8hAW7+lZFugxZMXIOeUGAHQlSUm+PFsWQmQHPmPgcfRTvX9VdXx8R61PwEasyWDT9
         wpBOZfL2TY9W6aqCD2MSty+w3NB+sCRGM7N55gGC/ba0y7vo7iew8O7us2YrGhNDdPe4
         oreeyPtX7hjAW0ph17JO9oJUEhg2az8NSyX1qrVHKSGhsWxAK1gcFDNX3valzGB0DY9Y
         QcakFLv4X5b4mLUBrP3yCfRsJvFZS7VZyZB4LsynacCv9mn3G7iwgssqkQj1NoLgyR0r
         DnWQ==
X-Gm-Message-State: AB4q+uHqFV/8mMwggys6Rv1nADXeSEqUXZ2bofJTUjPuDAHqtfV2P8mj
	waPOIcJpsj92d0XYNaXjUyQ09hA3UHvcLekiXndYn06q65EjCruI48QjcfV9YTob
X-Gm-Gg: AZFdTZe3bFM0brjptI8r8k1ebhuJXOtJSiDWZPlWeIhL4oTB/WLVTBwhmfmTSGJ1oG+
	fBGaOtvGp6H+G9jHIzDN6Et7RbZSN3y+ckBVd6SVomW7amOPLiWgO/fkS1GKerXTaUx3PZQa6+n
	ZgSewaethrNVid9e97uGqBZVP+AjT+iByI69R2koPTooYmQWsOvL/gm8oQF9ogA4zzk7xmCszx9
	Pa0nJMS+9TCk4wVgWMcDPv9f7gHPwC1xGPcURv+ivG+SBxnJTIe4904Z5fd0LYC2lybiWG4w15M
	Dc0Lc6UkobzvG/eMCwa2N1AoLjyuDTf11+nLjmMt4pH6GkbgYb/Px/zNUG+KvUNcM4AaqqHe/6W
	42JVRIc6doYAB/hmeqCe2MGf+y03gHqtkxdv4CTIGi3N+p4UtJLMV8Q+rv27b6GeJtaUp9+JLc/
	VsjJ5CzH5ab6YKx3mtgT/4uuJ95alSI0iNB68s+GlAWpuHMAmCNDnyXkJr6GL9YvIX7ti4sDMbP
	55W/vczRQBgQa2HvI53saDJlSueSHdwiygVWEeCn2cEYz8+rC8HXVvXuD01VXqR08emdlav149f
	LQZpzb2vEfUsxoTubop2fBAMua59qFU8MJtaqXKHYIjFcYfoOx0zQgC+oAmkc7eLjhE2kOdiEs8
	OopzjUXC9uFiZoGMGbo17kf9b+yi6NbLD/rViwKwCu63GNntwyQTuJzgHkFqxf4eMnydkt8V/7Q
	gSX5IdJJlLyyA8a6xmEzqc3tNshwVGGXbxlXiiDu4pC1ljFK9btNh2rJzHOQPh2AIwQ/73
X-Received: by 2002:a05:620a:31a7:b0:95b:d226:2ad3 with SMTP id af79cd13be357-95bd2262c28mr2190763685a.38.1798492056936;
        Mon, 28 Dec 2026 13:07:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 046/423] restorecon, setfiles: say in the manual pages what -T does to hard links
Date: Mon, 28 Dec 2026 15:59:57 -0500
Message-ID: <20261228210648.3758819-46-stephen.smalley.work@gmail.com>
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

Since the files are relabeled with one thread for each CPU by default,
a file with two names that match entries with different contexts can
get another of the two contexts in each run: the threads that hold the
two names label it in the order in which they happen to run.  With one
thread the result is the same in each run.

To give such a file the same context in each run, the walk would have
to ask for the number of links of every file, which it no longer does
for a file whose type the directory entry gives.  Say in the manual
pages what to expect, and that -T 1 gives the same result each time.

Reference: ANT-2026-M1J27BAE
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/setfiles/restorecon.8 | 7 +++++++
 policycoreutils/setfiles/setfiles.8   | 7 +++++++
 2 files changed, 14 insertions(+)

diff --git a/policycoreutils/setfiles/restorecon.8 b/policycoreutils/setfiles/restorecon.8
index 81790690c38d..989a6e7a68d9 100644
--- a/policycoreutils/setfiles/restorecon.8
+++ b/policycoreutils/setfiles/restorecon.8
@@ -209,6 +209,13 @@ number to use the given number of threads (if possible).  This option
 overrides the
 .B RESTORECON_THREADS
 environment variable.
+.sp
+A file that has more than one name in the tree, by hard links or by a bind
+mount, and whose names match entries with different contexts gets the context
+of one of them. With more than one thread, which one it gets can differ from
+run to run; with
+.B \-T 1
+it is the same in each run.
 .SH "ENVIRONMENT"
 .TP
 .B RESTORECON_THREADS
diff --git a/policycoreutils/setfiles/setfiles.8 b/policycoreutils/setfiles/setfiles.8
index 800e76dd9b00..197930d7a642 100644
--- a/policycoreutils/setfiles/setfiles.8
+++ b/policycoreutils/setfiles/setfiles.8
@@ -211,6 +211,13 @@ number to use the given number of threads (if possible).  This option
 overrides the
 .B RESTORECON_THREADS
 environment variable.
+.sp
+A file that has more than one name in the tree, by hard links or by a bind
+mount, and whose names match entries with different contexts gets the context
+of one of them. With more than one thread, which one it gets can differ from
+run to run; with
+.B \-T 1
+it is the same in each run.
 .TP
 .B \-A
 do not track inodes with multiple hard links or bind mounts that would
-- 
2.56.1

