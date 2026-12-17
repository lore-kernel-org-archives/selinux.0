Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531652;
	b=26wVB1CayS+54DhxfwVT2EsZLUi9+0H7YgDK0ix0jGgk0teTfjefz2NeFSXtQUAwnLy/
	 NZQvsB4KLm/DFG3pOMwv/MAS50ZHP1UgbU0PGHFakjtdWpZHRLwFytJ1KIDjIwa3+TUgL
	 +/kugoVCOxTqMADIWsQI71fsEzrN4qg8TyMWNcfyUY/SqLNc2A4QUmmMlSGHgBtMUOQzG
	 fwgaBmclTzXVeZvuEpbOxHUH1surhVezSWNcKEfuBuTjA/RHnu2z0FIHv+pSktH5uLTTW
	 u0fIE2ytdvsQQAOp6UyK7fepLYDxxuUntQqKqDBSOQIzstzvx1sRHHEba/Rt69Us9eA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531652;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4wScfIjsF3/lypT7mN3FZvzQ4bEKga47MY/wTY0NgkQ=;
	b=ft+mxJR3jqfZry+Zg0rBSYak66P16c8NCDudOe0aL2F6pb3UbbS0XOpcE+xrSsx4qm2u
	 TUPnLW2mOwMK7dOhxnz5L06OpS+18G4uoHenNPDUvx4nj5W9ljcwDPIZxpBzKAU2q9nqS
	 PHR6d/tD8Cszk0LYhH+KZLiQHsuB4jUSW5e1lpYSbrxxS8uSoYGlTAo7wkY2BcUQcdAWT
	 Jd0K+nQEAxN0XncPcUScV6b9UsXKm/LF4MHoZFQssj+im527VAP2cti8mKjM3/7CWnEbL
	 Z1U1LLDf7+oom6pZ+tEDi4noph4VW/cngP8oSejV6pDrah8XuoxHHxIFcVfAEJOuENQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6o+t3aH;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 159E6606A32C
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:20:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 159E6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=j6o+t3aH
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-55ece5e9717so14342111cf.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:20:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531651; x=1798136451; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4wScfIjsF3/lypT7mN3FZvzQ4bEKga47MY/wTY0NgkQ=;
        b=j6o+t3aHEAbpessrSorg3flFEFJjbNlrYOkNZ20e0VJEDX/cO44ZmlrEaM7AT2Tyhg
         +ewdwKhrlgtARzYa7OcSkVHj/lOIqSzNBBDG5tbXVczFHH6DFqQFTuxVoTWgo8Y2rgAa
         ISia4dZz08qj/5462c1qYAhN3mvS6R0MqKCSTuLdJk40ICesJ15Bnj6Z20JNLHXywtjM
         H322ZB60CP8B/7I0oCWc/9PRby6FUNh4LN2DIlj6otp1WcvnTOQwjmt59H4TMlnyLBpM
         nRNvT0dsM+rIJzyTY+1hsjF7qcKBadRh7BU8Ih3brVl0L7tWOFoSMZL+Hw8dyhKMvgds
         wAiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531651; x=1798136451;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4wScfIjsF3/lypT7mN3FZvzQ4bEKga47MY/wTY0NgkQ=;
        b=rKIuhTp4QAvIpHNruvEP3jfj/s8wGG+KtQLP6xRyHVrzqYHaP8gCumQccC6rWB2AQ4
         3VBrCXdQpj2XMDvQ/yf90kVsyTKKXx1ZeL1s47DBXoSJcehPeoDJa6I8zv61l5ajjWYn
         +T1vxBQ+I+o5UhiNbF/IruQ9Sysj+y4BkFgHZNa8I7xlouxq5i/lRRJGEMsEGSv1piId
         iuvtCmRIwikJ+cg9cj7y3xWB7RoqP4mgQq7CmdwJVJ2S9FkeuG4FmvNJf162MbUXm6b6
         0HCOaE/qFNUsjKDvU4McXWK6OUT5EW2IQIljpvYe15IBM4XQEPCMEsxGPMc51KqgB8Fn
         oFTQ==
X-Gm-Message-State: AB4q+uHTpQuzsqJvnA4JtsJ1J5K8lhJJW1PL8BYjOdLi24fdSvwl/C9g
	nuHH2c6RJaXVUGsSkR0LKcR6VVUSv0oiUhLlq0z9dOop1+Il1DH7zl+G4fS07jqC
