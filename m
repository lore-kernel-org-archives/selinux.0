Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742560;
	b=mZzqmBmQLDP4Dv6xRHTpzTk+D82lhtXldoFhBy1mGy5NQhfG+tflA97h+/OroySqu8FY
	 weSRe4wNZQ6z5B1Wqr/6SBiJWP26mmMhcJ2B2JTSc6XoMW907ACe+OKu6P6Itw15j1hDZ
	 zseBPaQXpid3Nj82v52/U1wM6BIdLfvHtqbJOzhTQAGsWci/IsiKx0Mjmasw1upLK4sqT
	 YEwp8dCaW3LHgDpfrkpd8IC8mYVrmEb8LPLUNrKqw5VMgJlDV67prnA4cRA5zgw9+DJ/H
	 kB4YCIzY/fl8BBPFh2W9Z1QPtcfJmInfm+szdwtuWFJ7/tHNvQu1eCNe/BkzLuHvFBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742560;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bHxSZhjOSNFdobqBQ/F6iXtWJxxdKqiYPZKK/Q7c3mw=;
	b=SgYZIw336fWGLKtKnu+OYbUGwuz2gA9jRBqO3B8glcymigUbpmn6JlIv7A/FUMyPRCwN
	 QZTVZ9AzOErRgB16Xghdj+AI9hQXozHUWzn8vev6sDTaoMnfKw6VmUs9P7rEIK3u1SwZ3
	 EcSbHGFxugDc5W+HTRBUECpXB/YLPjCT9zFONCr/WHbpR6DB1W8buT6pLMOEVmGQBjanp
	 sLJW97kv3gvUnuV4sZRrgdAMmjXxkMzFV95kB1mNfy7EJtllmAAvAiOW9hCCgQk9Cx0li
	 ZYsPznqTWKEylsMfBtH6EIrB2uHX162LmhmH15kjz5bD12mj3HgH2QOut3ABHxlm01A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="l+iVEF4/";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127DD606A683
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127DD606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l+iVEF4/
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-96409406075so528768585a.3
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742559; x=1799347359; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bHxSZhjOSNFdobqBQ/F6iXtWJxxdKqiYPZKK/Q7c3mw=;
        b=l+iVEF4/YN4b90hnnRMjvSkjSBGZtSZivl5ZF2RSIetZGePbOeJCPvjgHCv1Am+teZ
         u4q4v/YKbh1nwCX3fUNh0fFOXnGkj0Pq7EmSiKghwXO/IL+WzYL2xakGyeHDV3Afyeob
         7GxuqVflQ2B9fFOyxSnnUJaUxCZp4WdfBkdcijGZ0ZUsH0ROAsmZ+DhISDd2mhpp2CZE
         hA8RMPHAmIe0CEKHgEOXBuBAhJFfZHxr+2PmgkLa8RHXlIZwSMkKzHLXS/VsriEvL4Js
         ejSZew29sMpUSAX/GUPsgfqd/Q540GQIlHBsWxUJ+dPrg4JBNSo+2zqa8GjWu3rn9dZV
         Jg9A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742559; x=1799347359;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bHxSZhjOSNFdobqBQ/F6iXtWJxxdKqiYPZKK/Q7c3mw=;
        b=wVyUUM89LXjgZvFaJ0vBYuQHXw0f+8ObSTFbCFFlLX43lSDkJK/5AbGSkag9jtwQZk
         6YYNyeIbvjNaiNSVwkTXG05qbCYqoq0fNzUhtreVt+PdVKeK9h2sKa4C90Dupv7AiEtu
         qcYLvD8aNlT8HHYjDz6hRYMVjwZMdx7K0Gn7hUX6j1idlauSYjWnlpzDsBz6hIN3azmF
         nXVwckuAsAvZYPfTjU6Dse6biUdI7gBKd0id+n2nY0jLsfgwvlrPDNSRQvr57Dns3MBV
         07gg2C39B/zeBiLnLaxB1EqO5FDefTYipEowYoJE8SEgLObXqYDr9I9kp6vQeEHuIpCG
         /ngA==
X-Gm-Message-State: AB4q+uGxuaKWwGdrxb4+GBsDl/91f9TEzHssDNRfh46VgnIvT7ajdsi0
	eVgOTbXclIMCoYYGtVOLUmKrNItJHt+MAT/BqLTYDVlBbkXWsX+T2v9ZQ7K7kI3O
