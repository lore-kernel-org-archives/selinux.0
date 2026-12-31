Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742560;
	b=2OasMy0cELGA1KAvclTGxhgN8GygrWz10YdkI7puOq4Dw9Jhvifn6AzCzIHeg7VfQxzD
	 JruUGf36Z4s42stsCg7sv+fMeFc6+lfo1jKwpIccqne6yvxtXgQzG72kmi/p++nZayyNj
	 Jh3R9LKbcoC5vZ5nOaAXYsppAoYLd0Wp/KxBiwrT2jDg4U1IDD+kLGV4Nw/I6ujubJrx8
	 uRy8H0fetmfNf0pzwKEPPSj9LbM4+sXu64wKPAWHxcxhkOZgvDHzw4IHw3HwVCVHMHfCc
	 f5n+Mm/zONp5M3Q+eI+CX6KLHSTnvqkN6evMk6ePRqSK3POdodvxkWMgRF2U49O+hLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IrhyUMqu/U4x63hPb+YtuX/bR21rMCtojKsqWG8OVDg=;
	b=P5txMUdGZ0HGmkM1kIjNt5t/My5ZX/1ccqbVUMrnFmlt742YnxFQ9f5gS96NsMNl4f6C
	 7U0ytEeYkI8I6Vj/6QafT1WYDL78fWGtjJVT1MgAq4TzhnXC+3xtXWRtobpOxxyyBRggE
	 mDX1bPY10HtK0AcxjjerI44xw0JssTIqjS8fV5UZd5zSxNdgRSf1QyDUZSyJj4m00Jafx
	 pJB9etuY9zOWj8vllQKWfgKx7+Ab5k4lJm4qJoii30dV+PKAd5IuZ8t8xPAGG0IKTuHXd
	 5NJu0EJ1yMlHtDtzEenG/GeywCG7vKc74ZZQSNCRiHhIz0qQg9Jmrhgvja6HF88+r0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZgS72ne;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77ED606A685
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77ED606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iZgS72ne
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-96409406075so528768085a.3
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742559; x=1799347359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IrhyUMqu/U4x63hPb+YtuX/bR21rMCtojKsqWG8OVDg=;
        b=iZgS72neasi3oSolh3caeVmv/EcXW4Tv+cz4E6EGAjBKy6MV9REctKpvw5GW7OdLVU
         tJcYGYeR7ID5XCkbavUhei31+Uq+KAu1i3ZGvFwR+ZtKViukijIG7hnKR6oyAM3Xpid+
         hLxrmTveuO1iXZAQFhk0+z4hVS+GDgwviHQWakyBPTcSV9GjCUmdSU/tKz06jDbCfJPa
         1rgWQmIxcmiFPJVImvQBW588kHEoWi/be3S5yAcw+A2LjJA5tHl8NV4czNUZQ/eIn8j6
         sm2czLD3hQCdS3oItik4AJeZenv/5m8vyAXSRocNL5j6L3UBAE+ECSlLb0qUtp70eWPr
         DLng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742559; x=1799347359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=IrhyUMqu/U4x63hPb+YtuX/bR21rMCtojKsqWG8OVDg=;
        b=ZRB6brZDcSlTW3b1cVB3IovRj0IYMv+7FS7yj4g72z1vW4Ef8h66a3LFb1FGRqqrnm
         bmEgVTN8DCt6HmUsW9S9P9doorPSq89qosFukoTbAZiLhGtiuUZEE8PqXLaOCIlodjM2
         fmLCpEdvEXPP75WvL+G2pf/6t567Dzb37AqKTLGIqJO7/PU/kHZUMq0F/wVviPLJxMGu
         hGQxsolnN+ZGiWXpNtia8nMbAbQK3aGUl2b1+SEXEtYUx7ABVBf5G0796cfSLU4tQAaz
         trGDPa80mydSncoKGe/M1Ijfo/9erCgQ18ZcnD2Z14iAYvqye06bijSdzU7v0iGJmeSl
         ObdQ==
X-Gm-Message-State: AB4q+uFyUFmUVtV6br5s1sMdnuiHfWaMuguqJG/ZHYwkagfE+9VkVVgH
	b4QR8SCC/F6pdkeBQTBY5fWwMHZcCdJI/uOrDLZn3xQViF5Wk1Bz+274fgDua+tI
