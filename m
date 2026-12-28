Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492071;
	b=0nacQw6e+sdOl/unoOKXy3QmmmYLpkIeIlYq9ifijHvBlqfSjCVFbfugk7UOYTQRBqpJ
	 eHOeuAhpZXLa9sPf+qUcOjNjaPbvNU9udKIWNTdnmtSjkyJ6vefgwxjj6sl4I6/t3mFPD
	 TsOCKlhN6cm9btDeZ4Oaug4m34q/uHCvluXpsb1ESJ8Bya/4ePVaoD8hj0Q9aqMZISeXh
	 WeR8lhB4a8PSSyFfoD6PCVmhRKnEIfGAYiaD1rrkXJc0UtxtoPV1sLymfcrMk4ZXmvssw
	 cntr190rafDH2xEqaFiyHJ26+cB2EJgE2qOYxjhmIpGsOp6oX/60vbKFgObqARc0DGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492071;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1S8JFbXqUzOi7IPpCqeJnwnQ0FIm7U/VOzq4WKzRh18=;
	b=dLYXKUTT5onu6Zg6dTc/0MUtWTHYQvBoK33HuTbed0lRI5UyGHvnx82eGVoK3GJsBhDz
	 jCk4WY5CmoRgBGXSiBtW10N85lSptMNuIpoCT7GbmU01Sb/4L/wEhQU9fKqFRvLKXiL1s
	 ajLiNXbDi360K4nnbMPood47AcXqIOgw+hNnNvwFoyd+5s+Q7gRijfzfRbwQkDHfckek8
	 hTraYNg3clSa8pA+4num4OaF+iBZODyqvHU3bDqAQqeWc+VYtiWMOTEBE6jb5oOkDe0h1
	 cjZluvocpRQFn+cubHa7xS1P094fGyk3ZWDRGGw1xd+Q3FTpbcMAbJxe9aE/TaDoadQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrQTdb+J;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B06CE606A693
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B06CE606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yrQTdb+J
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94bc68130cfso584869985a.2
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492070; x=1799096870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1S8JFbXqUzOi7IPpCqeJnwnQ0FIm7U/VOzq4WKzRh18=;
        b=yrQTdb+JwzLD5RDkIR9NsA6/lcSmH+vehV+4ZENazlkU6OxY6gIdJd+3e4ktAbX9HL
         6K28vp+PO1Tpr1PJyz7EqgRAmrXrO01vYHXdgcdh1QEJVFqt7W+QlWDfF1WBAj8RS6XS
         plI/UTYWcFJwghsQdG8Lm+DfcvURmWAmyHmK7T/ry8K9BF6Tz0oMPtwCrd3tAda/CLU8
         t25vbrOhkPF+Lir7gLXC8CHLMUDfSQMfHluwwJ1gfu+jpo7Xe6U3sWDvlgpR8qL6gUfQ
         zH1N8V/MGQLMhHtySMWe/HQMPZGD0/978cakEb71zEYikJ1PM6+7DdJ9Oszq6Nuf7+GF
         zYZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492070; x=1799096870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1S8JFbXqUzOi7IPpCqeJnwnQ0FIm7U/VOzq4WKzRh18=;
        b=j70+4kqj/OKYoREWQMyZWGUTaBzrbHnp2ozm4azt2HRqrodwebU0az6BeXU1fenI9C
         ok0rr+DqzvdWsx0Y3KHf5K6m/BG6ja7jfza9PPl5Vqdk/0iXfZ7AIEYH+iQT011k5Czx
         ZL39Bq1SkQb1EFC42UztHUuvwPy63DnaEzOHxSpl2Ilvftj66XkQRfot7lnQGmY4DKwX
         EGwpMKBGs/ZIdZP8d5bfbUJrQi6DT3CdL2PgOInPeQQMjgb2AtYsmAUtvi7FauOnZuoe
         d2a2LD953V09RPNCZqbUuJ1g96LS4Szd98ea/5qWzRLMthB5x01qg3nRRAv7yS1Lh3N3
         E4kw==
