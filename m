Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492045;
	b=1jCWaq8A1sFvSBk+4+r8oSNI1gWq3jFReGbnG0mUg7qZoI56yRZT4CGxKaMC98eaMWS9
	 kBor+HUTRCKwglxb8YmtYnaZC07uUcxzyw+OwY36anYy4Jyui0e0LTFBt+g8pQDa0rXS0
	 5E3tBL/7pWvuYT1i2554IsRsPusikce1L/c9g9yjX9O5rvLMnnkvP6W8YqlKaAegWoUii
	 gXk0+wROH4SpJbaFuNIWIFnBqUPMeqWkjq7Skrg3QNo29LTM29m6WSS8BrTzbHsk6x+xS
	 SEaNx7kcqoPnet4PCf65H7+BBxhitZ5M6kSlbu7I/T6UOWR4KxORDyXBIhqoWwccp9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=oLv9W97gB111aNa5/pdTJAYvzn0ZUqElgT1zMiW7zik=;
	b=yLZrxRTpxx/G2BKgNRKS4nYVB6EcV7AGlw0AGw3oRkZNpYEA8PP6fZbGs3/M7kpAakNa
	 q+qqoVL0UfPEKqK5iGPTxGNPn4muYHE3/HWSonzTrxeVMD/hGE/ugVlLEdvDzH4w2ku4J
	 0kPfPAtu0Ck4I7uiLDcF/41LhKST3/BekC7MM6207BvyeyQGr0VMMrX41q1w25lQjI3d9
	 BTYEf1ChcODOsf1gwgnoTySsGi5tKbn4djoeTK6Fb/PKH3C5LcVI3bfKrn/eCTh9Kxv+B
	 yNrXSxFpxXiBa/2cRDflFncxYSDu2LtRQRHn+vmLHk5je/RTOvF+sVFYzhtoja4FgRw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr6TLl9n;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C418A606A687
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C418A606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Zr6TLl9n
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-5607be82928so91762241cf.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492044; x=1799096844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oLv9W97gB111aNa5/pdTJAYvzn0ZUqElgT1zMiW7zik=;
        b=Zr6TLl9nWaMqvrNkz66AxgRoTB3+4wb90PobW4df8Gl0Q4vxu43G9iaqzz/UuP5LS8
         8iwNScrKSbVDiQ+ZBdpwlsZf7MQ6W2lGeri4ps+0HoVqvfy4Lz6GQiNbD06RBV43xaJ9
         Gu2dQIrYKgL2VNyRsVots/bvcNhGdYj2NCvXePaGrTbM4g64sgseURiCupQcpLAudbAd
         H/pnbTV6i+bNL5B0bOnxBZMj35UljbEruNanvNELgeFWyizy67iCr/6G0vC4h/qJcCjw
         4oMEb2XoTrv+DywYs5pbMbtJs/BAGcLpZ1eBzYRKV5wknyP+VSR4O4uWKBAGcYROZumO
         H3ng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492044; x=1799096844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=oLv9W97gB111aNa5/pdTJAYvzn0ZUqElgT1zMiW7zik=;
        b=zcf8yWUXn7QF/MTfIvdCzKQA1nla89/usOK1gC8zSm7hA6jDqMeS+U4wVS1Y1YH7Gj
         lU17hauiQVAPefJYvKBsNL2sISOwtAnC2jKpx9yGm2tXHFtrQf6CcL1VD7/V/cFqWksP
         Y5IjDTZ9kfXr+HMQasL4M/yWZb7ii+JZKNKPfZtYeUjzZFB4Axl/uH/21RNxfRvqnfE4
         oJfkOlXPwzALDegxZLIS3wwoDUvWMRzB6PMdDg+a0YMTSLKoGX0saXrGsmAoHr8obCWv
         eTG+BYmizpdypAt8kq1RRvjpYpzFmuIz/gsnMwVRbe1lxdpTdpMLna60INWNJiRo1dEY
         KY+Q==
X-Gm-Message-State: AB4q+uHTgu1x7ozpeqMMRYkQs7eChTNYGx72OJWpUCGdB6zOKE3srIcG
	2tR1K5c4mfbByy3/k9VxK8QKHTt/KGMccuzeGw6lb+hGAtp0j4s/A28LMdtsnE3n