X-Gm-Gg: AZFdTZcs2DHJphpLzrIgI69eExD5Q12oCCxbu8irW+JP0vChUPDL2l8qMxM3lqqzI+z
	FHGDb7WacHTefOQXMjQXqiwnNAfT6zIPk95+Qx9dDD9r+nsVW99JnntS3J0Q6Ji+nvVahcJwjOc
	vAO6TuYoawmNgFdZb1SY5/UZYaeGRxdP618lBeTL8L8YL0v+qLCIosc+dQHBXVXnJsoGqfMz4D3
	Ci2vvx/F70Gr1VOcwja3r9014ODDJMJJBHZBb8X/Om02A+801dxDULIEdAs+IWTj/McNTX8IR0f
	8ArrkyloKrFXt9qOmwNJzsX2NKksUNTZQEVvR5djMxvETS6nQw3opduWqGYsE338gtgt+67R5dg
	HMCzrgsbKfxJexMRYCRSE5gFItfUhAT08Gpiu4ExEUtR8shBLkazd1LEEhzyJJvpipgsMoRGjrg
	AX76NLhBjQnLUK3NJz4Nk++j2awEHxSyrTeA5ZrTKC5aX0MeOmUvYfYQ74DPVyvvX86txt+7PPA
	DpRRWkFEijJ67QJudc2Zctv6KeNWAoECK4krvFJrJ/Hs/PPkXOOLavboAbMjlJ4ZzYshhCtn6kM
	+P7dUIOzRcauxgDGDRjtYhAL1UtSD+cPFwF75mZYbz2moNzrmG1X1QyLfUFWyu1uEN7pVNMvLvn
	KwuC0PaBuHsvPzUmr66koqaxBVroVuh3FSKcvL6pJU1Mn99ldLRLY7L92OetusNSisTcxZFlnt7
	XeUAQuKeWWzKRXMI4kadzZF1I8eE6f17S8YGHrsXUFvltNL4r0xW2X6Crpjm6WjucQBWy0
X-Received: by 2002:a05:620a:44ca:b0:952:6c2b:c973 with SMTP id af79cd13be357-9562ad920e5mr5608793385a.39.1798742558980;
        Thu, 31 Dec 2026 10:42:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.38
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
Subject: [PATCH 4/9] libsemanage/tests: leave out the tests that wrap with -flto
Date: Thu, 31 Dec 2026 13:42:17 -0500
Message-ID: <20261231184223.539356-4-stephen.smalley.work@gmail.com>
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

Many of the tests replace or count calls with the linker's --wrap, and
with link time optimization, such as the -flto=auto of Fedora's build
flags, a test cannot rely on that:

- A call from one object of the link to a function that another of them
  defines is settled before the linker can wrap it.  Many of the tests
  wrap functions of libsemanage.a itself, such as semanage_findval() and
  semanage_fcontext_iterate().

- Where the compiler sees a test and the library as one, it takes the
  wrapper of a C library function for that function.
  test-split-args-oom counts the realloc() calls of
  semanage_reload_policy() in its wrapper.  The compiler knows that
  realloc() does not change the counter and does not read it again after
  the call, so the test sees no call at all.

Whether a test then fails on correct code depends on the compiler and
on the host: with gcc 16 eight of them do.

So leave every test that wraps a function out of a build that has -flto
in CFLAGS or LDFLAGS, and print a line for each.  libsepol/tests does
the same for one of its tests.

Such a test is not built in that build either, as nothing would run the
program: it is a prerequisite of the target test only without -flto.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/tests/Makefile | 114 ++++++++++++++++++++++---------------
 1 file changed, 67 insertions(+), 47 deletions(-)

diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index cccf66c43bec..9bcc8bb803dd 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -15,7 +15,26 @@ override LDLIBS += -lcunit -lbz2 -laudit -lselinux -lsepol $(PCRE2_LDLIBS)
 OBJECTS = $(SOURCES:.c=.o)
 POLICIES = $(CILS:.cil=.policy)
 