X-Gm-Message-State: AB4q+uEPJVRV33FlSsG+SV3pn4sgQ9KAGbJi467/5bSBlmIJ6k6HoNG8
	x3T1dw0pLJ1RLrlucfsprFq5cS+NsXuD7UBCnEf4g7UAuV/7Z0qH7rtF+VQf61Sy
X-Gm-Gg: AZFdTZdmt6l1YpiehDMLo8Gx5BkMRs0H0hlXWjOEDH8nS1sX5eJcwAYH2GWj633RWb4
	ubDXZ2CnepFQ0nZ4ecdSQ0MREfMh+CEqfVvb+XW9cTAYjXLz4NMbU8QxLldHXItAut3bGEz0587
	/Nri3DC1lFMQRS7Awt+m998kLjqMChGL26PgHe4deeNVXpRjUb/vL9BsWHkPAjfdYLCTFy1VTzC
	C9YMsVvkLUX0cjxz2wDI+EdENpr4u/3HA410G9W5h/g9BKD5/F+69Mdk9RhxMHKHdUlOfBuTBOp
	jEH0ewWtaQCQO6z2bzrMkiSxDrB/4KO2YXvQEUXhicf+osC74do1a08XnYxeZ6q2Zjp/ocgLrhO
	aHl4k/B/7sj/agLexVKuQ3Qb15xrwGlaztwDy2duALFv5N/B6tDUpVRcnxmjwgmnGiNyK81VTz2
	8kcif90BXrl+PvnILHbXFBnYtpWFRT6sFKk+2X0drpenxBR/vhKz1Lq0vRjrQxMMNe+sfCZDJWB
	R0Fyw+ZD+/YwIeMpOxFMszPgih/HIYNzxFQWwRlwdqR63sbdsnpzw53x9GlQoprGMKxTo7cIEZq
	GdHlZ5VQGLqOxYQ4N6LHI5owM9tv13YBNOrfeJ3OWEDLEC65K4ydnrBuMOr6Gut3Ueb2QGhjVy+
	qllu9PIhxKGty9umWT+OChkrcqRnXfB+qbydCTwNjkqmxV8GJqHyLPnQq0gtduXiSJ4MobRQGyR
	KkbB1YgmjNmG80WGUXZF0QeVOQlPs2H5lLXvr0nOcyVBFkKbjYBFD1nqyNQKTsftuJQY9fS1pe1
	WIefC0LPEt6Fbynjg==
X-Received: by 2002:a05:620a:6308:10b0:94e:5509:ea05 with SMTP id af79cd13be357-9562d74c00amr2489578185a.83.1798492069548;
        Mon, 28 Dec 2026 13:07:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:49 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 067/423] sestatus: print the value of a field on stdout when it cannot be read
Date: Mon, 28 Dec 2026 16:00:18 -0500
Message-ID: <20261228210648.3758819-67-stephen.smalley.work@gmail.com>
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

Where sestatus cannot get the value of a field, it prints the name of
the field on stdout and what it has in place of the value on stderr.
With stdout in a pipe or a file, a field is left without a value and
without the end of its line, and the name of the next one follows on
the same line:

    $ sestatus -v 2>/dev/null
    ...
    Current context:                Init context:                   system_u:system_r:init_t:s0