X-Gm-Gg: AZFdTZfi96INdnL/83lf1Akp8ydPYg0q2tOvHBMFWVBvi/5iBTJGxxh6FN4MlD8Rj6Y
	6IOmpLxjJ/4n6h++y6Wrwf0KK4w1VuUsVfVXx2zDGjpp9A0ItTImy8P0QyjjONDk4oV7iQZHDm3
	Pf8mlGaqAFBk0CV1at3jcI1MwMNdxfb1Mm3aE1/ohgu1I+/a+eT1/USSZpJbEciV3YA451hIIIz
	YH6AC/rzbp6n1YS+LxljPmuYR33w28j1jE90sCgS1A+qYiQQW/jJHc1gKKte7ab7guF3JMtk0F6
	jKOG7WFEYhkEkfDGo4S1HfJ3tPxZ6YRr9wU5i1PkpAThzV3wvV8CLETMltObgS36q4UJtxlC36U
	Gd8XZ0wXSJtcq6W3uNf2Awfofp53FKK0JqnWfsMZTbJgutZAhSqmPYkRoenbRK3idgQi6SYVBFg
	0fuo+WRMaBpjhXZAYaQAY04Y+TK8/5BNHJnN0xp1aOZsqssYuxTObVy/kfWQN15BAwInBVVpkm3
	Wa2Vwje3HFPmB37j7wzKCrfvg/5JTxP4L8t0LAnwsmcthBoL/QgFAUzlkCVdJba7gLdyEwTwV8y
	RP5RKbOGlzjYADvMwotsyv3fQk1a9PN4m+cxZvj2MdUqXmbY81KMIJTMzeaLGyYc1wPJ8W67Bdw
	ReEWqQQG6YDN7D6rAywRGckr5ZL+zzAz/iYjSaqMA2IPKJ0jrnYNCpVObQ3p+uq1bXzqLrjgTp+
	7nfpYs5D5UkW/rbwEhbrXp66bcmYNEk0MzaVOgrEjtF6it8noh/vlg9nib3/G+uJhforrM
X-Received: by 2002:a05:620a:40ce:b0:94c:dc76:b59c with SMTP id af79cd13be357-95627c1eceemr5920746285a.6.1798742558441;
        Thu, 31 Dec 2026 10:42:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 3/9] libselinux/tests: leave out the tests that wrap with -flto
Date: Thu, 31 Dec 2026 13:42:16 -0500
Message-ID: <20261231184223.539356-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
References: <20261231184223.539356-1-stephen.smalley.work@gmail.com>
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

Most of the tests replace or count calls with the linker's --wrap, and
with link time optimization, such as the -flto=auto of Fedora's build
flags, a test cannot rely on that:

- A call from one object of the link to a function that another of them
  defines is settled before the linker can wrap it.  Many of the tests
  wrap functions of libselinux.a itself, such as security_check_context()
  and selinux_status_open().

- Where the compiler sees a test and the library as one, it takes the
  wrapper of a C library function for that function.
  test-selinuxmnt-heap counts the strdup() of set_selinuxmnt() in its
  wrapper.  With set_selinuxmnt() inlined into the test, the compiler
  knows that strdup() does not change the counter, and the check that
  follows is compiled as one that always fails.

Whether a test then fails on correct code depends on the compiler and
on the host.  With gcc 16 ten of them fail on a host with SELinux
enabled.  test-mutex-init-missing passes there, although avc_open()
calls selinux_status_open() itself and not the wrapper of the test, and
fails on a host without SELinux.

So leave every test that wraps a function out of a build that has -flto
in CFLAGS or LDFLAGS, and print a line for each.  libsepol/tests does
the same for one of its tests.