X-Gm-Gg: AZFdTZedHJvgzjIjZYEpefQhyBZ6rZe6Dn3Gm2mBdgCW/UVLub87tWizzqtEgGCQft3
	Lkmlv3wIMaa9+t2TUbHqf15xZekoaaYmOZDVJ1zykKu8LiBXQMSClmGiyxFEJbY8q1607t1fPG2
	DIgxLCEePrtnO6CtZrbodOIS4QCx1KSokGdtYJu7FdFSmVYFPZKcJaINhsdSWQekSkYjqGEbs9+
	kylhd6uoPoh6YShIaZgPEAs/TczPrIKIiHKih15YrJZEWny+eFxpbBkcMR75G84c3Iek3lPrOrR
	BZYTfFUaJgEwJ/7GGlLRA+AkO5lxJZ3QEbwSoOxi1xGvSor4+VLBIKNoaObwekYiQ4wBNVUR6qc
	/npj4DtJKcASjcQC+5dBUVy9CdEaQU6fcgEM+Cwjs6EhkAy9UR9Y306gDL2SWsQ5exNceMDY9R6
	uNMOxbM/kCuBUvxUlg7sRBr17ZThuG+HZFSx/0912BWaS49NBaJgJnWaQW8lvouNWj8PcXbS6Og
	hrUGdbZ0Wu6lFnp6JgY3KqGXPNs4ONIZvF36S2AMAjk/UTCDPQCeZMDxgcXxZUhjhFn7imNriFs
	kIlWIL3szRQRkxsqqUIALWtZGrDprIcBsz6xKdjno4xlOIhQXuNeYS8jFycGJTFMMcIqLHGIQCL
	dNkmq62MZTmL0YyV2ZWuI+pLqePG8GZ5wlro4UuqHQnKpVaXbZWZ/2IVxkZ7CXBPzOv6I7wJJT8
	C3Fy4iPMFcnhVPOagJH/0g2FtTQVIpQWhZ5wRGxPlvMnvKSONuBq1g5vjmykBEd9wWfQSG
X-Received: by 2002:ac8:5fc3:0:b0:55f:df4f:3a0b with SMTP id d75a77b69052e-56050a0de77mr35945591cf.26.1797531650931;
        Thu, 17 Dec 2026 10:20:50 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e09d06bsm50920381cf.15.2026.12.17.10.20.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:20:50 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v7 06/13] libselinux: flush the AVC when avc_open() makes it enforcing
Date: Thu, 17 Dec 2026 13:20:23 -0500
Message-ID: <20261217182031.1937041-6-stephen.smalley.work@gmail.com>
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

In permissive mode avc_has_perm_noaudit() adds the permissions that it
allows to the cached decision. A setenforce event that switches to
enforcing mode therefore flushes the cache, but avc_open() with
AVC_OPT_SETENFORCE does not when it does the same to a running AVC. A
permission that was checked before and that the policy denies is still
allowed then, without another query, until the cache is reset.

Reset the AVC in this case, as avc_process_setenforce() does, and fail
avc_open() if a callback for the reset fails.

The mode is enforcing even if a callback fails, so the next avc_open()
would find nothing to do and report success, although the application has
not dropped what it derived from the old decisions. Remember that a reset
is pending, and repeat it in each avc_open() that leaves the mode
enforcing until all callbacks succeed. Any other reset that succeeds
clears this, too. Document it in avc_open(3).

Extend test_check_access_unknown with a known permission that the policy
denies, and count the decisions that are computed. Unknown classes and
permissions, which it has checked so far, do not get into the cache. Add
a case with a callback that fails.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/man/man3/avc_open.3               |   7 +
 libselinux/src/avc.c                         |  21 +++
 libselinux/src/avc_internal.c                |   1 +
 libselinux/src/avc_internal.h                |   2 +
 libselinux/tests/Makefile                    |   2 +-
 libselinux/tests/test_check_access_unknown.c | 137 ++++++++++++++++++-
 6 files changed, 168 insertions(+), 2 deletions(-)

diff --git a/libselinux/man/man3/avc_open.3 b/libselinux/man/man3/avc_open.3
index a02d7e0b895e..914021cda0cd 100644
--- a/libselinux/man/man3/avc_open.3
+++ b/libselinux/man/man3/avc_open.3
@@ -48,6 +48,13 @@ include the following:
 .TP
 .B AVC_OPT_SETENFORCE
 This option forces the userspace AVC into enforcing mode if the option value is non-NULL; permissive mode otherwise.  The system enforcing mode will be ignored.
+
+If the option switches a userspace AVC that is already running to enforcing mode, the cache is flushed.  If a callback for
+.B AVC_CALLBACK_RESET
+fails then (see
+.BR avc_add_callback (3)),
+.BR avc_open ()
+fails as well, but the mode is enforcing nevertheless.  Until a flush succeeds, each further call that leaves the mode enforcing flushes the cache again and calls all callbacks for it.
 .
 .SH "KERNEL STATUS PAGE"
 Linux kernel version 2.6.37 supports the SELinux kernel status page, enabling userspace applications to
