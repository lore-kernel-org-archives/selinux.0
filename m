Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492198;
	b=J5qygyNY/CekDWExgx1VbG7bmLmZUgjWJF9z32O8VKhlxbzqnTu8dlNKKyaFnsYg/V8p
	 6gjyFwUnvmvR25UAb3/3+NQYR1X+EIxDP4wA6fvj2NiRcfhOve1qBdg9qDcXbqDfm4kLU
	 zt9y9W2Quva7P8fjpN3tOoR/2YOlQT/Gt4up3PjHld+EjQ787rQJ527oTY8/MAPYkCiny
	 OIcMTYGHEOJavJ6NK0R3iuOfepunAo5F9UNrCRDk71ZdbFrCLswT35tHNdecgJzeNg9B/
	 bCjFxCCp7DuTLMlBk0d9rDFMn/ft7QniDqRetBfDzIh/PvjsSAcuGhhXO6aZ+aePr6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jeYjV7uPpevJDoVC84FUI7zoNpVPVSm3cD3JHixYM6U=;
	b=QJJumkhgPc5F9TgRox0XGd+oc9KAKPoUwU3RuJB0TaRIBSPQzWXxmgXBZY8Hj/Ep0m/G
	 3L7Aj+pTIZAd1uSBmj3SI+6i6gwfm93etobVNPY8hgN4MyHLMfY8waj3WV3VcQQSToxC8
	 pctXH6DHnxSTlR2Tw/gICg9u/0rKNJtnXjQP4R94LSixjwzvAhEbPlaRZtiuox1n0LW5b
	 s5agU59rUAqM0SJZCOehXjhULkYH3C25qqFQgRzhcM8+EQ+uJ1SjIxcLfMsfZ28XAzeUc
	 hbMA2+vUOVvX+VfcGDPfJY/3S0b8jNT4UbkR7i6N56wmWMgwbL+LOEkkWPBY5pOf3+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nb0VfGR2;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D9A9606A69A
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:09:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D9A9606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nb0VfGR2
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-95275a6db79so579548585a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:09:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492197; x=1799096997; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jeYjV7uPpevJDoVC84FUI7zoNpVPVSm3cD3JHixYM6U=;
        b=nb0VfGR2uwxytnd6DWDY5FrOJJp2Fi+8aQ5mlbhVkHhGLuSgTio24RNAyOMpneZ7UQ
         aiK+OQuupTwvaGtc6+ecMQ4UeRPFIzZ9XDdikyDmcFaprz2LqLu5QUCnLVWhhr89iZcp
         YTrVv9tB08LLwayeht1ziBEtY8VN1UtPj0GfMLZAdZvlYgk+sMIR7DSJ99aupZmGkI3Q
         YZI7MBUaGEsZlJSYgUlHPe7HB5QuWa+HsHbfXYPi941C8pTFueC5CNMEq8OTHOPk12Ld
         U1UYIOewWZOL/fzs1vt2a1fPjO/IAUcMjmuz5VoNxwgVvoSMdqSLYsx/onDdRP80xu9F
         V1RQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492197; x=1799096997;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jeYjV7uPpevJDoVC84FUI7zoNpVPVSm3cD3JHixYM6U=;
        b=r0mjhNdRCDR8Op0HGokkOYuZD3b6m5/j0sec+izDNVbtCNB2I2YyP38dGm7XO8vTgo
         s2Na1zTjB4+jmBS/ChWCSeW9p2RGZrrfWwuKytQA284h2n2S6YjukKGwrr0qJfUVWs6U
         GkKpGvm/AQlLp67c+GhjCrnDDcBOnc22ogTCANhCi1Yxfu+O/da/QtlamMdiy97V1jFY
         IvKch6NQpEHpeLK++6IfId5glPq+FNKUuzjT5qh1J96h2ZnNVbDiaKEItobgVVt+rg8p
         9SzuvJ8e6w1c+cO9nr4uIXHtIcHabkD8ADfcHeEMrtUXKumwTnWMXahIp7o4wGnugtcw
         EJbA==
X-Gm-Message-State: AB4q+uEf0mVrFyHvKIauWgVLAvamaKRfa+ipUBUMJufDVQWIZd9gNhZF
	MDEs4KzZMc5ZdudrL/uNNBxUZGEFQ5hVL8G8IrwYZaf1PadmIWkX13321HGSp6CN
