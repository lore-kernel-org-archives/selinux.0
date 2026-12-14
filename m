Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797271209;
	b=GiPm72AbK8AerbigYbdlq8V27RuDyAhqRecCjQi22Yh/wLQZZJcoNhxT2puzC23NNVfV
	 UkFUU0/7y7pYTVm2OyhGtoNx74zDymc2WPI/hbMbbSkJyPoXuU5PBkknNB7cYjlaGTwPC
	 G4F1Jc2Wg6KTtw7W7Awb+Q3ZBE/M7S13VZPOW00xs8KLuEyhJi3Ri0CGv6x+Qvs5q2L6N
	 wMonZ+yumNQdb3dvTViJXGe64GXncj3SWfsJ3bmIFm4/45S3os1rGiZJvNKQrt+PthIkA
	 F3ZsC9DAKPTsp8RrnORWl1xx7Sd9ZL2mriXDLtb8U7NcoGmwDApHbnv59qxfw96HE0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797271209;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=DZeubVKAVCA2voHDAYDLzhqk7x0+ivTiACzc3hu7A0g=;
	b=5b48eER7DaRVwuXApW9uyjbu7jeYI39Ri9TZxgJ099ZBMioBTKhDabLXELOrfA5f6Nvo
	 Ia1kuresG/FDlCj6rVHU+XMA5gbIdZw+aDckoJC1A+G327Y0o2RTdQsfPLBTzLeESGcbC
	 iM61XdCatL3XaR4RgKBajpYpTdV3wpol2rWpeXMQX3ARYIHuBTLHwm8Hxt63lUir5Eo6D
	 hiOrve4GRNa/lyH8xn51rkCxAshJOzNkt2agHLlR0Pu90DfKEvfAils+NSJKH8Mel7IJu
	 cqf27tzuNCkGN+3dSFhHxs9StKCOYv99WvduQoSSES6/0/cBxKmPq4mzpuzropKTLMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmhiNd46;
	arc=none smtp.remote-ip=209.85.160.179