"unknown (Permission denied)" and the like were printed with printf()
until commit 1b726093bbfb ("policycoreutils: use stderr for error
messages"), as the value of the field, on its line.

Print these 17 values on stdout again.

Not changed: the two messages of load_checks() for a sestatus.conf
that cannot be opened or has a line that is too long.  They belong to
no field and stay on stderr.

Add a test that builds sestatus.c with stand-ins for what it calls and
lets each call fail in turn.

Reference: ANT-2026-0OIN1I5E
Fixes: 1b726093bbfb ("policycoreutils: use stderr for error messages")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 policycoreutils/.gitignore                    |   1 +
 policycoreutils/Makefile                      |   1 +
 policycoreutils/sestatus/Makefile             |   9 +-
 policycoreutils/sestatus/sestatus.c           |  43 ++-
 .../sestatus/tests/test_sestatus_errors.c     | 247 ++++++++++++++++++
 5 files changed, 277 insertions(+), 24 deletions(-)
 create mode 100644 policycoreutils/sestatus/tests/test_sestatus_errors.c

diff --git a/policycoreutils/.gitignore b/policycoreutils/.gitignore
index 7f15051a1a07..1c11db0af3d5 100644
--- a/policycoreutils/.gitignore
+++ b/policycoreutils/.gitignore
@@ -7,6 +7,7 @@ run_init/run_init
 secon/secon
 semodule/semodule
 sestatus/sestatus
+sestatus/tests/test-sestatus-errors
 setfiles/restorecon
 setfiles/restorecon_xattr
 setfiles/setfiles
diff --git a/policycoreutils/Makefile b/policycoreutils/Makefile
index ab08303bce8c..baec3afccc26 100644
--- a/policycoreutils/Makefile
+++ b/policycoreutils/Makefile
@@ -17,6 +17,7 @@ test:
 	(cd setfiles && $(MAKE) setfiles)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_exclude.sh
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" sh ./tests/test_setfiles_alt_root.sh
+	(cd sestatus && $(MAKE) test)
 	(cd newrole && LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" $(MAKE) test)
 	LD_LIBRARY_PATH="$(TEST_LD_LIBRARY_PATH)" bash ./tests/test_fixfiles_bind_mount_exclude.sh
 	sh ./tests/test_fixfiles_onboot.sh
diff --git a/policycoreutils/sestatus/Makefile b/policycoreutils/sestatus/Makefile
index 54082adc4c24..cd6efc5cff09 100644
--- a/policycoreutils/sestatus/Makefile
+++ b/policycoreutils/sestatus/Makefile
@@ -47,7 +47,14 @@ endif
 	-mkdir -p $(DESTDIR)$(ETCDIR)
 	install -m 644 sestatus.conf $(DESTDIR)$(ETCDIR)
 
+# The test includes sestatus.c and stands in for what it calls.
+tests/test-sestatus-errors: tests/test_sestatus_errors.c sestatus.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $<
+
+test: tests/test-sestatus-errors
+	./tests/test-sestatus-errors
+
 clean:
-	rm -f sestatus *.o
+	rm -f sestatus *.o tests/test-sestatus-errors
 
 relabel:
diff --git a/policycoreutils/sestatus/sestatus.c b/policycoreutils/sestatus/sestatus.c
index 33f914f68c2c..d516fafd77e0 100644
--- a/policycoreutils/sestatus/sestatus.c
+++ b/policycoreutils/sestatus/sestatus.c
@@ -300,7 +300,7 @@ int main(int argc, char **argv)
 		return 0;
 		break;
 	default:
-		fprintf(stderr, "unknown (%s)\n", strerror(errno));
+		printf("unknown (%s)\n", strerror(errno));
 		return 0;
 		break;
 	}
@@ -317,13 +317,13 @@ int main(int argc, char **argv)
 	printf_tab("SELinux root directory:");
 	root_dir = selinux_path();
 	if (root_dir == NULL) {
-		fprintf(stderr, "error (%s)\n", strerror(errno));
+		printf("error (%s)\n", strerror(errno));
 		return -1;
 	}
 	/* The path has a trailing '/' so duplicate to edit */
 	root_path = strdup(root_dir);
 	if (!root_path) {
-		fprintf(stderr, "malloc error (%s)\n", strerror(errno));
+		printf("malloc error (%s)\n", strerror(errno));
 		return -1;
 	}
 	/* actually blank the '/' */
@@ -339,7 +339,7 @@ int main(int argc, char **argv)
 		puts(pol_name);
 		free(pol_path);
 	} else {
-		fprintf(stderr, "error (%s)\n", strerror(errno));
+		printf("error (%s)\n", strerror(errno));
 	}
 
 	printf_tab("Current mode:");
