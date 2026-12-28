Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492065;
	b=cBYj37zXDXOz6MSl32dP87ZSAai/degZS9gWWKZsX6Ck6/8eO5pfJLTcfj6oeyZWM7UL
	 HiFkYNY0NZRvsfk3p0s0P8YLJ8VGM+cSyA9H+kdkgcAF3JT3hVPmVNbkKFqLqxozRjoly
	 G7JKowoA0IGluciAM1RCWk9Z52XqOG9aPzrEP4bx2nITM1OEjT0j8HQ4PlwHECHduAxHT
	 M/uYatrotfqKoMvGzwaa78OcKH1ATCygDaQFwCWDPlnzvcUXOfP+vyitSQgE2WsRMx3Fp
	 JGtjyzpjUPukZjSq/On/L4H24HT+gADCFyOIdcYM4fv/Y6sZJqsWqR26ACa2nOKQEkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=FLioUGdkLGPuS3T2f5/djqCLtgI4eP4vAAbQNJYUUQI=;
	b=PYqDx6J7Lty1GEn+TtDUqhyCxMPOve+YMmE238Wp7kWuU/Gw1Hv4NxDsuDvV9LRYytiI
	 ubiCoIGa1+d3Veq3WcUh1pdh5CFIETgrbsNitmd5n1MCk1dIJ6M8iyliE3SJIqEVHprkD
	 o0Y2GUpSDUYMv/J2OMh8Q/Rv5n8u8bdZHvfCyaUwuwjWYtD/37Fw96ag3iOF6NpfOkkyu
	 QXvDQ7D8b/imgoH8YuDDX3avperdCp/6//l2ZRZ0DWh6oZQa5oym1cC3Lw2EIjJBzIiAn
	 JzhyUhG3BHdmczSMj03jjrZGOcMxsTwnZ3y4IWLTeDgqMT/9rGNBFFNYj6KAALvty+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqFeTvHV;
	arc=none smtp.remote-ip=209.85.222.174