X-Gm-Gg: AZFdTZcxG6E4JByrtfLxLAr9n966usC2jOxtoVrNuyB/ujC4zGYw81jG/zhEEdzSBZI
	MGt3YvxdZzNmNCSHqje8xAb6U8dv2XNR3EezzRlLU+X3+WO/7F3pZpA1VfQcH+QLjudWUeweCdk
	zZ8P5LPTl8iDse9Ci19KEdgDfHNrwO6KUloBHlXgVrQBWadMYFvZmA8Kyyr3L4TNsZ6rzmC08C7
	s33xvoOLjo8wesjVW5gasKwp01znolxomiWgGelSF+soTLV2ih0xMWI8VL1/0j3TbYXBoQQ19cE
	JPn9PU5otQW0Wu14YRiy9my58TEv6Cmf0+nzUr6ZA4rrDrfFKCYza9ohRtcgNkFcbzq/Pet8Vc/
	aPs+xp3N3whTfj6QZ4KQQGUEXZGlWqj8uJeihr75a/G5/ezWeD3SA6EQTbYKs164yWNgnG20F2M
	pcQIy7fKe0zIflJcGx75AmlUsNnSDNlA0K3x3yWNXTB68MI8Bn4zfoxBZeGumSM/IbaqQGyMg3O
	JHFg3Uu/xs1buR9j7flEIS41JmGbcW/w+bLg3W35NReJXxBDLzklrXt2KAk6NJza4CG3Dg5uYO7
	LeCJT/R5RwgMa0R+t7s0RYiZplGmXZasIoM169oTsb/SLgkisYSTV8wLjwUNIrYIx4eUugAhBDi
	jogU/I31cTnNJo0Xg3SECJ9XYxmzfjoRKpZ1xtOeCO9sbBKvMyD3fhb6WRenwLVrG2bFFm42BJl
	9lDuzGSWxgNYKqIL8/mITyA35FnREsJ8Pdp1Bmc3YSDzppM9NBqBvITEEwPLAEXLlOwaYR8Vvc1
	Uf56hJrv30ZQl7t3Q==
X-Received: by 2002:a05:620a:2986:b0:949:6b50:417e with SMTP id af79cd13be357-9562b5548f1mr4137446785a.27.1798492043751;
        Mon, 28 Dec 2026 13:07:23 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:23 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 023/423] libselinux: do not need libpthread for the customizable_types cleanup
Date: Mon, 28 Dec 2026 15:59:34 -0500
Message-ID: <20261228210648.3758819-23-stephen.smalley.work@gmail.com>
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

Commit 682875ec8c13 reads customizable_types between
pthread_cleanup_push() and pthread_cleanup_pop(), so that a thread
that is canceled during the read releases the stream and the list.
With glibc these are macros that call __pthread_register_cancel(),
__pthread_unregister_cancel() and __pthread_unwind_next(). glibc has
these in libc since 2.34; before that they are only in libpthread.

libselinux is not linked with libpthread, and is linked with -z defs.
It declares the pthread functions that it calls weak and tests for
them, which cannot be done for the calls inside these macros. They
are the first strong references of this kind in the library, and with
glibc older than 2.34, e.g. on RHEL 8, linking libselinux.so should
fail with undefined references to them, as should a program that links
libselinux.a without -pthread.

The macros only call these functions in code that is compiled without
exceptions. With -fexceptions they register nothing: the handler is the
cleanup of a local variable, and the unwinding of a canceled thread runs
it, which takes libgcc_s and nothing of libpthread. The default CFLAGS
of libselinux have -fexceptions, but CFLAGS given to make, as the
top-level Makefile and the distributions do, replace them.

Compile is_customizable_type.c with -fexceptions whatever CFLAGS are
given, so that the handler stays and a canceled thread still releases
the stream and the list with every glibc.

Only where that does not enable exceptions with glibc older than 2.34,
in a build that does not use this Makefile or with a compiler that has
none for C, leave the cleanup handler out and release the stream and
the list directly after the read. That is what releases up to 3.12.1
did, which read the file under pthread_once() without a handler: a
thread that is canceled during the read leaks the stream and what it
has read, and the next caller reads the file again.

test-customizable-load is compiled with the same flag and expects the
stream of the canceled thread to stay open only in that case.

Fixes: 682875ec8c13 ("libselinux: preload customizable_types for restorecon, retry failed loads")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/Makefile                   |  5 +++++
 libselinux/src/is_customizable_type.c     | 27 ++++++++++++++++++++++-
 libselinux/tests/Makefile                 |  2 ++
 libselinux/tests/test_customizable_load.c | 14 ++++++++++++
 4 files changed, 47 insertions(+), 1 deletion(-)

diff --git a/libselinux/src/Makefile b/libselinux/src/Makefile
index 4decb198f57f..76bf4a7d913c 100644
--- a/libselinux/src/Makefile
+++ b/libselinux/src/Makefile
@@ -175,6 +175,11 @@ $(LIBPC): $(LIBPC).in ../VERSION
 selinuxswig_python_exception.i: exception.sh ../include/selinux/selinux.h
 	bash -e exception.sh > $@ || (rm -f $@ ; false)
 