-all: $(EXECUTABLE) $(POLICIES) test-config-empty test-ro-store-self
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
+all: $(EXECUTABLE) $(POLICIES) test-ro-store-self
+$(TEST_THAT_WRAPS): test-config-empty
 
 $(EXECUTABLE): $(OBJECTS) ../src/libsemanage.a
 	$(CC) $(LDFLAGS) -o $@ $^ $(LDLIBS)
@@ -79,64 +98,65 @@ clean distclean:
 	rm -f test-pending-user
 	rm -f test-failed-commit
 
-test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-genhomedircon-user-home test-genhomedircon-default-root test-pending-user test-genhomedircon-minuid test-genhomedircon-conflict
+$(TEST_THAT_WRAPS): test-genhomedircon-parent test-genhomedircon-user-home test-genhomedircon-default-root test-genhomedircon-minuid
+test: all test-ro-store-policydb test-read-lock-release test-install-stale-disabled test-ro-store-clear test-pending-user test-genhomedircon-conflict
 	./$(EXECUTABLE)
-	./test-config-empty
-	./test-genhomedircon-parent
+	$(NOT_WITH_LTO) ./test-config-empty
+	$(NOT_WITH_LTO) ./test-genhomedircon-parent
 	./test-ro-store-policydb
 	./test-ro-store-self
 	./test-read-lock-release
 	./test-install-stale-disabled
 	./test-ro-store-clear
 	./test-stale-linked
-	./test-genhomedircon-user-home
-	./test-genhomedircon-default-root
+	$(NOT_WITH_LTO) ./test-genhomedircon-user-home
+	$(NOT_WITH_LTO) ./test-genhomedircon-default-root
 	./test-genhomedircon-conflict
 	./test-pending-user
 	./test-failed-commit
-	./test-failed-install
+	$(NOT_WITH_LTO) ./test-failed-install
 	./test-ro-store-unreadable
 	./test-ro-store-cil-cache
-	./test-genhomedircon-minuid
+	$(NOT_WITH_LTO) ./test-genhomedircon-minuid
 	./test-ro-store-records
 	./test-verify-kernel
 	./test-verify-linked
-	./test-genhomedircon-shells
-	./test-genhomedircon-nested
+	$(NOT_WITH_LTO) ./test-genhomedircon-shells
+	$(NOT_WITH_LTO) ./test-genhomedircon-nested
 	./test-stale-kernel-policy
-	./test-genhomedircon-libuser
-	./test-genhomedircon-slashes
+	$(NOT_WITH_LTO) ./test-genhomedircon-libuser
+	$(NOT_WITH_LTO) ./test-genhomedircon-slashes
 	./test-ro-store-commit-num
 	./test-genhomedircon-ignoredirs
 	./test-check-ext-changes
 	./test-activedb-flush
-	./test-genhomedircon-login-defs
+	$(NOT_WITH_LTO) ./test-genhomedircon-login-defs
 	./test-record-read-error
-	./test-active-modules-error
+	$(NOT_WITH_LTO) ./test-active-modules-error
 	./test-commit-last-module
 	./test-parse-optional-str
 	./test-parse-fetch-int
-	./test-split-args-oom
+	$(NOT_WITH_LTO) ./test-split-args-oom
 	./test-port-legacy-range
-	./test-setfiles-link
+	$(NOT_WITH_LTO) ./test-setfiles-link
 	./test-refresh-cil-checksum
-	./test-genhomedircon-group
-	./test-seuser-duplicate
-	./test-seuser-audit
+	$(NOT_WITH_LTO) ./test-genhomedircon-group
+	$(NOT_WITH_LTO) ./test-seuser-duplicate
+	$(NOT_WITH_LTO) ./test-seuser-audit
 	./test-final-stat-error
 	./test-split-fc
 	./test-findval-indent
-	./test-cache-serial-error
+	$(NOT_WITH_LTO) ./test-cache-serial-error
 	./test-install-file-ext
-	./test-genhomedircon-null-user
-	./test-genhomedircon-member-name
-	./test-genhomedircon-replace
-	./test-genhomedircon-context
+	$(NOT_WITH_LTO) ./test-genhomedircon-null-user
+	$(NOT_WITH_LTO) ./test-genhomedircon-member-name
+	$(NOT_WITH_LTO) ./test-genhomedircon-replace
+	$(NOT_WITH_LTO) ./test-genhomedircon-context
 	./test-copy-file-tmp
 	./test-hll-filter