Received: from mail-qk1-f174.google.com (mail-qk1-f174.google.com [209.85.222.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38AE4606A697
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38AE4606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zqFeTvHV
Received: by mail-qk1-f174.google.com with SMTP id af79cd13be357-9528b562a48so671744285a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492064; x=1799096864; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FLioUGdkLGPuS3T2f5/djqCLtgI4eP4vAAbQNJYUUQI=;
        b=zqFeTvHVE7ha3vZHskoOB/sH0k09LuRFRBZagV9L+R0aUWJJl30ml4BJhggk73ugXg
         foS1q5B2ZoziG2lZSjQm7Ak0tZxewIANZx47Jy3JfRqEqOkUEKTMWBzx0yHFPR3bV31T
         CUVp0S6sKWQitRyTPlN5UBJoFG8jn1X7dF7awQCeXaf7eycL7NY97Wm/RpgQsR0YjcNa
         IUAbIe0hcWmtXsqbVpNWNZXAsT7ULnh2r1d4TXSf1IKPmRP2DKlec1/IOA+1jBoOGlFC
         LW10hd7SHnMxpY9z9rP+PxoOf17PH6aOvo/FEsAVfuriERIAAWqRIIYlP4ISclvnpslk
         fWHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492064; x=1799096864;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FLioUGdkLGPuS3T2f5/djqCLtgI4eP4vAAbQNJYUUQI=;
        b=NUdlM3vlhpefwAjTfQN2WcXT9fFtKy5RxHriAn2O8PlS2w9718S8Wc/xBD/+ufLAPT
         Pv60qI+3HOQDj3GaHaBdo3yhmcpYLv+xBlQSt++1/MBZeKAIjsyBVJJtAPoZc5TYU80l
         ohBprURPmCPXD/UO/ruqb6b7IQ9YShH6UZ9lWceNFSjM5/hbHl1p1gVN3HasVbdDiz6C
         FuxJxoNHLFXy7r0tmhdp94U2WImLxIQX0QAfzNfSoc6joOQzceegKsdmR2b8S/qpoBjw
         508Mm4/9tlUaO5h+l3lq3+nf8xCxwO5InYz++s0pJNSAqkkSShjx2PxkU4yAXKc/grV6
         wA4g==
X-Gm-Message-State: AB4q+uGMWSvw2rgaZ5kMufvC2jzbxrWZ9poF9J4ikl89YQ07Zvr7+zh4
	XzRUsumKAAShAe625ERzAIyQ8xvwY7i3FbApSKiiS2hfKnE01PdeQ83VzLeNFNN1
X-Gm-Gg: AZFdTZcZ/VNkt3CwXUAQ+AMuwf/1NwIk233r+ILzrXIFaRbQdKDBXLgMObc4bIl643l
	ZVzoo6k/PQM8LLAeg2NPtQDKe503N8H/sY1YrNcDQuQPRCyq0HXYgQY4nL+qb0PJI9mmd9s4pZt
	sgPpXZFkzTpGZ9j7L8ykmA22bKAK9NXx5G6n3gOjsE4u/wlnuRLbljP5eIiqP8yOFlooKD4oUY1
	XI1oLhLSsvj320UwRw40AK1gzNl23tDv+PmNe2J+FL+mPy7r6kWfSVCDHDCBgW7NgmSTsz+HRgA
	2K6e8kwpsIRrFQszygpEGVU6rokpBSL7qcyitOtH1SGgQXQlhm9DgpxKoOt+MEcs+GoxBNy8C7Q
	Zpj+88myrd2+9HG0L4z+IgMKooJdV/ZmVwkZW3pBEnir+qwjl3+r1C4jEjCi6gOv98PpJm15+ZQ
	Y5hap0Ovz57vzW33dCs+4us3J2kXr7p3QNobntf8U2q179z97KxisnGb6Cxjebxi9+ZIIkiQpk6
	qRg21gpWkRKARxGcln3Tt8T/YHi3MnJQweRKLz5nK9OuQmy5NERcA5gnIXcmOXAeWWSrXlkDuLz
	D0DS8IYBiL0I0gsRq9J9/vG09U9jGCXxMhbgrQ1TSIJfsEGo19doGgXnExq20m5ALJXrW9bVkg2
	zPvoaCgDtuoGaqwGtWFrnK6uOJy+ygpBMDBO3VIQWaYN3Qu5SPOAHgxIzNMoaS9AeLjaXlQwC1Y
	/7foFuNn2VI4N0SeJl4Dr6TOAzTYqaixHRXmfJ73+F4QOJ62C90yxyS3waIqvoGQ1pMvW0
X-Received: by 2002:a05:620a:72d1:10b0:95c:5f1f:88b6 with SMTP id af79cd13be357-95c5f1f89bamr1422626385a.79.1798492064230;
        Mon, 28 Dec 2026 13:07:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 058/423] mcstrans: start when an Include matches no file
Date: Mon, 28 Dec 2026 16:00:09 -0500
Message-ID: <20261228210648.3758819-58-stephen.smalley.work@gmail.com>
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

mcstransd does not start when an Include line of setrans.conf matches
nothing, as

    Include=/etc/selinux/mls/setrans.d/*.conf

does while the directory is empty or missing.  It logs "setrans.conf
file read failed" and exits with status 1, and every context is shown
untranslated.  A running daemon that reloads such a configuration on
SIGHUP stops in the same way.

Before commit 0ce3bde09f43 ("mcstrans: fix glob() error checking") the
return value of glob() was compared with a value it never has, and such
a line included nothing.  Since then GLOB_NOMATCH counts as an error,
and so does a directory that does not exist, for which glob() with
GLOB_ERR returns GLOB_ABORTED.

Log a pattern without a match as a warning and go on.  An error
function in place of GLOB_ERR lets a missing directory be one more
pattern without a match; any other directory that cannot be read
fails the load as before.

Reference: ANT-2026-B9F4SOVB
Fixes: 0ce3bde09f43 ("mcstrans: fix glob() error checking")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/src/mcstrans.c       | 13 ++++-
 mcstrans/tests/.gitignore     |  1 +
 mcstrans/tests/Makefile       | 15 +++++-
 mcstrans/tests/test_include.c | 92 +++++++++++++++++++++++++++++++++++
 4 files changed, 118 insertions(+), 3 deletions(-)
 create mode 100644 mcstrans/tests/test_include.c

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 7bce039598a1..4f2c933b8c4f 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -759,6 +759,13 @@ static int lineno = 0;
 
 static int read_translations(const char *filename);
 
+/* glob() error hook: a directory that does not exist just has no matches. */
+static int include_glob_error(const char *path __attribute__((unused)),
+			      int error)
+{
+	return error != ENOENT;
+}
+
 /* Process line from translation file.
    Remove white space and set raw do data before the "=" and tok to data after it
    Modifies the data pointed to by the buffer parameter
@@ -844,8 +851,12 @@ static int process_trans(char *buffer)
 	if (!strcmp(raw, "Include")) {
 		unsigned int n;
 		glob_t g;
+		int rc;
 		g.gl_offs = 0;
-		if (glob(tok, GLOB_ERR, NULL, &g) != 0) {
+		rc = glob(tok, 0, include_glob_error, &g);
+		if (rc == GLOB_NOMATCH) {
+			syslog(LOG_WARNING, "Include %s matches no file", tok);
+		} else if (rc != 0) {
 			globfree(&g);
 			return -1;
 		}
diff --git a/mcstrans/tests/.gitignore b/mcstrans/tests/.gitignore
index 378172d6752b..51fefda6fa2f 100644
--- a/mcstrans/tests/.gitignore
+++ b/mcstrans/tests/.gitignore
@@ -1,2 +1,3 @@
 /test-color-range-error
+/test-include
 /test-read-back
diff --git a/mcstrans/tests/Makefile b/mcstrans/tests/Makefile
index fe7f2c1297b2..93693cc5e113 100644
--- a/mcstrans/tests/Makefile
+++ b/mcstrans/tests/Makefile
@@ -5,16 +5,27 @@ override LDFLAGS += -L../../libselinux/src
 COMMA := ,
 COLOR_WRAPS = getcon selinux_colors_path selinux_policy_open string_to_security_class string_to_av_perm security_compute_av_raw
 
+# If no specific libsepol.a is specified, fall back on LDFLAGS search path
+# Otherwise, as $(LIBSEPOLA) already appears in the dependencies, there
+# is no need to define a value for LDLIBS_LIBSEPOLA
+ifeq ($(LIBSEPOLA),)
+        LDLIBS_LIBSEPOLA := -l:libsepol.a
+endif
+
 .PHONY: test clean
-test: test-color-range-error test-read-back
+test: test-color-range-error test-include test-read-back
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-color-range-error
+	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-include
 	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-read-back
 
 test-color-range-error: test_color_range_error.c ../src/mcscolor.c
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(COLOR_WRAPS)) -lselinux
 
+test-include: test_include.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
+
 test-read-back: test_read_back.c ../src/mcstrans.c ../src/mls_level.c $(LIBSEPOLA)
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(PCRE_CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=is_selinux_mls_enabled -lselinux $(PCRE_LDLIBS) $(LDLIBS_LIBSEPOLA)
 
 clean:
-	rm -f test-color-range-error test-read-back
+	rm -f test-color-range-error test-include test-read-back
diff --git a/mcstrans/tests/test_include.c b/mcstrans/tests/test_include.c
new file mode 100644
index 000000000000..1ec8510e4277
--- /dev/null
+++ b/mcstrans/tests/test_include.c
@@ -0,0 +1,92 @@
+#include <assert.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <sys/stat.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+
+#include "mcstrans.h"
+
+int __wrap_is_selinux_mls_enabled(void);
+
+static char root[] = "/tmp/mcstrans-include-XXXXXX";
+static unsigned int cases;
+
+int __wrap_is_selinux_mls_enabled(void)
+{
+	return 1;
+}
+
+static void put_file(const char *path, const char *text)
+{
+	FILE *fp = fopen(path, "w");
+
+	assert(fp);
+	assert(fputs(text, fp) >= 0);
+	assert(fclose(fp) == 0);
+}
+
+static void check_trans(const char *raw, const char *expected)
+{
+	char *trans;
+
+	assert(trans_context(raw, &trans) == 0);
+	assert(!strcmp(trans, expected));
+	freecon(trans);
+}
+
+/* s1: expected translation of u:r:t:s1, or NULL if the load has to fail. */
+static void run_case(const char *include, const char *s1)
+{
+	char *conf;
+
+	assert(asprintf(&conf, "s0=Low\nInclude=%s/%s\ns15=High\n", root,
+			include) > 0);
+	put_file("setrans.conf", conf);
+	free(conf);
+
+	if (s1) {
+		assert(init_translations() == 0);
+		check_trans("u:r:t:s0", "u:r:t:Low");
+		check_trans("u:r:t:s1", s1);
+		check_trans("u:r:t:s15", "u:r:t:High");
+	} else {
+		assert(init_translations() < 0);
+	}
+	finish_context_translations();
+	cases++;
+}
+
+int main(void)
+{
+	assert(mkdtemp(root));
+	assert(chdir(root) == 0);
+	assert(selinux_set_policy_root(root) == 0);
+	assert(mkdir("setrans.d", 0700) == 0);
+
+	/* A file that is found gets read; a bad line in it fails the load. */
+	put_file("setrans.d/a.conf", "s1=Included\n");
+	run_case("setrans.d/*.conf", "u:r:t:Included");
+	run_case("setrans.d/a.conf", "u:r:t:Included");
+	put_file("setrans.d/a.conf", "invalid\n");
+	run_case("setrans.d/*.conf", NULL);
+
+	/* No file found: the directory is empty, then it does not exist. */
+	assert(unlink("setrans.d/a.conf") == 0);
+	run_case("setrans.d/*.conf", "u:r:t:s1");
+	run_case("setrans.d/a.conf", "u:r:t:s1");
+	assert(rmdir("setrans.d") == 0);
+	run_case("setrans.d/*.conf", "u:r:t:s1");
+	run_case("setrans.d/a.conf", "u:r:t:s1");
+
+	/* A pattern's directory that cannot be opened (ELOOP) is an error. */
+	assert(symlink("setrans.d", "setrans.d") == 0);
+	run_case("setrans.d/*.conf", NULL);
+
+	assert(unlink("setrans.d") == 0);
+	assert(unlink("setrans.conf") == 0);
+	assert(rmdir(root) == 0);
+	printf("PASS %u include cases\n", cases);
+	return 0;
+}
-- 
2.56.1