X-Gm-Gg: AZFdTZczYVRxWyaSzWW33fp/MHnCwE32vJBSJIrNz2Jcz2k+FkZpydJ0a3hZrYTzERZ
	oxAcrW0qEj/j5zZ/rrxE0ZYyhLDLqskgKMSoDjpUCjWHPZSv+huiZpVz/2NQFmbkDTKs+BQQN1d
	UzImakT78MvhzQc5/61gXDbRYsYDPMeKKkk1OQnGiwJG5H9Dwt5V2sXuDp9lWhwORNuw/uvBbqS
	VtChmNnrtDlf/KSXx0ocO5I3GGYAsC+OVr9sHX79ZKtVZ/3H9ZRi04xdAgcTawsP2Xl1FVIf2qS
	bUDgHSKpNl34kQKWcv7UwwjB+zhQoztAzYdjVm9buU6emH0iCVhrcbxUNPRie9F3R1OS4j8UO9r
	Vg4BBbnSFULZB0pPqsxQ/npddL1/PPUhRnJZa+BswIjbIzI1yu26fuG0MIP3UI1AYOIYeKNaS9s
	mVt0gWplWQiAVlimE3wP9XKFy5kiXjpGRxQxjgqhxzpyE2iuX7i4TIXgvGBJan28pYCHJJPYSAk
	wetDsHpUVU5WNcznOvNdaJ0vxgNyoitWHGnhMi1dMHP3GgpY8gRU0DHySL4DC//hq+APGsWHrWn
	51Wf4gxGSiuabD593HLefTu+q7sVUcACsR9j1XH96o1XnBPvua6B/fKt9o0Nleuc0Ntyj5CBvlB
	fohaBWvX64vB+mjsLfH43I11WjFAUUwGdbYTF/1G4S3dkThe96hxv9wf7TAOulLsnWFG3kjue87
	29fQj/xhtr6SgT7R44MbSQ/u2u2qi+ZhAJV5qKN3z7oIxv9nz/riOVVF4+ao+9Pug0CcOA
X-Received: by 2002:a05:620a:4150:b0:95c:5f1f:88c1 with SMTP id af79cd13be357-95c5f1f8a4cmr2259214785a.27.1798492196736;
        Mon, 28 Dec 2026 13:09:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.09.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:09:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 283/423] libsemanage: keep the list of ignoredirs for the next commit
Date: Mon, 28 Dec 2026 16:03:54 -0500
Message-ID: <20261228210648.3758819-283-stephen.smalley.work@gmail.com>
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

Of the directories that ignoredirs of semanage.conf lists, only the
first is left out of file_contexts.homedirs from the second commit of
a handle on.  With

    ignoredirs = /var/lib/app;/root

the second commit writes the home directory contexts for /root.
semanage import commits twice when its input has deletions, as the
output of semanage export has.

ignore_setup() splits the string of the configuration in place, which
puts a null byte where each ";" was.  The configuration is read once
for the handle.

Split a copy.

Reference: ANT-2026-T11PMXTB
Fixes: 915b5f885f03 ("libsemanage: add ignoredirs config for genhomedircon")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c               | 14 +++--
 libsemanage/tests/.gitignore                  |  1 +
 libsemanage/tests/Makefile                    |  6 +++
 .../test_genhomedircon_ignoredirs.c           | 52 +++++++++++++++++++
 4 files changed, 70 insertions(+), 3 deletions(-)
 create mode 100644 libsemanage/tests/regression/test_genhomedircon_ignoredirs.c

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index b0fc1f0aa7b9..a0ef32ba1c71 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -162,12 +162,18 @@ static void ignore_free(void)
 	}
 }
 
-static int ignore_setup(char *ignoredirs)
+static int ignore_setup(const char *ignoredirs)
 {
-	char *tok, *saveptr = NULL;
+	char *copy, *tok, *saveptr = NULL;
 	ignoredir_t *ptr = NULL;
 
-	tok = strtok_r(ignoredirs, ";", &saveptr);
+	/* The list belongs to the handle's configuration and is used again
+	 * by every later commit, so tokenize a copy and leave it intact. */
+	copy = strdup(ignoredirs);
+	if (!copy)
+		return -1;
+
+	tok = strtok_r(copy, ";", &saveptr);
 	while (tok) {
 		ptr = calloc(1, sizeof(ignoredir_t));
 		if (!ptr)
@@ -182,9 +188,11 @@ static int ignore_setup(char *ignoredirs)
 		tok = strtok_r(NULL, ";", &saveptr);
 	}
 
+	free(copy);
 	return 0;
 err:
 	free(ptr);
+	free(copy);
 	ignore_free();
 	return -1;
 }