-	./test-genhomedircon-fcontext-pcre
-	./test-genhomedircon-mapped-homes
-	./test-genhomedircon-shell
+	$(NOT_WITH_LTO) ./test-genhomedircon-fcontext-pcre
+	$(NOT_WITH_LTO) ./test-genhomedircon-mapped-homes
+	$(NOT_WITH_LTO) ./test-genhomedircon-shell
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
@@ -154,13 +174,13 @@ test: test-failed-commit
 test-failed-commit: regression/test_failed_commit.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: test-failed-install
+$(TEST_THAT_WRAPS): test-failed-install
 
-test: test-genhomedircon-libuser
+$(TEST_THAT_WRAPS): test-genhomedircon-libuser
 test-genhomedircon-libuser: regression/test_genhomedircon_libuser.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $< ../src/libsemanage.a -Wl,--wrap=fopen -Wl,--wrap=stat $(LDLIBS)
 
-test: test-genhomedircon-slashes
+$(TEST_THAT_WRAPS): test-genhomedircon-slashes
 SLASHES_WRAPS = semanage_findval semanage_findval_last sepol_context_check getpwent setpwent endpwent getpwnam_r fopen stat semanage_fcontext_iterate
 test-genhomedircon-slashes: regression/test_genhomedircon_slashes.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(SLASHES_WRAPS)) $(LDLIBS)
@@ -176,11 +196,11 @@ test: test-stale-kernel-policy
 test-stale-kernel-policy: regression/test_stale_kernel_policy.c ../src/libsemanage.a
 	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: test-genhomedircon-nested
+$(TEST_THAT_WRAPS): test-genhomedircon-nested
 test-genhomedircon-nested: regression/test_genhomedircon_nested.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(SHELLS_WRAPS)) $(LDLIBS)
 
-test: test-genhomedircon-shells
+$(TEST_THAT_WRAPS): test-genhomedircon-shells
 SHELLS_WRAPS = semanage_findval semanage_findval_last getpwent setpwent endpwent fopen stat semanage_fcontext_iterate
 test-genhomedircon-shells: regression/test_genhomedircon_shells.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(SHELLS_WRAPS)) $(LDLIBS)
@@ -205,7 +225,7 @@ test-genhomedircon-ignoredirs: regression/test_genhomedircon_ignoredirs.c ../src
 test-activedb-flush: regression/test_activedb_flush.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: test-genhomedircon-login-defs
+$(TEST_THAT_WRAPS): test-genhomedircon-login-defs
 LOGIN_DEFS_WRAPS = getpwent setpwent endpwent fopen stat semanage_fcontext_iterate
 test-genhomedircon-login-defs: regression/test_genhomedircon_login_defs.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(LOGIN_DEFS_WRAPS)) $(LDLIBS)
@@ -282,7 +302,7 @@ test: test-parse-fetch-int
 test-parse-fetch-int: regression/test_parse_fetch_int.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: test-split-args-oom
+$(TEST_THAT_WRAPS): test-split-args-oom
 test-split-args-oom: regression/test_split_args_oom.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=malloc -Wl,--wrap=realloc -Wl,--wrap=free $(LDLIBS)
 
@@ -291,7 +311,7 @@ test-commit-last-module: regression/test_commit_last_module.c ../src/libsemanage
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 ALLOC_WRAPS = malloc calloc realloc strdup
-test: test-active-modules-error
+$(TEST_THAT_WRAPS): test-active-modules-error
 test-active-modules-error: regression/test_active_modules_error.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(ALLOC_WRAPS)) $(LDLIBS)
 
@@ -299,11 +319,11 @@ test: test-port-legacy-range
 test-port-legacy-range: regression/test_port_legacy_range.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: test-setfiles-link
+$(TEST_THAT_WRAPS): test-setfiles-link
 test-setfiles-link: regression/test_setfiles_link.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -Wl,--wrap=selinux_restorecon -o $@ $^ $(LDLIBS)
 
-test: test-cache-serial-error
+$(TEST_THAT_WRAPS): test-cache-serial-error
 test-cache-serial-error: regression/test_cache_serial_error.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=semanage_direct_get_serial $(LDLIBS)
 