diff --git a/libselinux/src/avc.c b/libselinux/src/avc.c
index 01c6a12216bf..1b18792c0c59 100644
--- a/libselinux/src/avc.c
+++ b/libselinux/src/avc.c
@@ -259,6 +259,9 @@ err_locks:
 
 int avc_open(const struct selinux_opt *opts, unsigned nopts)
 {
+	const int was_enforcing = avc_enforcing;
+	int rc, errsave;
+
 	/* A running AVC keeps its mode unless the options change it. */
 	if (!avc_running)
 		avc_setenforce = 0;
@@ -273,6 +276,22 @@ int avc_open(const struct selinux_opt *opts, unsigned nopts)
 		}
 	}
 
+	/*
+	 * Permissive mode adds what it allows to the cached decisions. If a
+	 * callback for the reset fails, the mode is enforcing nevertheless:
+	 * do not report success before a reset has succeeded.
+	 */
+	if (avc_running && avc_enforcing &&
+	    (!was_enforcing || avc_reset_pending) &&
+	    (rc = avc_ss_reset(0)) < 0) {
+		errsave = errno;
+		avc_log(SELINUX_ERROR,
+			"%s:  cache reset returned %d (errno %d)\n", avc_prefix,
+			rc, errno);
+		errno = errsave;
+		return rc;
+	}
+
 	return avc_init_internal("avc", NULL, NULL, NULL, NULL);
 }
 
@@ -569,6 +588,7 @@ int avc_reset(void)
 			}
 		}
 	}
+	avc_reset_pending = rc < 0;
 	errno = errsave;
 	return rc;
 }
@@ -611,6 +631,7 @@ void avc_destroy(void)
 	avc_lock = NULL;
 	avc_log_lock = NULL;
 	avc_free(avc_audit_buf);
+	avc_reset_pending = 0;
 	avc_running = 0;
 }
 
diff --git a/libselinux/src/avc_internal.c b/libselinux/src/avc_internal.c
index ec19010ab3f2..2cacb5fb7223 100644
--- a/libselinux/src/avc_internal.c
+++ b/libselinux/src/avc_internal.c
@@ -51,6 +51,7 @@ char avc_prefix[AVC_PREFIX_SIZE] = "uavc";
 int avc_running = 0;
 int avc_enforcing = 1;
 int avc_setenforce = 0;
+int avc_reset_pending = 0;
 
 /* process setenforce events for netlink and sestatus */
 int avc_process_setenforce(int enforcing)
diff --git a/libselinux/src/avc_internal.h b/libselinux/src/avc_internal.h
index 04c74a99179a..277aefe153e0 100644
--- a/libselinux/src/avc_internal.h
+++ b/libselinux/src/avc_internal.h
@@ -72,6 +72,8 @@ extern char avc_prefix[AVC_PREFIX_SIZE];
 extern int avc_running;
 extern int avc_enforcing;
 extern int avc_setenforce;
+/* a callback for the last cache reset failed */
+extern int avc_reset_pending;
 
 /* user-supplied callback interface for avc */
 static inline void *avc_malloc(size_t size)
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index caefe553a789..b40988225713 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -146,7 +146,7 @@ test-avc-stale-locks: test_avc_stale_locks.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=pthread_mutex_init,--wrap=pthread_mutex_destroy,--wrap=pthread_mutex_lock $(PCRE_LDLIBS) -ldl -pthread
 
 test-check-access-unknown: test_check_access_unknown.c ../src/libselinux.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=getprevcon_raw,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_enabled,--wrap=getprevcon_raw,--wrap=avc_netlink_open,--wrap=avc_netlink_check_nb,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
 test-descendant-oom: test_descendant_oom.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=calloc,--wrap=free,--wrap=getxattr $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_check_access_unknown.c b/libselinux/tests/test_check_access_unknown.c
index 21881a0416b2..a6e60acf84f9 100644
--- a/libselinux/tests/test_check_access_unknown.c
+++ b/libselinux/tests/test_check_access_unknown.c
@@ -20,9 +20,13 @@ int __wrap_is_selinux_enabled(void);
 int __wrap_getprevcon_raw(char **con);
 int __wrap_avc_netlink_open(int blocking);
 int __wrap_avc_netlink_check_nb(void);
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd);
 
 static char root[] = "/tmp/check-access-unknown-XXXXXX";
-static unsigned cases;
+static unsigned cases, decisions;
 
 int __wrap_is_selinux_enabled(void)
 {
@@ -47,6 +51,23 @@ int __wrap_avc_netlink_check_nb(void)
 	return 0;
 }
 