+# With -fexceptions, the cleanup handler of this file is run by unwinding
+# and needs nothing of libpthread, see there. The default CFLAGS have the
+# flag, but the CFLAGS of a caller replace them.
+is_customizable_type.o is_customizable_type.lo: override CFLAGS += -fexceptions
+
 %.o:  %.c policy.h
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(TLSFLAGS) -c -o $@ $<
 
diff --git a/libselinux/src/is_customizable_type.c b/libselinux/src/is_customizable_type.c
index 150c627c9dc5..253b968a83a5 100644
--- a/libselinux/src/is_customizable_type.c
+++ b/libselinux/src/is_customizable_type.c
@@ -10,6 +10,25 @@
 #include "selinux_internal.h"
 #include "context_internal.h"
 
+/*
+ * pthread_cleanup_push() and pthread_cleanup_pop() are macros. Compiled with
+ * -fexceptions, which the Makefile sets for this file, they call nothing:
+ * the handler is the cleanup of a variable, which the unwinding of a
+ * canceled thread runs. Without it they call functions which glibc has in
+ * libc since 2.34. Before that they are only in libpthread, which libselinux
+ * is not linked with, and the macros call them unconditionally, so they
+ * cannot be made optional like the pthread functions in selinux_internal.h.
+ *
+ * Only a build with such a glibc that does not enable exceptions, by another
+ * way than the Makefile or with a compiler that has none for C, does without
+ * the cleanup handler, as releases up to 3.12.1 did: a thread that is
+ * canceled while it reads the file then leaks the stream and the list.
+ */
+#if defined(__GLIBC__) && __GLIBC__ == 2 && __GLIBC_MINOR__ < 34 && \
+	!(defined(__GNUC__) && defined(__EXCEPTIONS))
+#define NO_CLEANUP_HANDLER
+#endif
+
 static char **customizable_list = NULL;
 /* Whether no types are defined: there is no file, or an empty one */
 static bool customizable_none;
@@ -32,7 +51,7 @@ static void free_list(char **list)
 	free(list);
 }
 
-/* Also runs if the thread is canceled during the read. */
+/* Also runs if the thread is canceled during the read, see above. */
 static void customizable_read_cleanup(void *arg)
 {
 	struct customizable_read *rd = arg;
@@ -106,14 +125,20 @@ static int customizable_read(char ***list)
 	struct customizable_read rd = {};
 	int rc, saved;
 
+#ifndef NO_CLEANUP_HANDLER
 	pthread_cleanup_push(customizable_read_cleanup, &rd);
+#endif
 	rc = customizable_read_lines(&rd);
 	saved = errno;
 	if (!rc) {
 		*list = rd.list;
 		rd.list = NULL;
 	}
+#ifndef NO_CLEANUP_HANDLER
 	pthread_cleanup_pop(1);
+#else
+	customizable_read_cleanup(&rd);
+#endif
 
 	errno = saved;
 	return rc;
diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 970ad4ecba84..9521603b2bae 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -170,6 +170,8 @@ test-restorecon-customizable: test_restorecon_customizable.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=getfilecon_raw,--wrap=lgetfilecon_raw,--wrap=setfilecon_raw,--wrap=lsetfilecon_raw,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
 
 test: test-customizable-load
+# as for is_customizable_type.c
+test-customizable-load: override CFLAGS += -fexceptions
 test-customizable-load: test_customizable_load.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=fopen,--wrap=fopen64 $(PCRE_LDLIBS) -ldl -pthread
 
diff --git a/libselinux/tests/test_customizable_load.c b/libselinux/tests/test_customizable_load.c
index 0dcec233e383..b5ef0379996f 100644
--- a/libselinux/tests/test_customizable_load.c
+++ b/libselinux/tests/test_customizable_load.c
@@ -22,6 +22,15 @@
  * that is canceled must not be kept, nor keep others from loading it.
  */
 
+/*
+ * As in is_customizable_type.c, with the flag that the Makefile sets for
+ * both: no cleanup handler with glibc before 2.34 without exceptions.
+ */
+#if defined(__GLIBC__) && __GLIBC__ == 2 && __GLIBC_MINOR__ < 34 && \
+	!(defined(__GNUC__) && defined(__EXCEPTIONS))
+#define NO_CLEANUP_HANDLER
+#endif
+
 #define CUSTOM_CONTEXT "system_u:object_r:custom_t:s0"
 #define OTHER_CONTEXT "system_u:object_r:other_t:s0"
 
@@ -151,7 +160,12 @@ static void test_cancel(void)
 	assert(pthread_join(thread, &result) == 0);
 	assert(result == PTHREAD_CANCELED);
 	assert(close(fd) == 0);
+#ifndef NO_CLEANUP_HANDLER
 	assert(count_fds() == fds);
+#else
+	/* The canceled thread has left its stream open. */
+	assert(count_fds() == fds + 1);
+#endif
 
 	assert(rmdir(types) == 0);
 	put_types();
-- 
2.56.1