@@ -319,11 +339,11 @@ test: test-final-stat-error
 test-final-stat-error: regression/test_final_stat_error.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: test-seuser-duplicate
+$(TEST_THAT_WRAPS): test-seuser-duplicate
 test-seuser-duplicate: regression/test_seuser_duplicate.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=audit_open $(LDLIBS)
 
-test: test-seuser-audit
+$(TEST_THAT_WRAPS): test-seuser-audit
 SEUSER_AUDIT_WRAPS = audit_open audit_close audit_log_semanage_message
 test-seuser-audit: regression/test_seuser_audit.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(SEUSER_AUDIT_WRAPS)) $(LDLIBS)
@@ -332,26 +352,26 @@ test: test-install-file-ext
 test-install-file-ext: regression/test_install_file_ext.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: test-genhomedircon-group
+$(TEST_THAT_WRAPS): test-genhomedircon-group
 GROUP_WRAPS = getgrnam_r getpwnam_r getpwent setpwent endpwent semanage_path_subs_canonicalize semanage_fcontext_iterate malloc
 test-genhomedircon-group: regression/test_genhomedircon_group.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(GROUP_WRAPS)) $(LDLIBS)
 
-test: test-genhomedircon-null-user
+$(TEST_THAT_WRAPS): test-genhomedircon-null-user
 NULL_USER_WRAPS = semanage_seuser_list semanage_user_list semanage_user_query semanage_fcontext_iterate getpwnam_r getgrnam_r getpwent setpwent endpwent
 test-genhomedircon-null-user: regression/test_genhomedircon_null_user.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(NULL_USER_WRAPS)) $(LDLIBS)
 
-test: test-genhomedircon-member-name
+$(TEST_THAT_WRAPS): test-genhomedircon-member-name
 MEMBER_NAME_WRAPS = semanage_seuser_list semanage_user_list semanage_fcontext_iterate sepol_context_check getpwnam_r getgrnam_r getpwent setpwent endpwent
 test-genhomedircon-member-name: regression/test_genhomedircon_member_name.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(MEMBER_NAME_WRAPS)) $(LDLIBS)
 
-test: test-genhomedircon-replace
+$(TEST_THAT_WRAPS): test-genhomedircon-replace
 test-genhomedircon-replace: regression/test_genhomedircon_replace.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a -Wl,--wrap=sepol_context_check $(LDLIBS)
 
-test: test-genhomedircon-context
+$(TEST_THAT_WRAPS): test-genhomedircon-context
 CONTEXT_WRAPS = sepol_context_check sepol_policydb_mls_enabled
 test-genhomedircon-context: regression/test_genhomedircon_context.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(CONTEXT_WRAPS)) $(LDLIBS)
@@ -370,14 +390,14 @@ test-hll-filter: regression/test_hll_filter.c ../src/libsemanage.a
 
 FCONTEXT_PCRE_WRAPS = semanage_findval semanage_findval_last getpwent setpwent endpwent fopen stat semanage_fcontext_iterate
 MAPPED_HOMES_WRAPS = semanage_seuser_list semanage_user_list semanage_user_query getpwnam_r getpwent setpwent endpwent semanage_findval semanage_findval_last sepol_policydb_mls_enabled sepol_context_check
-test: test-genhomedircon-mapped-homes
+$(TEST_THAT_WRAPS): test-genhomedircon-mapped-homes
 test-genhomedircon-mapped-homes: regression/test_genhomedircon_mapped_homes.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(MAPPED_HOMES_WRAPS)) $(LDLIBS)
 
 SHELL_WRAPS = semanage_findval semanage_findval_last getpwent setpwent endpwent fopen stat semanage_fcontext_iterate
-test: test-genhomedircon-shell
+$(TEST_THAT_WRAPS): test-genhomedircon-shell
 test-genhomedircon-shell: regression/test_genhomedircon_shell.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(SHELL_WRAPS)) $(LDLIBS)
-test: test-genhomedircon-fcontext-pcre
+$(TEST_THAT_WRAPS): test-genhomedircon-fcontext-pcre
 test-genhomedircon-fcontext-pcre: regression/test_genhomedircon_fcontext_pcre.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(FCONTEXT_PCRE_WRAPS)) $(LDLIBS)
-- 
2.56.1