+/* The policy allows nothing. */
+int __wrap_security_compute_av_flags_raw(const char *scon, const char *tcon,
+					 security_class_t tclass,
+					 access_vector_t requested,
+					 struct av_decision *avd)
+{
+	(void)scon;
+	(void)tcon;
+	(void)tclass;
+	(void)requested;
+	memset(avd, 0, sizeof(*avd));
+	avd->decided = ~0U;
+	avd->auditdeny = ~0U;
+	decisions++;
+	return 0;
+}
+
 static int __attribute__((format(printf, 2, 3))) quiet(int type,
 						       const char *fmt, ...)
 {
@@ -164,6 +185,118 @@ static void open_again(void)
 	expect_unknown(0);
 }
 
+/* Check a known permission, which takes this many decisions in total. */
+static void expect_known(int allowed, unsigned total)
+{
+	errno = 0;
+	assert(selinux_check_access(SCON, TCON, "service", "start", NULL) ==
+	       (allowed ? 0 : -1));
+	assert(allowed || errno == EACCES);
+	assert(decisions == total);
+}
+
+/* What permissive mode allowed is not allowed once the mode is enforcing. */
+static void open_again_cached(void)
+{
+	set_mode(1);
+	open_avc(NULL);
+	expect_known(1, 1);
+	expect_known(1, 1);
+	/* The cache is only flushed if the mode becomes enforcing. */
+	assert(avc_open(NULL, 0) == 0);
+	expect_known(1, 1);
+	open_avc("1");
+	expect_known(0, 2);
+	open_avc("1");
+	expect_known(0, 2);
+	open_avc(NULL);
+	expect_known(1, 2);
+
+	/* Likewise if the permissive mode was the one of the system. */
+	avc_destroy();
+	set_mode(0);
+	assert(avc_open(NULL, 0) == 0);
+	expect_known(1, 3);
+	open_avc("1");
+	expect_known(0, 4);
+}
+
+static int callback_error;
+static unsigned callbacks;
+
+static int reset_callback(uint32_t event, security_id_t ssid,
+			  security_id_t tsid, security_class_t tclass,
+			  access_vector_t perms, access_vector_t *out_retained)
+{
+	(void)ssid;
+	(void)tsid;
+	(void)tclass;
+	(void)perms;
+	(void)out_retained;
+	assert(event == AVC_CALLBACK_RESET);
+	callbacks++;
+	errno = callback_error;
+	return callback_error ? -1 : 0;
+}
+
+static void add_reset_callback(void)
+{
+	assert(avc_add_callback(reset_callback, AVC_CALLBACK_RESET, SECSID_WILD,
+				SECSID_WILD, 0, 0) == 0);
+}
+
+/* Open a running AVC with nopts options, with this many callbacks in total. */
+static void expect_open(const char *enforcing, unsigned nopts, int error,
+			unsigned total)
+{
+	const struct selinux_opt opt = { AVC_OPT_SETENFORCE, enforcing };
+
+	errno = 0;
+	assert(avc_open(&opt, nopts) == (error ? -1 : 0));
+	assert(!error || errno == error);
+	assert(callbacks == total);
+}
+
+/* A reset for which a callback failed is repeated until it succeeds. */
+static void open_again_callback_fails(void)
+{
+	set_mode(1);
+	open_avc(NULL);
+	add_reset_callback();
+	expect_known(1, 1);
+
+	callback_error = EIO;
+	expect_open("1", 1, EIO, 1);
+	expect_open("1", 1, EIO, 2);
+	expect_open(NULL, 0, EIO, 3);
+	/* The mode is enforcing even so. */
+	expect_known(0, 2);
+	callback_error = 0;
+	expect_open("1", 1, 0, 4);
+	expect_open("1", 1, 0, 4);
+	expect_open(NULL, 0, 0, 4);
+
+	/* Permissive mode does not need the reset, but does not cancel it. */
+	expect_open(NULL, 1, 0, 4);
+	callback_error = EIO;
+	expect_open("1", 1, EIO, 5);
+	expect_open(NULL, 1, 0, 5);
+	expect_open("1", 1, EIO, 6);
+	callback_error = 0;
+	/* Any other reset that succeeds will do. */
+	assert(avc_reset() == 0 && callbacks == 7);
+	expect_open("1", 1, 0, 7);
+
+	/* A new AVC has no callbacks and nothing to repeat. */
+	expect_open(NULL, 1, 0, 7);
+	callback_error = EIO;
+	expect_open("1", 1, EIO, 8);
+	avc_destroy();
+	expect_open("1", 1, 0, 8);
+	add_reset_callback();
+	expect_open("1", 1, 0, 8);
+}
+
 /* Without a status page the mode must not depend on notifications. */
 static void lost_notification(void)
 {
@@ -232,6 +365,8 @@ int main(void)
 	run(fixed_enforcing);
 	run(fixed_permissive);
 	run(open_again);
+	run(open_again_cached);
+	run(open_again_callback_fails);
 	run(lost_notification);
 	run(passwd_access);
 
-- 
2.56.1