Such a test is not built in that build either, as nothing would run the
program: it is a prerequisite of the target test only without -flto.
The link of test-restorecon-digest was reported to fail with gcc 14.4.1,
-O2 -flto=auto -ffat-lto-objects and GNU ld 2.41, and to succeed with
GNU ld 2.44.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/Makefile | 207 +++++++++++++++++++++-----------------
 1 file changed, 113 insertions(+), 94 deletions(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 34a1165014e2..f94a8ca00160 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -9,6 +9,24 @@ WRAPS = getfilecon_raw setfilecon_raw getxattr fsetxattr pthread_cond_wait fstat
 ERROR_WRAPS = getfilecon_raw setfilecon_raw lgetfilecon_raw lsetfilecon_raw
 ERRNO_WRAPS = $(ERROR_WRAPS) close closedir fdopendir readdir readdir64 fstatfs fstatfs64 openat openat64 fstat fstat64 __fstat64_time64 reallocarray
 
+# With link time optimization a test cannot rely on -Wl,--wrap.  A call from
+# one object of the link to a function that another of them defines is settled
+# before the linker can wrap it.  And where the compiler sees a test and the
+# library as one, it takes the wrapper of a C library function for that
+# function.  Whether a test then fails depends on the compiler and on the
+# host, so every test that wraps a function is left out of a build with -flto.
+# It is not built then either: it is a prerequisite of $(TEST_THAT_WRAPS),
+# which is the target test without -flto and a target that nothing asks for
+# with it.
+ifeq (,$(findstring -flto,$(CFLAGS) $(LDFLAGS)))
+NOT_WITH_LTO =
+TEST_THAT_WRAPS = test
+else
+NOT_WITH_LTO = @echo "left out with -flto:"
+TEST_THAT_WRAPS = not-with-lto
+endif
+.PHONY: not-with-lto
+
 test-restorecon-digest: test_restorecon_digest.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
@@ -21,93 +39,94 @@ test-restorecon-errno: test_restorecon_errno.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERRNO_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
 .PHONY: test clean
-test: test-context-level
+$(TEST_THAT_WRAPS): test-context-level
 
 test-context-level: test_context_level.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getcon,--wrap=security_check_context,--wrap=context_new,--wrap=context_range_set,--wrap=context_to_str $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-hash test-substitution-restorecon test-readable-fallback test-digest-inputs test-load-policy-version test-auxiliary-duplicates test-android-specfiles test-regex-tls test-policy-root-boundary test-match-limit test-avc-lock-failure test-descendant-oom test-regex-context-lifetime test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-precompiled-regex-anchoring test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-none-precedence test-regex-stems test-label-read-error test-label-cmp test-literal-order test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled test-restorecon-xdev-overlay test-literal-duplicates test-avc-netlink-handover
-	./test-restorecon-digest
-	./test-restorecon-stale-digest
-	./test-restorecon-errors
-	./test-restorecon-errno
-	./test-restorecon-exclude
-	./test-restorecon-xdev
-	./test-label-init-oom
-	./test-label-merge ../utils/sefcontext_compile
+$(TEST_THAT_WRAPS): test-restorecon-digest test-restorecon-errors test-restorecon-errno test-restorecon-exclude test-restorecon-xdev test-label-init-oom test-label-merge test-substitution-restorecon test-digest-inputs test-load-policy-version test-android-specfiles test-regex-tls test-match-limit test-avc-lock-failure test-descendant-oom test-avc-stale-locks test-check-access-unknown test-regex-context-exit test-class-lookup-failure test-restorecon-customizable test-seuser-group-lookup test-label-read-error test-restorecon-openat2 test-mutex-init-missing test-restorecon-relabeled test-restorecon-xdev-overlay test-avc-netlink-handover
+test: test-substitution-hash test-readable-fallback test-auxiliary-duplicates test-policy-root-boundary test-regex-context-lifetime test-precompiled-regex-anchoring test-none-precedence test-regex-stems test-label-cmp test-literal-order test-literal-duplicates
+	$(NOT_WITH_LTO) ./test-restorecon-digest
+	$(NOT_WITH_LTO) ./test-restorecon-stale-digest
+	$(NOT_WITH_LTO) ./test-restorecon-errors
+	$(NOT_WITH_LTO) ./test-restorecon-errno
+	$(NOT_WITH_LTO) ./test-restorecon-exclude
+	$(NOT_WITH_LTO) ./test-restorecon-xdev
+	$(NOT_WITH_LTO) ./test-label-init-oom
+	$(NOT_WITH_LTO) ./test-label-merge ../utils/sefcontext_compile
 	./test-label-fallback ../utils/sefcontext_compile
-	LD_LIBRARY_PATH=../src ./test-optional-files ../utils/sefcontext_compile
+	$(NOT_WITH_LTO) LD_LIBRARY_PATH=../src ./test-optional-files ../utils/sefcontext_compile
 	./test-substitution-hash
-	./test-substitution-restorecon
+	$(NOT_WITH_LTO) ./test-substitution-restorecon
 	LD_LIBRARY_PATH=../src ./test-readable-fallback ../utils/sefcontext_compile
-	./test-digest-inputs
-	./test-load-policy-version
+	$(NOT_WITH_LTO) ./test-digest-inputs
+	$(NOT_WITH_LTO) ./test-load-policy-version
 	./test-auxiliary-duplicates ../utils/sefcontext_compile
-	./test-android-specfiles
+	$(NOT_WITH_LTO) ./test-android-specfiles
 	$(PYTHON) test_policy_open.py
 	$(PYTHON) test_chcon_recursive.py
 	$(PYTHON) test_install.py
-	./test-regex-tls
+	$(NOT_WITH_LTO) ./test-regex-tls
 	./test-policy-root-boundary
-	./test-match-limit
-	./test-avc-lock-failure
-	./test-descendant-oom
+	$(NOT_WITH_LTO) ./test-match-limit
+	$(NOT_WITH_LTO) ./test-avc-lock-failure
+	$(NOT_WITH_LTO) ./test-descendant-oom
 	./test-regex-context-lifetime ../src/libselinux.so.1
-	./test-regex-context-exit
+	$(NOT_WITH_LTO) ./test-regex-context-exit
 	./test-precompiled-regex-anchoring
-	./test-context-level
-	./test-avc-stale-locks
-	./test-avc-audit-fields
-	./test-check-access-unknown
-	./test-class-lookup-failure
-	./test-restorecon-customizable
-	./test-customizable-load
-	./test-seuser-group-lookup
+	$(NOT_WITH_LTO) ./test-context-level
+	$(NOT_WITH_LTO) ./test-avc-stale-locks
+	$(NOT_WITH_LTO) ./test-avc-audit-fields
+	$(NOT_WITH_LTO) ./test-check-access-unknown
+	$(NOT_WITH_LTO) ./test-class-lookup-failure
+	$(NOT_WITH_LTO) ./test-restorecon-customizable
+	$(NOT_WITH_LTO) ./test-customizable-load
+	$(NOT_WITH_LTO) ./test-seuser-group-lookup
 	./test-none-precedence ../utils/sefcontext_compile
 	./test-regex-stems ../utils/sefcontext_compile
-	./test-label-read-error ../utils/sefcontext_compile
-	./test-default-lookup-error ../utils/sefcontext_compile
+	$(NOT_WITH_LTO) ./test-label-read-error ../utils/sefcontext_compile
+	$(NOT_WITH_LTO) ./test-default-lookup-error ../utils/sefcontext_compile
 	./test-label-cmp ../utils/sefcontext_compile
 	./test-literal-order ../utils/sefcontext_compile
-	./test-restorecon-openat2
-	./test-mutex-init-missing
-	./test-restorecon-relabeled
-	./test-restorecon-xdev-overlay
+	$(NOT_WITH_LTO) ./test-restorecon-openat2
+	$(NOT_WITH_LTO) ./test-mutex-init-missing
+	$(NOT_WITH_LTO) ./test-restorecon-relabeled
+	$(NOT_WITH_LTO) ./test-restorecon-xdev-overlay
 	./test-literal-duplicates ../utils/sefcontext_compile
-	./test-avc-netlink-handover
-	./test-lsetfilecon-default
-	./test-getdefaultcon-status
-	./test-raw-context-to-color
-	./test-digest-none
+	$(NOT_WITH_LTO) ./test-avc-netlink-handover
+	$(NOT_WITH_LTO) ./test-lsetfilecon-default
+	$(NOT_WITH_LTO) ./test-getdefaultcon-status
+	$(NOT_WITH_LTO) ./test-raw-context-to-color
+	$(NOT_WITH_LTO) ./test-digest-none
 	./test-digest-rule-order
-	./test-restorecon-alt-rootpath
-	./test-restorecon-foreign-proc
+	$(NOT_WITH_LTO) ./test-restorecon-alt-rootpath
+	$(NOT_WITH_LTO) ./test-restorecon-foreign-proc
 	./test-matchpathcon-realpath
 	./test-avcstat
-	./test-setrans-cache
-	./test-restorecon-syslog
-	./test-query-user-context
-	./test-manual-context
-	./test-audit2why-reason-buf
-	./test-avc-open-setenforce
-	./test-context-check-failure
-	./test-restorecon-xattr-symlink
-	./test-setexecfilecon
-	./test-selinuxmnt-heap
-	./test-substitution-oom
-	./test-netlink-overrun
+	$(NOT_WITH_LTO) ./test-setrans-cache
+	$(NOT_WITH_LTO) ./test-restorecon-syslog
+	$(NOT_WITH_LTO) ./test-query-user-context
+	$(NOT_WITH_LTO) ./test-manual-context
+	$(NOT_WITH_LTO) ./test-audit2why-reason-buf
+	$(NOT_WITH_LTO) ./test-avc-open-setenforce
+	$(NOT_WITH_LTO) ./test-context-check-failure
+	$(NOT_WITH_LTO) ./test-restorecon-xattr-symlink
+	$(NOT_WITH_LTO) ./test-setexecfilecon
+	$(NOT_WITH_LTO) ./test-selinuxmnt-heap
+	$(NOT_WITH_LTO) ./test-substitution-oom
+	$(NOT_WITH_LTO) ./test-netlink-overrun
 	./test-config-mode
-	./test-label-init-failure
-	./test-context-new
+	$(NOT_WITH_LTO) ./test-label-init-failure
+	$(NOT_WITH_LTO) ./test-context-new
 	./test-boolean-sub
-	./test-matchpathcon-fini
-	./test-avc-create-reload
-	./test-label-parse-oom
-	./test-compare-order ../utils/sefcontext_compile
+	$(NOT_WITH_LTO) ./test-matchpathcon-fini
+	$(NOT_WITH_LTO) ./test-avc-create-reload
+	$(NOT_WITH_LTO) ./test-label-parse-oom
+	$(NOT_WITH_LTO) ./test-compare-order ../utils/sefcontext_compile
 	./test-validate-lifetime
-	./test-matchpathcon-verify
-	./test-restorecon-mounts
-	./test-class-cache-flush
+	$(NOT_WITH_LTO) ./test-matchpathcon-verify
+	$(NOT_WITH_LTO) ./test-restorecon-mounts
+	$(NOT_WITH_LTO) ./test-class-cache-flush
 
 clean:
 	rm -f test-config-mode
@@ -188,11 +207,11 @@ test-label-init-oom: test_label_init_oom.c ../src/libselinux.a
 test-label-merge: test_label_merge.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -I../src -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ -Wl,--wrap=reallocarray $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-avc-audit-fields
+$(TEST_THAT_WRAPS): test-avc-audit-fields
 test-avc-audit-fields: test_avc_audit_fields.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_getenforce,--wrap=selinux_status_open,--wrap=selinux_status_close,--wrap=security_class_to_string,--wrap=security_av_perm_to_string $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-stale-digest
+$(TEST_THAT_WRAPS): test-restorecon-stale-digest
 test-restorecon-stale-digest: test_restorecon_stale_digest.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
 
@@ -200,11 +219,11 @@ test: test-label-fallback
 test-label-fallback: test_label_fallback.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-optional-files
+$(TEST_THAT_WRAPS): test-optional-files
 test-optional-files: test_optional_files.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=mmap,--wrap=mmap64,--wrap=fopen,--wrap=fopen64,--wrap=fread,--wrap=__fread_chk,--wrap=realloc,--wrap=digest_add_specfile,--wrap=stat,--wrap=stat64,--wrap=__stat64_time64 $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-default-lookup-error
+$(TEST_THAT_WRAPS): test-default-lookup-error
 test-default-lookup-error: test_default_lookup_error.c ../src/selinux_config.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ test_default_lookup_error.c ../src/libselinux.a -Wl,--wrap=faccessat $(PCRE_LDLIBS) -pthread
 
@@ -270,7 +289,7 @@ test-class-lookup-failure: test_class_lookup_failure.c ../src/libselinux.a
 test-restorecon-customizable: test_restorecon_customizable.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw,--wrap=setfilecon_raw,--wrap=lsetfilecon_raw,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-customizable-load
+$(TEST_THAT_WRAPS): test-customizable-load
 # as for is_customizable_type.c
 test-customizable-load: override CFLAGS += -fexceptions
 test-customizable-load: test_customizable_load.c ../src/libselinux.a
@@ -313,15 +332,15 @@ test-literal-duplicates: test_literal_duplicates.c ../src/libselinux.a
 test-avc-netlink-handover: test_avc_netlink_handover.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=socket,--wrap=bind,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-lsetfilecon-default
+$(TEST_THAT_WRAPS): test-lsetfilecon-default
 test-lsetfilecon-default: test_lsetfilecon_default.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=lsetfilecon_raw $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-getdefaultcon-status
+$(TEST_THAT_WRAPS): test-getdefaultcon-status
 test-getdefaultcon-status: test_getdefaultcon_status.c ../utils/getdefaultcon.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a -Wl,--wrap=is_selinux_enabled,--wrap=security_check_context,--wrap=getseuser $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-digest-none
+$(TEST_THAT_WRAPS): test-digest-none
 test-digest-none: test_digest_none.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=setfilecon_raw,--wrap=getxattr,--wrap=fsetxattr,--wrap=fremovexattr,--wrap=fstatfs,--wrap=fstatfs64 $(PCRE_LDLIBS) -ldl -pthread
 
@@ -330,27 +349,27 @@ test-digest-rule-order: test_digest_rule_order.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
 ALT_ROOTPATH_WRAPS = $(ERROR_WRAPS) getxattr fgetxattr fsetxattr fremovexattr statfs statfs64 fstatfs fstatfs64
-test: test-restorecon-alt-rootpath
+$(TEST_THAT_WRAPS): test-restorecon-alt-rootpath
 
-test: test-raw-context-to-color
+$(TEST_THAT_WRAPS): test-raw-context-to-color
 test-raw-context-to-color: test_raw_context_to_color.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=access,--wrap=connect $(PCRE_LDLIBS) -ldl -pthread
 test-restorecon-alt-rootpath: test_restorecon_alt_rootpath.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ALT_ROOTPATH_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-avc-open-setenforce
+$(TEST_THAT_WRAPS): test-avc-open-setenforce
 test-avc-open-setenforce: test_avc_open_setenforce.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_getenforce,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
 SETEXECFILECON_WRAPS = is_selinux_enabled security_getenforce string_to_security_class getcon getcon_raw getfilecon getfilecon_raw security_compute_create security_compute_create_raw setexeccon setexeccon_raw
-test: test-setexecfilecon
+$(TEST_THAT_WRAPS): test-setexecfilecon
 test-setexecfilecon: test_setexecfilecon.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SETEXECFILECON_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
 # The wrappers of strdup() and free() change variables of the test, which
 # the compiler does not expect of the C library's functions: -fno-builtin.
 SELINUXMNT_WRAPS = strdup free
-test: test-selinuxmnt-heap
+$(TEST_THAT_WRAPS): test-selinuxmnt-heap
 test-selinuxmnt-heap: test_selinuxmnt_heap.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -fno-builtin $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SELINUXMNT_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
@@ -359,28 +378,28 @@ test-config-mode: test_config_mode.c ../src/selinux_config.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a $(PCRE_LDLIBS) -ldl -pthread
 
 NETLINK_WRAPS = socket bind poll __poll_chk recv recvfrom __recvfrom_chk security_getenforce security_compute_av_flags_raw
-test: test-netlink-overrun
+$(TEST_THAT_WRAPS): test-netlink-overrun
 test-netlink-overrun: test_netlink_overrun.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(NETLINK_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-substitution-oom
+$(TEST_THAT_WRAPS): test-substitution-oom
 test-substitution-oom: test_substitution_oom.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc,--wrap=free $(PCRE_LDLIBS) -ldl -pthread
 
 XATTR_WRAPS = getxattr fgetxattr removexattr fremovexattr statfs statfs64
-test: test-restorecon-xattr-symlink
+$(TEST_THAT_WRAPS): test-restorecon-xattr-symlink
 test-restorecon-xattr-symlink: test_restorecon_xattr_symlink.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(XATTR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-context-check-failure
+$(TEST_THAT_WRAPS): test-context-check-failure
 test-context-check-failure: test_context_check_failure.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_check_context $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-label-init-failure
+$(TEST_THAT_WRAPS): test-label-init-failure
 test-label-init-failure: test_label_init_failure.c android-label.o android-backend.o ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-context-new
+$(TEST_THAT_WRAPS): test-context-new
 test-context-new: test_context_new.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
@@ -389,20 +408,20 @@ test-boolean-sub: test_boolean_sub.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
 AVC_RELOAD_WRAPS = security_getenforce security_compute_av_flags_raw security_compute_create_raw security_compute_member_raw
-test: test-avc-create-reload
+$(TEST_THAT_WRAPS): test-avc-create-reload
 test-avc-create-reload: test_avc_create_reload.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(AVC_RELOAD_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
 PARSE_OOM_WRAPS = malloc calloc strdup getline __getdelim sscanf __isoc99_sscanf __isoc23_sscanf
-test: test-label-parse-oom
+$(TEST_THAT_WRAPS): test-label-parse-oom
 test-label-parse-oom: test_label_parse_oom.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(PARSE_OOM_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-matchpathcon-fini
+$(TEST_THAT_WRAPS): test-matchpathcon-fini
 test-matchpathcon-fini: test_matchpathcon_fini.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=reallocarray $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-restorecon-foreign-proc
+$(TEST_THAT_WRAPS): test-restorecon-foreign-proc
 test-restorecon-foreign-proc: test_restorecon_foreign_proc.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ERROR_WRAPS) statfs statfs64) $(PCRE_LDLIBS) -ldl -pthread
 
@@ -411,7 +430,7 @@ test-restorecon-foreign-proc: test_restorecon_foreign_proc.c ../src/libselinux.a
 test-python-realpath-not-final:
 	$(PYTHON) test_realpath_not_final.py
 
-test: test-compare-order
+$(TEST_THAT_WRAPS): test-compare-order
 test-compare-order: test_compare_order.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -DUSE_PCRE2 -DPCRE2_CODE_UNIT_WIDTH=8 $(LDFLAGS) -o $@ $^ -Wl,--wrap=calloc $(PCRE_LDLIBS) -ldl -pthread
 
@@ -419,7 +438,7 @@ test: test-validate-lifetime
 test-validate-lifetime: test_validate_lifetime.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-class-cache-flush
+$(TEST_THAT_WRAPS): test-class-cache-flush
 test-class-cache-flush: test_class_cache_flush.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_compute_av_flags_raw $(PCRE_LDLIBS) -ldl -pthread
 
@@ -428,7 +447,7 @@ test-matchpathcon-realpath: test_matchpathcon_realpath.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
 
 MOUNTS_WRAPS = getfilecon_raw lgetfilecon_raw is_selinux_enabled fopen fopen64 poll
-test: test-restorecon-mounts
+$(TEST_THAT_WRAPS): test-restorecon-mounts
 test-restorecon-mounts: test_restorecon_mounts.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(MOUNTS_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
@@ -437,27 +456,27 @@ test: test-avcstat
 test-avcstat: test_avcstat.c ../utils/avcstat.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $<
 
-test: test-setrans-cache
+$(TEST_THAT_WRAPS): test-setrans-cache
 test-setrans-cache: test_setrans_cache.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=access,--wrap=connect,--wrap=clock_gettime $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-query-user-context
+$(TEST_THAT_WRAPS): test-query-user-context
 test-query-user-context: test_query_user_context.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled,--wrap=security_check_context $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-manual-context
+$(TEST_THAT_WRAPS): test-manual-context
 test-manual-context: test_manual_context.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled,--wrap=security_check_context $(PCRE_LDLIBS) -ldl -pthread
 
 SYSLOG_WRAPS = $(ERROR_WRAPS) syslog __syslog_chk __vsyslog_chk __syslogieee128 __syslog_chkieee128 __vsyslog_chkieee128
-test: test-restorecon-syslog
+$(TEST_THAT_WRAPS): test-restorecon-syslog
 test-restorecon-syslog: test_restorecon_syslog.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SYSLOG_WRAPS)) $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-audit2why-reason-buf
+$(TEST_THAT_WRAPS): test-audit2why-reason-buf
 test-audit2why-reason-buf: test_audit2why_reason_buf.c python-stub/Python.h ../src/audit2why.c ../src/libselinux.a ../../libsepol/src/libsepol.a
 	$(CC) -Ipython-stub $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a ../../libsepol/src/libsepol.a -Wl,--wrap=sepol_compute_av_reason_buffer,--wrap=free $(PCRE_LDLIBS) -ldl -pthread
 
-test: test-matchpathcon-verify
+$(TEST_THAT_WRAPS): test-matchpathcon-verify
 test-matchpathcon-verify: test_matchpathcon_verify.c ../utils/matchpathcon.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libselinux.a -Wl,--wrap=lgetxattr,--wrap=security_canonicalize_context_raw $(PCRE_LDLIBS) -ldl -pthread
-- 
2.56.1