Received: from mail-qt1-f179.google.com (mail-qt1-f179.google.com [209.85.160.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 914EE606A321
	for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 18:00:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 914EE606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OmhiNd46
Received: by mail-qt1-f179.google.com with SMTP id d75a77b69052e-5365f9a04c5so46262421cf.1
        for <selinux@vger.kernel.org>; Mon, 14 Dec 2026 10:00:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797271207; x=1797876007; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=DZeubVKAVCA2voHDAYDLzhqk7x0+ivTiACzc3hu7A0g=;
        b=OmhiNd46+OZWFKTlGZAYWUCjawVQy8WYE7nYcdBzise4evSRNpDzbEu4HGFppywJVy
         w9Bq/OickNO2JKIwHDWUKclHjSMk9njVvOOLxYNdg69jCPzMjomiKhtKn9R4xxY+KtlT
         kRPzVAqFCC01UpF//qlu+bOicRbUVoB0AWpGrNwuLdYWlbcWw8STYrKNVHsyNMFf869x
         vBIh1agpdKslgugFBd/eyl02Q+v037VixjkGUBnAw/+gRgBA9uPhYX29XvQSR90DP1c8
         h7W4E1chQ1G2rZ5lr1KXFmzf4Wk//cBb1aPy4Ol9IQZmusJffE5b6QmVnSaHKUZ3rejL
         WR+g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797271207; x=1797876007;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DZeubVKAVCA2voHDAYDLzhqk7x0+ivTiACzc3hu7A0g=;
        b=nJvvsWPwY2f61LhN/u8z90U5m6mrjP7SR+4ilivbRI1hFaaUMzZ5ofRdLGjaTkrT65
         5pyfJGuU9lGBNZV/iUyD7tYyyQmeCI/NuVtw5NcVW790iqg3an0bVPJ9BiC57fM6OtMl
         KTXIfEspUmXYN/0lRU3G3iX5GesLFsf18p+DkN+k5nchY28W/TKXy57bGiT/5CTYd92h
         aQo9z5UXQ+SmUQKxsau5NLsZWOacaiWjdqR0AGY6HVc8pNSqnSEQTe7ZiJUkdFMM0qWl
         EAy9MqXM3WJfrZcoLQAHEZcifBi7Qhy11RFoY32qkTsvElwR/dlWq+H4KPubO+RrAqpJ
         EGtA==
X-Gm-Message-State: APuU4Z+Umw6OJBRtYNI4FL1sBPIi80XzGujVT3kUVzgKNbljFBSac85N
	9q5RkBXNdopMCDkSwAEuW8+PQ0xOU8yitks8dwN5Az5rJD49nwCuq+UlY3bUmON3
X-Gm-Gg: AZFdTZeyp3UpHJPTSCf7EI8yyoWojjOAy6SB75QJjUqTOLpfSjwxGFtEsNr+MwKwfUR
	zMaLoxLFueTW36sRLAQyDqcYcZQ+Lkm0zvtnkTTqVl52OtM/YlVrcdySvr0ffp6gLxjfshHIrn/
	UNsPDi773C5xg+nxxnprV69VCyJxfIwhJ3y09Mc41+9OcGDL2kCi/iKviLzKzjDiyK/GgOPUknD
	ReMy9fEFQCZLRzGWl2VJu7Q6qufjePcLxnUgkO2rbbD/Zo+nf6taiUYbVC5XML9wY/AKhXKvi7n
	KgRsIXqfwI/i/FFh3gwP06eeJFKGHnexUJldHqA+6WpRAuHIsGAA+Uu94ZEjAQpu1QXYsElWq6D
	LAjHmrFyRtgXj2wjcx9fuNasjddWQ6Qh2RWg0XrBTgjsLSxnbR8k3gsPkmFBoeBIYQM+i9Rlcps
	4U1JVKEho+/i+yhvUrhSlyqKo00CovBezFMHtrW95YIQhfnxFF/owcgXPCX/VdVVzNVWWyWkLvG
	376T2r8mEEgjYjDJOtcLbkbZUJ0x79fvL6e5a2O3DAr90GhdCFsvra+9KSvR68LGLHFphY5L1hQ
	Zv/aM/0xME5L2D6JOhK9AZSCSboAxNPKIo/tnOKNWDnLbox4z5OJKLULakMXEpyNCro/sEtuAsL
	Pmk/irz/youD9Demc9+ODqCWWgXTHk79+0FPv1XmrcjQ04ZhjMiw9TsnUPNJMErfTAA+ca1wgUE
	q4sR4tZ12jre0cfujMA0UbGxpV7PwaGOfuVwXN/jLf3zHpGC1teSyjBTmApuEftgBWOKZaAtpO1
	smdaI7TR/rgZwrqvw==
X-Received: by 2002:ac8:5dc9:0:b0:535:a5f8:a5c7 with SMTP id d75a77b69052e-55eab5e2b19mr133056741cf.71.1797271207218;
        Mon, 14 Dec 2026 10:00:07 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55f2fd2a202sm46883401cf.7.2026.12.14.10.00.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 10:00:06 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	w.paszajew@gmail.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH] libselinux: tests: pass CPPFLAGS to every test build
Date: Mon, 14 Dec 2026 12:59:51 -0500
Message-ID: <20261214175951.190153-1-stephen.smalley.work@gmail.com>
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

Eleven rules in tests/Makefile compile with $(CC) $(CFLAGS) and leave
out $(CPPFLAGS), while src/ is built with it. A build that sets
-D_TIME_BITS=64 in CPPFLAGS, as dpkg-buildflags does for abi=+time64 on
32-bit targets, therefore builds libselinux.a with the time64 redirects
and these tests without them.

Since "libselinux: wrap glibc IEEE128 asprintf and time64 fstat
redirects in tests", --wrap=__fstat64_time64 is always passed for
test-restorecon-xdev and test-restorecon-errno, but the wrapper is only
compiled when the test itself sees the redirects. In such a build the
link fails with an undefined reference to __wrap___fstat64_time64.

Pass $(CPPFLAGS) in those rules, as the later rules in the file already
do, and add a comment on the time64 condition in the two tests.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/Makefile                | 24 ++++++++++++------------
 libselinux/tests/test_restorecon_errno.c |  6 ++++++
 libselinux/tests/test_restorecon_xdev.c  |  6 ++++++
 3 files changed, 24 insertions(+), 12 deletions(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 467b80a673e5..73651118bc84 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -10,15 +10,15 @@ ERROR_WRAPS = getfilecon_raw setfilecon_raw lgetfilecon_raw lsetfilecon_raw
 ERRNO_WRAPS = $(ERROR_WRAPS) close closedir fdopendir readdir readdir64 fstatfs fstatfs64 openat openat64 fstat fstat64 __fstat64_time64 reallocarray
 
 test-restorecon-digest: test_restorecon_digest.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
 COMMA := ,
 
 test-restorecon-errors: test_restorecon_errors.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
 test-restorecon-errno: test_restorecon_errno.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERRNO_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERRNO_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
 .PHONY: test clean
 test: test-context-level
@@ -66,27 +66,27 @@ clean:
 	rm -f test-avc-stale-locks
 
 test-restorecon-exclude: test_restorecon_exclude.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(EXCLUDE_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 test-restorecon-xdev: test_restorecon_xdev.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(XDEV_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(XDEV_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 test-label-init-oom: test_label_init_oom.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(INIT_OOM_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(INIT_OOM_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 test-label-merge: test_label_merge.c ../src/libselinux.a
-	$(CC) $(CFLAGS) -I../src -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ -Wl,--wrap=reallocarray $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) -I../src -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ -Wl,--wrap=reallocarray $(PCRE_LDLIBS) -ldl -pthread
 
 test-substitution-hash: test_substitution_hash.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -pthread
 test-substitution-restorecon: test_substitution_restorecon.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -pthread
 
 test-readable-fallback: test_readable_fallback.c ../src/selinux_config.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ test_readable_fallback.c ../src/libselinux.a $(PCRE_LDLIBS) -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ test_readable_fallback.c ../src/libselinux.a $(PCRE_LDLIBS) -pthread
 
 test-digest-inputs: test_digest_inputs.c ../src/libselinux.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=realloc,--wrap=strdup $(PCRE_LDLIBS) -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=realloc,--wrap=strdup $(PCRE_LDLIBS) -pthread
 
 test-load-policy-version: test_load_policy_version.c ../src/libselinux.a ../../libsepol/src/libsepol.a
-	$(CC) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_policyvers,--wrap=write,--wrap=sepol_policydb_to_image,--wrap=selinux_policy_roots,--wrap=selinux_binary_policy_path $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_policyvers,--wrap=write,--wrap=sepol_policydb_to_image,--wrap=selinux_policy_roots,--wrap=selinux_binary_policy_path $(PCRE_LDLIBS) -ldl -pthread
 
 test-auxiliary-duplicates: test_auxiliary_duplicates.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
diff --git a/libselinux/tests/test_restorecon_errno.c b/libselinux/tests/test_restorecon_errno.c
index 368f853610cc..3264709eb8ac 100644
--- a/libselinux/tests/test_restorecon_errno.c
+++ b/libselinux/tests/test_restorecon_errno.c
@@ -117,6 +117,12 @@ WRAP_STATFS(fstatfs64, struct statfs64)
 	}
 WRAP_STAT(fstat, struct stat)
 WRAP_STAT(fstat64, struct stat64)
+/*
+ * With a 64-bit time_t on a 32-bit target, glibc redirects fstat() and
+ * fstat64() to __fstat64_time64(). The second test is for glibc versions
+ * that do not define __USE_TIME64_REDIRECTS. This must agree with how
+ * libselinux was built, so the Makefile passes CPPFLAGS to both.
+ */
 #if defined(__USE_TIME64_REDIRECTS) || \
     (defined(__USE_TIME_BITS64) && defined(__TIMESIZE) && __TIMESIZE == 32)
 WRAP_STAT(__fstat64_time64, struct stat)
diff --git a/libselinux/tests/test_restorecon_xdev.c b/libselinux/tests/test_restorecon_xdev.c
index 62eff1870028..edfe234e148d 100644
--- a/libselinux/tests/test_restorecon_xdev.c
+++ b/libselinux/tests/test_restorecon_xdev.c
@@ -33,6 +33,12 @@ static unsigned int read_attempts, target_labels, other_labels;
 	}
 WRAP_STAT(fstat, stat)
 WRAP_STAT(fstat64, stat64)
+/*
+ * With a 64-bit time_t on a 32-bit target, glibc redirects fstat() and
+ * fstat64() to __fstat64_time64(). The second test is for glibc versions
+ * that do not define __USE_TIME64_REDIRECTS. This must agree with how
+ * libselinux was built, so the Makefile passes CPPFLAGS to both.
+ */
 #if defined(__USE_TIME64_REDIRECTS) || \
     (defined(__USE_TIME_BITS64) && defined(__TIMESIZE) && __TIMESIZE == 32)
 WRAP_STAT(__fstat64_time64, stat)
-- 
2.56.1