@@ -352,7 +352,7 @@ int main(int argc, char **argv)
 		printf("permissive\n");
 		break;
 	default:
-		fprintf(stderr, "unknown (%s)\n", strerror(errno));
+		printf("unknown (%s)\n", strerror(errno));
 		break;
 	}
 
@@ -370,7 +370,7 @@ int main(int argc, char **argv)
 			break;
 		}
 	} else {
-		fprintf(stderr, "error (%s)\n", strerror(errno));
+		printf("error (%s)\n", strerror(errno));
 	}
 
 	printf_tab("Policy MLS status:");
@@ -383,7 +383,7 @@ int main(int argc, char **argv)
 		printf("enabled\n");
 		break;
 	default:
-		fprintf(stderr, "error (%s)\n", strerror(errno));
+		printf("error (%s)\n", strerror(errno));
 		break;
 	}
 
@@ -397,7 +397,7 @@ int main(int argc, char **argv)
 		printf("denied\n");
 		break;
 	default:
-		fprintf(stderr, "error (%s)\n", strerror(errno));
+		printf("error (%s)\n", strerror(errno));
 		break;
 	}
 
@@ -411,14 +411,14 @@ int main(int argc, char **argv)
 		printf("requested (insecure)\n");
 		break;
 	default:
-		fprintf(stderr, "error (%s)\n", strerror(errno));
+		printf("error (%s)\n", strerror(errno));
 		break;
 	}
 
 	rc = security_policyvers();
 	printf_tab("Max kernel policy version:");
 	if (rc < 0)
-		fprintf(stderr, "unknown (%s)\n", strerror(errno));
+		printf("unknown (%s)\n", strerror(errno));
 	else
 		printf("%d\n", rc);
 
@@ -443,8 +443,7 @@ int main(int argc, char **argv)
 					printf("off");
 					break;
 				default:
-					fprintf(stderr, "unknown (%s)",
-						strerror(errno));
+					printf("unknown (%s)", strerror(errno));
 					break;
 				}
 				c = security_get_boolean_pending(bools[i]);
@@ -457,9 +456,8 @@ int main(int argc, char **argv)
 						printf(" (inactivate pending)");
 						break;
 					default:
-						fprintf(stderr,
-							" (pending error: %s)",
-							strerror(errno));
+						printf(" (pending error: %s)",
+						       strerror(errno));
 						break;
 					}
 				printf("\n");
@@ -483,14 +481,14 @@ int main(int argc, char **argv)
 		printf("%s\n", context);
 		freecon(context);
 	} else
-		fprintf(stderr, "unknown (%s)\n", strerror(errno));
+		printf("unknown (%s)\n", strerror(errno));
 
 	printf_tab("Init context:");
 	if (getpidcon(1, &context) >= 0) {
 		printf("%s\n", context);
 		freecon(context);
 	} else
