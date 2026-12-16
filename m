Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797452779;
	b=IrLNMXJC+ELA2QT7ksmi9TsEpThlAv0glGlV43rbPpAGTbFdmxbIASDTwqIqGBO5l/T6
	 +vrZQ/s2F1GJ7/lQqUuVpGnZy5J73OFpWFVlCB4AYgt4qskDVRkL2/7QSvOieFpMi8eQh
	 whdP1qayD5/mH4giv6QIgFam6uUMy/qqGw2qfWApWeMt89+tgg1Xvw/eBcftcCfpJQeDr
	 hgOyXnTiBlS9cvpwRgbLtwSmtw8T4FrVFlFKsCOh8BGlv0cHv0FBAMNErYlOLU4dR/HBO
	 w9QH+TTUOxGiBuosTTMu7rQGg4Eargz4s+o8AwgOc+B2nBWY6rhC1B7Tsx2ERGziODQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452779;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j24agJMiPRYR9kZL++u567/6wAn4Stxo/wCKqBl+Xbk=;
	b=yioMT+TyG21ub5xlEK0xJFY2dpzxxDujguopQI2XCIb2D6Dcm/zR+VsUOKuPCG6WNvzw
	 SFqJaV7mdnRjIaVxnv17Uxa8n3oqCuKyuKoNKdtBrTYaOO2Mj2Nad9SJf1wxFgEimeG2j
	 au4mrAahdE86vVbpEcfbvlYl+yYZ2a5Mwditm50HflHGsO6fMbLjNOagxuvHeFbobX/at
	 1lAjf6MjD/1B8cTo4ONtp9b4ZOp+UuIceLWFVV3q8swcs1UNNU0Got8POvTHmNaIfLx4g
	 gYS+1jZXgOTZpggS+guu7B5YnL0xFRPWS0TTSyEreg4EtJtH58RV9hgKqC2hk62TwPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axu6jJva;
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9954F606A687
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 20:26:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9954F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=axu6jJva
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-560211b9935so632971cf.2
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 12:26:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797452776; x=1798057576; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j24agJMiPRYR9kZL++u567/6wAn4Stxo/wCKqBl+Xbk=;
        b=axu6jJvaIaVYu/YgXZkSJtvclQwCdzELst+ElE/wOa3ExcqCvjisJQ6O/6hK9qJzUg
         IKbhC7F0HLFxPCIyAy8ePr1b2rnu+W52uye5RvFrl+7lZ1vusZTwouwN/nFiQdIfv/SH
         OmWNh8E/9LB+pWTztfuls8V1+hUX4sUNEfrleUpWUk8cBf0SdMS9ioqSsId71prbe/Gf
         gQ6V7jNohrxu+9CFMMiUQbTo8cUtpQ+gELEuw5Xm7/W5689cB4MuIondiY40qzY9GGdh
         tAO83cz3AD+rXut3BS9acdbGs58hIFJ94+lSpcO/rOUrTK/TCDHifsvQnnZofHdSV1be
         eBLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797452776; x=1798057576;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j24agJMiPRYR9kZL++u567/6wAn4Stxo/wCKqBl+Xbk=;
        b=XWyQuT7ApOBr5ohsHDm6WrLQrdRAggxTSlNrF1h4U8U12Z5ZTNyOCnBdjp38VI9ZKF
         DZXhzfzHiQlkt5pG32K4Lqu1Xxf7jSOp2u1W8Nr8nyVeoufG14FkjbMiYajqzBVZ+MfV
         QQby+46JbiAuHrVmDpaXTmPiUz6Wv55sClHTAiqITvUu+uC84qk1MzCPOCvedrvTEQfq
         aDcTLJpcWl+nS0TEKchdoqOXCx5+sI5hStkd6HtiEeRj0dp1VjuaHsek2Q7617bG52ks
         RqNw6dE0ZxPQqaEHdkXXXFUUFAxKGAgMtf35PMxkoY0f/YrF3Zs/dEuVihJStEsKHLJ9
         qs4Q==
X-Gm-Message-State: AB4q+uGrje1Bkd9wSb1v1Tbjk0XPxWcwCjzzPWhIMyRLCR8IXUlPmLaf
	jzZRqgQTbUxcE7PCW/vEzOnAsgv4nOw0zSHzzgODy9JRKdDkSnKs5Dghzb3PIaDn
X-Gm-Gg: AZFdTZd8TIZ8zpe4mi9xgOiM5+Bz6rEBZ4tfU1yXnExKGCHWEkLxXvRcfrC6tkL+imy
	1mrYxYgkvJrUtntSf1LZfeFOxUGtz1Ju2whnf5yE9N79ZdR8EpiDugBtTJIlhaKiKn9oGZpd/66
	6yPsGXs3saTpEurB+bmA1k06qBKEoWM3ZP+QflUAk/XSnm4iF081WBnVQqL7HQKTuVBU7SZapEf
	Urb9YWSEyfROEeZrAMFAO9XPN1TLC3Hk7BPC1q7ztQttp1XWrogsNK3hNARYC0p0odMWxGHGGmF
	MglFGITHzhf+5BAfsiS6SDiOS1qQK7pv7vQ4eWc5ANfYInoynX4Gd8Ssvjzj34tHEN9GMWvzfKy
	5tT123sNG0sYdqB9Z87q3UDGlQJyGYlbj+FXL4cF7bm/BVmq0Jg/LONKTps3PTmnFLaru8lPXC2
	uutjvCWZzNiS/UpY4oaqgYGXxASzVy/9+PoEU56FUUznPD0/yA/TMuWv1XW3degondfkJ1R1ori
	dFushe2AMGTy6BNkF3on556+4CLhFkuqPbY/1tzxPmX1tPJUwos2Ic132CxJLTfc0d1UR+ILOk4
	8m9qBZEL8F/xT7thqFdKrllNLWlu+m+9tzW7+JEkGctBEB8eRW+6+k30zKGfEa/qfPTZSk/4KVu
	gKa0y1PbGpbXHp9ekJzoog73NSSnq4Ju3t0piihljU3jC2yszC9DqYMUCW02P6sqiDuigK/ZM8F
	G6zdoFAgw3qonh/ONNsBCfIJV/NnHDiG3DI+OVI7hnIE7K6GpygYcXDCkfMc97H7WJmbfDuRscv
	0pTFfzl0yDfs0vcDok=
X-Received: by 2002:a05:622a:4c8f:b0:55e:631a:9bcc with SMTP id d75a77b69052e-5603dca5a35mr67028521cf.34.1797452775421;
        Wed, 16 Dec 2026 12:26:15 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e0b1e4dsm26717041cf.19.2026.12.16.12.26.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 12:26:15 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v5 05/11] libselinux: flush the AVC when avc_open() makes it enforcing
Date: Wed, 16 Dec 2026 15:25:48 -0500
Message-ID: <20261216202554.1160380-5-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
References: <20261216202554.1160380-1-stephen.smalley.work@gmail.com>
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
index 3147b8b9d2a5..0707e5e1c594 100644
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