diff --git a/libsemanage/tests/.gitignore b/libsemanage/tests/.gitignore
index 79aae4fd5c51..debccff5f7ef 100644
--- a/libsemanage/tests/.gitignore
+++ b/libsemanage/tests/.gitignore
@@ -20,6 +20,7 @@ test-genhomedircon-default-root
 /test-verify-kernel
 /test-verify-linked
 /test-ro-store-commit-num
+/test-genhomedircon-ignoredirs
 /test-check-ext-changes
 /test-activedb-flush
 /test-port-legacy-range
diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index a8c2694a649e..32cc9eec9e90 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -43,6 +43,7 @@ clean distclean:
 	rm -f test-port-legacy-range
 	rm -f test-hll-filter
 	rm -f test-ro-store-commit-num
+	rm -f test-genhomedircon-ignoredirs
 	rm -f test-check-ext-changes
 	rm -f test-activedb-flush
 	rm -f test-setfiles-link
@@ -81,6 +82,7 @@ test: all test-genhomedircon-parent test-ro-store-policydb test-read-lock-releas
 	./test-verify-kernel
 	./test-verify-linked
 	./test-ro-store-commit-num
+	./test-genhomedircon-ignoredirs
 	./test-check-ext-changes
 	./test-activedb-flush
 	./test-active-modules-error
@@ -137,6 +139,10 @@ test-check-ext-changes: regression/test_check_ext_changes.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-activedb-flush
+
+test: test-genhomedircon-ignoredirs
+test-genhomedircon-ignoredirs: regression/test_genhomedircon_ignoredirs.c ../src/genhomedircon.c ../src/libsemanage.a
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $< ../src/libsemanage.a $(LDLIBS)
 test-activedb-flush: regression/test_activedb_flush.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
diff --git a/libsemanage/tests/regression/test_genhomedircon_ignoredirs.c b/libsemanage/tests/regression/test_genhomedircon_ignoredirs.c
new file mode 100644
index 000000000000..322dbb9f75e4
--- /dev/null
+++ b/libsemanage/tests/regression/test_genhomedircon_ignoredirs.c
@@ -0,0 +1,52 @@
+/* SPDX-License-Identifier: CC0-1.0 */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#ifndef GENERATOR_SOURCE
+#define GENERATOR_SOURCE "../../src/genhomedircon.c"
+#endif
+#include GENERATOR_SOURCE
+#include "semanage_conf.h"
+
+/*
+ * A handle parses semanage.conf once and passes the same ignoredirs string
+ * to genhomedircon on every commit, so each commit on the handle must see
+ * the complete list and leave the configuration as it found it.
+ */
+int main(void)
+{
+	const char list[] = "/var/lib/app;/root;/srv/www";
+	const char *dirs[] = { "/var/lib/app", "/root", "/srv/www" };
+	char path[] = "/tmp/genhomedircon-ignoredirs-XXXXXX";
+	semanage_conf_t *conf;
+	unsigned commit, i;
+	FILE *fp;
+	int fd;
+
+	fd = mkstemp(path);
+	assert(fd >= 0);
+	fp = fdopen(fd, "w");
+	assert(fp);
+	assert(fprintf(fp, "ignoredirs = %s\n", list) > 0);
+	assert(fclose(fp) == 0);
+	conf = semanage_conf_parse(path);
+	assert(unlink(path) == 0);
+	assert(conf && conf->ignoredirs);
+	assert(!strcmp(conf->ignoredirs, list));
+
+	for (commit = 0; commit < 3; commit++) {
+		assert(ignore_setup(conf->ignoredirs) == 0);
+		for (i = 0; i < sizeof(dirs) / sizeof(dirs[0]); i++)
+			assert(ignore(dirs[i]));
+		assert(!ignore("/home"));
+		ignore_free();
+		assert(!ignore(dirs[0]));
+		assert(!strcmp(conf->ignoredirs, list));
+	}
+
+	semanage_conf_destroy(conf);
+	printf("genhomedircon ignoredirs: %u commits passed\n", commit);
+	return 0;
+}
-- 
2.56.1