-		fprintf(stderr, "unknown (%s)\n", strerror(errno));
+		printf("unknown (%s)\n", strerror(errno));
 
 	for (i = 0; i < npc; i++) {
 		rc = pidof(pc[i]);
@@ -513,7 +511,7 @@ int main(int argc, char **argv)
 		printf("%s\n", context);
 		freecon(context);
 	} else {
-		fprintf(stderr, "unknown (%s)\n", strerror(errno));
+		printf("unknown (%s)\n", strerror(errno));
 	}
 
 	for (i = 0; i < nfc; i++) {
@@ -522,9 +520,8 @@ int main(int argc, char **argv)
 
 			/* check if this is a symlink */
 			if (lstat(fc[i], &m)) {
-				fprintf(stderr,
-					"%s (could not check link status (%s)!)\n",
-					context, strerror(errno));
+				printf("%s (could not check link status (%s)!)\n",
+				       context, strerror(errno));
 				freecon(context);
 				free(fc[i]);
 				continue;
@@ -538,8 +535,8 @@ int main(int argc, char **argv)
 					printf("%s\n", context);
 					freecon(context);
 				} else {
-					fprintf(stderr, "unknown (%s)\n",
-						strerror(errno));
+					printf("unknown (%s)\n",
+					       strerror(errno));
 				}
 			} else {
 				printf("%s\n", context);
diff --git a/policycoreutils/sestatus/tests/test_sestatus_errors.c b/policycoreutils/sestatus/tests/test_sestatus_errors.c
new file mode 100644
index 000000000000..56fcb9924cf8
--- /dev/null
+++ b/policycoreutils/sestatus/tests/test_sestatus_errors.c
@@ -0,0 +1,247 @@
+/*
+ * Build sestatus on top of stub libselinux calls and run "sestatus -vb" once
+ * per call that can fail. Every failure has to show up on stdout as the value
+ * of the field it belongs to, on that field's own line.
+ */
+#ifndef _GNU_SOURCE
+#define _GNU_SOURCE
+#endif
+#undef NDEBUG
+#include <assert.h>
+#include <errno.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <sys/wait.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+
+#define LINK "/test/link"
+#define LINK_CON "system_u:object_r:link_t:s0"
+#define ROOT_DIR "/test/selinux/"
+#define POLICY_ROOT ROOT_DIR "policy"
+#define ERR "Permission denied"
+#define UNKNOWN "unknown (" ERR ")"
+#define ERROR "error (" ERR ")"
+
+static const char *fault;
+
+static int fails(const char *name)
+{
+	if (strcmp(name, fault))
+		return 0;
+	errno = EACCES;
+	return 1;
+}
+
+static int get_context(const char *name, const char *value, char **con)
+{
+	if (fails(name))
+		return -1;
+	*con = strdup(value);
+	assert(*con);
+	return 0;
+}
+
+static FILE *test_fopen(void)
+{
+	static char conf[] = "[files]\n" LINK "\n";
+
+	return fmemopen(conf, strlen(conf), "r");
+}
+
+static int test_lstat(struct stat *st)
+{
+	if (fails("lstat"))
+		return -1;
+	st->st_mode = S_IFLNK;
+	return 0;
+}
+
+static char *test_strdup(const char *str)
+{
+	return fails(str) ? NULL : strdup(str);
+}
+
+int sestatus_main(int argc, char **argv);
+
+#undef VENDORDIR
+#undef strdup
+#define fopen(path, mode) test_fopen()
+#define lstat(path, st) test_lstat(st)
+#define strdup test_strdup
+#define main sestatus_main
+#include "../sestatus.c"
+#undef main
+#undef strdup
+
+static char mnt[] = "/test/selinuxfs";
+char *selinux_mnt = mnt;
+
+int is_selinux_enabled(void)
+{
+	return fails("is_selinux_enabled") ? -1 : 1;
+}
+
+int is_selinux_mls_enabled(void)
+{
+	return fails("is_selinux_mls_enabled") ? -1 : 1;
+}
+
+int security_getenforce(void)
+{
+	return fails("security_getenforce") ? -1 : 0;
+}
+
+int security_deny_unknown(void)
+{
+	return fails("security_deny_unknown") ? -1 : 0;
+}
+
+int security_get_checkreqprot(void)
+{
+	return fails("security_get_checkreqprot") ? -1 : 0;
+}
+
+int security_policyvers(void)
+{
+	return fails("security_policyvers") ? -1 : 33;
+}
+
+const char *selinux_path(void)
+{
+	return fails("selinux_path") ? NULL : ROOT_DIR;
+}
+
+const char *selinux_policy_root(void)
+{
+	return POLICY_ROOT;
+}
+
+int selinux_getenforcemode(int *enforce)
+{
+	if (fails("selinux_getenforcemode"))
+		return -1;
+	*enforce = 1;
+	return 0;
+}
+
+int security_get_boolean_names(char ***names, int *len)
+{
+	*names = malloc(sizeof(**names));
+	assert(*names);
+	**names = strdup("test_bool");
+	assert(**names);
+	*len = 1;
+	return 0;
+}
+
+int security_get_boolean_active(const char *name)
+{
+	(void)name;
+	return fails("active") ? -1 : 1;
+}
+
+int security_get_boolean_pending(const char *name)
+{
+	(void)name;
+	return fails("pending") ? -1 : 1;
+}
+
+int getcon(char **con)
+{
+	return get_context("getcon", "user_u:user_r:user_t:s0", con);
+}
+
+int getpidcon(pid_t pid, char **con)
+{
+	(void)pid;
+	return get_context("getpidcon", "system_u:system_r:init_t:s0", con);
+}
+
+int lgetfilecon(const char *path, char **con)
+{
+	if (path && !strcmp(path, LINK))
+		return get_context("link", LINK_CON, con);
+	return get_context("terminal", "user_u:object_r:tty_t:s0", con);
+}
+
+int getfilecon(const char *path, char **con)
+{
+	(void)path;
+	return get_context("getfilecon", "system_u:object_r:file_t:s0", con);
+}
+
+void freecon(char *con)
+{
+	free(con);
+}
+
+static const struct {
+	const char *fault, *label, *value;
+} cases[] = {
+	{ "none", "Current mode:", "permissive" },
+	{ "is_selinux_enabled", "SELinux status:", UNKNOWN },
+	{ "selinux_path", "SELinux root directory:", ERROR },
+	{ ROOT_DIR, "SELinux root directory:", "malloc " ERROR },
+	{ POLICY_ROOT, "Loaded policy name:", ERROR },
+	{ "security_getenforce", "Current mode:", UNKNOWN },
+	{ "selinux_getenforcemode", "Mode from config file:", ERROR },
+	{ "is_selinux_mls_enabled", "Policy MLS status:", ERROR },
+	{ "security_deny_unknown", "Policy deny_unknown status:", ERROR },
+	{ "security_get_checkreqprot", "Memory protection checking:", ERROR },
+	{ "security_policyvers", "Max kernel policy version:", UNKNOWN },
+	{ "active", "test_bool", UNKNOWN " (activate pending)" },
+	{ "pending", "test_bool", "on (pending error: " ERR ")" },
+	{ "getcon", "Current context:", UNKNOWN },
+	{ "getpidcon", "Init context:", UNKNOWN },
+	{ "terminal", "Controlling terminal:", UNKNOWN },
+	{ "lstat", LINK, LINK_CON " (could not check link status (" ERR ")!)" },
+	{ "getfilecon", LINK, LINK_CON " -> " UNKNOWN },
+};
+
+int main(void)
+{
+	char name[] = "sestatus", opts[] = "-vb";
+	char *argv[] = { name, opts, NULL };
+	char output[4096], expected[256];
+	unsigned int i, failed = 0;
+	size_t len;
+	int status;
+	FILE *out;
+	pid_t pid;
+
+	for (i = 0; i < sizeof(cases) / sizeof(cases[0]); i++) {
+		out = tmpfile();
+		assert(out);
+
+		fflush(stdout);
+		pid = fork();
+		assert(pid >= 0);
+		if (pid == 0) {
+			fault = cases[i].fault;
+			assert(dup2(fileno(out), STDOUT_FILENO) >= 0);
+			exit(sestatus_main(2, argv));
+		}
+		assert(waitpid(pid, &status, 0) == pid && WIFEXITED(status));
+
+		/* start with a newline so that the first label is found too */
+		output[0] = '\n';
+		rewind(out);
+		len = fread(output + 1, 1, sizeof(output) - 2, out);
+		output[len + 1] = '\0';
+		fclose(out);
+
+		snprintf(expected, sizeof(expected), "\n%-*s%s\n", (int)COL,
+			 cases[i].label, cases[i].value);
+		if (!strstr(output, expected)) {
+			printf("FAIL %s: expected%sin%s\n", cases[i].fault,
+			       expected, output);
+			failed++;
+		}
+	}
+
+	printf("sestatus-errors: %u of %u cases failed\n", failed, i);
+	return failed ? EXIT_FAILURE : EXIT_SUCCESS;
+}
-- 
2.56.1

