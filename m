Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437738;
	b=c90g9JA7pj3Guf4qGElVMWgyZYVT4GxX9UbBKDQr+clgw/sMF4RauwV7hCNU9grB9O5q
	 p91omcr+020YwtNRStn77Ye19JNUirJSiYlkcIoXbxVnUcpKkPJ0oPqkjegMkt1TTzVcu
	 /qZ69NxpEo3O6ZNE+C2FjaxwCxhPt2Y2a4dBwx57CenqvtlQ0LmXkrhD28cmIavd5j8nu
	 vnscuQHo1yxi7xSZH1QCA37Ugz2xpZxqwLesoVGw+rGYYVpZw774O3YpXl78QSn0/CGtM
	 rdCLONiAeNrwNmTu3fBnebfEfblD3OPH5bqhPieMgslVgczmjTUsVM7Pp2s30lAiNmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zmtNVqGOsJSK9hvIUDfpy3A3RJ3Qp4YsdKJ8Rws1Wp4=;
	b=qLAx4B9z4qLoPPRfhQ7PKvQWQzhJksyncXEHuBCVo/Nu8OblJhYchErbUoVwgloW+3us
	 GA8MSpfck08XE/2AnfVf67hl/PsCtP9rW88mvazicwVKpHKqtCNNYk5WEpudBipT9AwQr
	 mSBh0SQE6ukGGDqLMjtTs/MpzNx726mLoH9GFw8xa+DuLiNZMxPmsgYvos9sVPkZ2VoqQ
	 dIA4UvwXDz6QH8bLYldvwL2AMq91/5T4mq1pQQ2kEwlyfF6efLNPw/M/WmpbQnhKJP1Uz
	 ik4Btui2YCbNBOexoZPTAiiwQpVZp8/CA45ttnztR/gURYnd4fkTky7xCvBCsKDNomg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZEPjRna;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28529606A32C
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28529606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RZEPjRna
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-55e6cf94434so19779331cf.3
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437737; x=1798042537; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zmtNVqGOsJSK9hvIUDfpy3A3RJ3Qp4YsdKJ8Rws1Wp4=;
        b=RZEPjRnarFDB3OQ/7i3hLbgPv8uV+tEa+PyaMUPW3upI8ytlEcL7E2v+KXq8/oV+lx
         VDqBz30RwEpoDwDNFQzzzSshkCVARHbyAyDqG26JvKwb2OLZ90sL33xYtfTGOtv6tXGZ
         qW2JUV0FVeLjGJmvQz4BmpOfCXZfPdrbHFP/ZoYd4YKZLuGucsyXleqb48oyaGOmRni6
         F85OoD2vjNAC5O/V277PAFIzcnVOXFE2pL+v0ofNTtILyVDj8pMOhISI7/zzqWb4A/DO
         qBoxm9yyBOWcFaIuwsUdOCSLKd+HpnuUSwHyJgcQfyedGb6flvNaMOFmxJM6niyg7F+V
         et0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437737; x=1798042537;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=zmtNVqGOsJSK9hvIUDfpy3A3RJ3Qp4YsdKJ8Rws1Wp4=;
        b=xu9l7jLqOLwRGhvYZINzToEahqPXdTsDVh/ekP4r2e0zI/wBf+dFldUfEBNFt6Nsha
         cRmGYex3mhfKHxG/bungyHXtWeismTsEmGsnteWkH+UGLyS79gWpBj4HMDa1HZd9dU63
         ZAzLa/kiwYxb/fgwB3RAAukHZRNh+0/MOkq3MpQ0/22V39VbSH2Z2fC9VXYhGRc3P2dD
         z7XopQ1wR8sEnX1FesU6B3MI3Cn2tj05zcpjRTUgTgm0IDGvg/VIIGI/xDeIqbay4L+V
         rY5IcyU6/vZmHFXzrAQRIxB63qtF77D1SAIgOvLAOCJKONd0bGLI8JqKtsPDS+9pjzn3
         Mu8g==
X-Gm-Message-State: AB4q+uGRJ1Q/vH0FBRkAnQQPjl8PUn/t60mplfJStmyllMk2WN93dOI8
	fOoISNJCZh8cHgCLPdV9Sxvo+MCIvWB48/oVcu8Aqt2VOOSscRrFmUdG+Hgp33kc
X-Gm-Gg: AZFdTZdgsCzGN9LtjX3tSLB70XoYAb4M3MtLR+++THGE/oAASLyjnxrwT8X0b+kjgTg
	42OLAi2M4Tt39Darwij2ICKkCsagYifydj5QifEHmZprCwRhvwXOiBaU6DxPxaWIMi7hLi4mbr7
	dJpglCF1bpfMu42dyfVMjX3f/6bKyB7Gpj8zOY1ndw4JkSbSikM5s15fwyQE9zSyrGkN+pmqtbI
	nm2cJhyNnCpgOiu9vewigDVL7Tvslq7xiN4RxSvTjmDSmGpTLrGyO/AjJCs9symDOjPUth7vnym
	ON4mwMckprp3E31sVxM3gD0cvDp62mNxepCA2blWwjqW0J2KcRlDACfHKb+qFVGSEqfSEIzNAaa
	dTUYXgc7rejR9ngDwkcUrweGPheOvvoCZMAcdIcybUtnJCuZT5CVaTGT+4XkxxqyZxwnyQkaTl8
	TFzMJ1w4mVYJBwdbWYJM+fwmNr3VYCg8qals9L6J1g8CYwCupGXeQJlWQkhpnT4bS5ml+AjhVmQ
	7spaPHQcKIHvCBoZGEQipYVqbbc4nTmROOdbRgrmI6lw1o2lcdJUMo+AS1gmLu314Vjm/hA2bt5
	5LZnLg+qeQBYyeD+d1RJ6Mjx3A8toXixmxbzfVrudXIU3NUHddRDryLSfHbK8t/CqO0gesN/APd
	PBF4IBWLLOBrsykeeJLsByEJwDuo7xNrcaT/rqQxSihwdaxpXz1+vddkXp5zgw65GbZSK/cMVMi
	WrU6Jhnu/joxUuiFe76Q9mtuquirDMC07CP0xSQFfOJKFB0an6y9ucZZV2hqwjO5ojGr2W
X-Received: by 2002:a05:622a:e9ce:20b0:560:2009:6b1d with SMTP id d75a77b69052e-5603ffb4bd4mr31880541cf.62.1797437737052;
        Wed, 16 Dec 2026 08:15:37 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 15/34] mcstrans: fail color lookups when a range rule cannot be evaluated
Date: Wed, 16 Dec 2026 11:14:50 -0500
Message-ID: <20261216161510.920406-15-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
References: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

check_dominance() returns 0 when the range of a secolor.conf rule
dominates the range of the label, 1 when it does not, and -1 when the
question could not be answered. find_color() only tests for 0, so a
rule whose check failed is skipped like one that does not match, and
raw_color() returns the color of a later range rule, or no range color
at all, as a success.

A valid label is enough to get there. security_compute_av_raw() formats
two contexts, one with the rule's range and one with the label's range,
into one page and fails with EOVERFLOW when they do not fit, and range
patterns may be 4095 bytes long since commit f25462b31a5d
("mcstrans: increase context length limit in secolor.conf"). With

    range s5-s5:c0,c2,[...],c1022 = white red
    range s5-s5:c0.c1023 = white blue

a label with a few hundred of the first rule's categories is shown in
red, and one with some more of them in blue, because the query for the
first rule no longer fits. A user who may put such a label on a file or
process of their own can thus shed the color configured for it.

Make find_color() report a rule that could not be evaluated and make
raw_color() fail the request, so that the client gets an error instead
of a color that the configuration does not give to the label. EINVAL
is still taken as "does not dominate": that is the answer for a range
that is not valid in the loaded policy, and rules with such ranges have
always been skipped. Any other failure of the query now fails the
color request, where it used to drop the range color only.

Add a regression test that builds mcscolor.c with a stand-in for the
access query, and run it from "make test". It fails without this fix.

Fixes: f25462b31a5d ("mcstrans: increase context length limit in secolor.conf")
Reference: ANT-2026-4DYLK3GM
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 mcstrans/Makefile                       |   2 +
 mcstrans/src/mcscolor.c                 |  46 ++++--
 mcstrans/tests/.gitignore               |   1 +
 mcstrans/tests/Makefile                 |  16 ++
 mcstrans/tests/test_color_range_error.c | 198 ++++++++++++++++++++++++
 5 files changed, 252 insertions(+), 11 deletions(-)
 create mode 100644 mcstrans/tests/.gitignore
 create mode 100644 mcstrans/tests/Makefile
 create mode 100644 mcstrans/tests/test_color_range_error.c

diff --git a/mcstrans/Makefile b/mcstrans/Makefile
index b20279ab984a..d0dc9426310d 100644
--- a/mcstrans/Makefile
+++ b/mcstrans/Makefile
@@ -18,7 +18,9 @@ clean:
 	$(MAKE) -C src clean
 	$(MAKE) -C utils clean
 	$(MAKE) -C man clean
+	$(MAKE) -C tests clean
 
 relabel:
 
 test:
+	$(MAKE) -C tests test
diff --git a/mcstrans/src/mcscolor.c b/mcstrans/src/mcscolor.c
index 0b2dfef1cda8..00fcafe22c25 100644
--- a/mcstrans/src/mcscolor.c
+++ b/mcstrans/src/mcscolor.c
@@ -6,6 +6,7 @@
 #include <stdio.h>
 #include <stdio_ext.h>
 #include <ctype.h>
+#include <errno.h>
 #include <alloca.h>
 #include <fnmatch.h>
 #include <syslog.h>
@@ -78,6 +79,10 @@ void finish_context_colors(void)
 	my_context = NULL;
 }
 
+/*
+ * Returns 0 if the range of pattern dominates the range of raw, 1 if it
+ * does not, and -1 if that could not be determined.
+ */
 static int check_dominance(const char *pattern, const char *raw)
 {
 	char *ctx;
@@ -119,8 +124,12 @@ static int check_dominance(const char *pattern, const char *raw)
 
 	rc = security_compute_av_raw(ctx, raw, context_class,
 				     context_contains_perm, &avd);
-	if (rc)
+	if (rc) {
+		/* A range that is not valid in the policy matches nothing. */
+		if (errno == EINVAL)
+			rc = 1;
 		goto out;
+	}
 
 	rc = (context_contains_perm & avd.allowed) != context_contains_perm;
 out:
@@ -130,31 +139,43 @@ out:
 	return rc;
 }
 
-static const secolor_t *find_color(int idx, const char *component,
-				   const char *raw)
+/*
+ * Sets *color to the first matching entry, or to NULL if there is none.
+ * Returns -1 if a range entry could not be evaluated: skipping it would
+ * hand out the color of a later entry that was not meant for this range.
+ */
+static int find_color(int idx, const char *component, const char *raw,
+		      const secolor_t **color)
 {
 	setab_t *ptr = clist[idx];
+	int rc;
+
+	*color = NULL;
 
 	if (idx == COLOR_RANGE) {
 		if (!raw) {
-			return NULL;
+			return 0;
 		}
 	} else if (!component) {
-		return NULL;
+		return 0;
 	}
 
 	while (ptr) {
 		if (idx == COLOR_RANGE) {
-			if (check_dominance(ptr->pattern, raw) == 0)
-				return &ptr->color;
+			rc = check_dominance(ptr->pattern, raw);
+			if (rc < 0)
+				return -1;
 		} else {
-			if (fnmatch(ptr->pattern, component, 0) == 0)
-				return &ptr->color;
+			rc = fnmatch(ptr->pattern, component, 0);
+		}
+		if (rc == 0) {
+			*color = &ptr->color;
+			return 0;
 		}
 		ptr = ptr->next;
 	}
 
-	return NULL;
+	return 0;
 }
 
 static int add_secolor(int idx, char *pattern, uint32_t fg, uint32_t bg)
@@ -333,7 +354,10 @@ int raw_color(const char *raw, char **color_str)
 
 	/* find colors for which we have a match */
 	for (i = 0; i < N_COLOR; i++) {
-		items[i] = find_color(i, components[i], raw);
+		if (find_color(i, components[i], raw, &items[i]) < 0) {
+			free(result);
+			goto out;
+		}
 		if (items[i])
 			mask |= (1 << i);
 	}
diff --git a/mcstrans/tests/.gitignore b/mcstrans/tests/.gitignore
new file mode 100644
index 000000000000..be64e4a972ff
--- /dev/null
+++ b/mcstrans/tests/.gitignore
@@ -0,0 +1 @@
+/test-color-range-error
diff --git a/mcstrans/tests/Makefile b/mcstrans/tests/Makefile
new file mode 100644
index 000000000000..31310ef64c6f
--- /dev/null
+++ b/mcstrans/tests/Makefile
@@ -0,0 +1,16 @@
+CFLAGS ?= -Wall -W -Wundef -Wmissing-noreturn -Wmissing-format-attribute
+override CFLAGS += -I../src -I../../libselinux/include
+override LDFLAGS += -L../../libselinux/src
+
+COMMA := ,
+COLOR_WRAPS = getcon selinux_colors_path selinux_policy_open string_to_security_class string_to_av_perm security_compute_av_raw
+
+.PHONY: test clean
+test: test-color-range-error
+	LD_LIBRARY_PATH="$(CURDIR)/../../libselinux/src$${LD_LIBRARY_PATH:+:$$LD_LIBRARY_PATH}" ./test-color-range-error
+
+test-color-range-error: test_color_range_error.c ../src/mcscolor.c
+	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE $(LDFLAGS) -o $@ $^ $(addprefix -Wl$(COMMA)--wrap=,$(COLOR_WRAPS)) -lselinux
+
+clean:
+	rm -f test-color-range-error
diff --git a/mcstrans/tests/test_color_range_error.c b/mcstrans/tests/test_color_range_error.c
new file mode 100644
index 000000000000..9362e46f6264
--- /dev/null
+++ b/mcstrans/tests/test_color_range_error.c
@@ -0,0 +1,198 @@
+#include <assert.h>
+#include <errno.h>
+#include <fcntl.h>
+#include <stdio.h>
+#include <stdlib.h>
+#include <string.h>
+#include <unistd.h>
+#include <selinux/selinux.h>
+
+#include "mcscolor.h"
+
+#define DAEMON_PREFIX "system_u:system_r:setrans_t:"
+#define CONTEXT_CLASS 1
+#define CONTAINS_PERM 1
+/* libselinux formats the query for the kernel into one page */
+#define QUERY_LIMIT 4096
+
+/* raw_color() results: the red rule for all components, and no rule at all */
+#define RED "#ffffff #ff0000 #ffffff #ff0000 #ffffff #ff0000 #ffffff #ff0000 "
+#define NONE "#000000 #ffffff #000000 #ffffff #000000 #ffffff #000000 #ffffff "
+
+int __wrap_getcon(char **con);
+const char *__wrap_selinux_colors_path(void);
+int __wrap_selinux_policy_open(const char *path, int flags);
+security_class_t __wrap_string_to_security_class(const char *name);
+access_vector_t __wrap_string_to_av_perm(security_class_t tclass,
+					 const char *name);
+int __wrap_security_compute_av_raw(const char *scon, const char *tcon,
+				   security_class_t tclass,
+				   access_vector_t requested,
+				   struct av_decision *avd);
+
+static char colors_path[] = "/tmp/mcstrans-secolor-XXXXXX";
+static unsigned int queries, overflows, invalid;
+
+int __wrap_getcon(char **con)
+{
+	*con = strdup(DAEMON_PREFIX "s0-s15:c0.c1023");
+	return *con ? 0 : -1;
+}
+
+const char *__wrap_selinux_colors_path(void)
+{
+	return colors_path;
+}
+
+int __wrap_selinux_policy_open(const char *path, int flags)
+{
+	return open(path, flags | O_CLOEXEC);
+}
+
+security_class_t __wrap_string_to_security_class(const char *name)
+{
+	assert(!strcmp(name, "context"));
+	return CONTEXT_CLASS;
+}
+
+access_vector_t __wrap_string_to_av_perm(security_class_t tclass,
+					 const char *name)
+{
+	assert(tclass == CONTEXT_CLASS);
+	assert(!strcmp(name, "contains"));
+	return CONTAINS_PERM;
+}
+
+/*
+ * Stands in for the kernel: s99 is not part of the policy, and any other
+ * range contains every label of its own sensitivity.
+ */
+int __wrap_security_compute_av_raw(const char *scon, const char *tcon,
+				   security_class_t tclass,
+				   access_vector_t requested,
+				   struct av_decision *avd)
+{
+	size_t prefix = strlen(DAEMON_PREFIX);
+	int len;
+
+	assert(!strncmp(scon, DAEMON_PREFIX, prefix));
+	assert(!strncmp(tcon, DAEMON_PREFIX, prefix));
+	assert(tclass == CONTEXT_CLASS);
+	assert(requested == CONTAINS_PERM);
+	queries++;
+
+	len = snprintf(NULL, 0, "%s %s %hu %x", scon, tcon, tclass, requested);
+	if (len >= QUERY_LIMIT) {
+		overflows++;
+		errno = EOVERFLOW;
+		return -1;
+	}
+	scon += prefix;
+	tcon += prefix;
+	if (!strncmp(scon, "s99", 3) || !strncmp(tcon, "s99", 3)) {
+		invalid++;
+		errno = EINVAL;
+		return -1;
+	}
+
+	memset(avd, 0, sizeof(*avd));
+	if (!strncmp(scon, tcon, strcspn(tcon, ":-")))
+		avd->allowed = requested;
+	return 0;
+}
+
+/* Returns "<prefix>c0,c2,...,c<last>". */
+static char *even_categories(const char *prefix, unsigned int last)
+{
+	size_t len, size = strlen(prefix) + (last / 2 + 1) * 6 + 1;
+	char *str = malloc(size);
+	const char *sep;
+	unsigned int i;
+
+	assert(str);
+	len = snprintf(str, size, "%s", prefix);
+	for (i = 0; i <= last; i += 2) {
+		sep = i ? "," : "";
+		len += snprintf(str + len, size - len, "%sc%u", sep, i);
+	}
+	assert(len < size);
+	return str;
+}
+
+static void write_colors(const char *long_range)
+{
+	int fd = mkstemp(colors_path);
+	FILE *fp;
+
+	assert(fd >= 0);
+	fp = fdopen(fd, "w");
+	assert(fp);
+	fprintf(fp, "color white = #ffffff\n");
+	fprintf(fp, "color green = #00ff00\n");
+	fprintf(fp, "color red = #ff0000\n");
+	fprintf(fp, "color blue = #0000ff\n");
+	fprintf(fp, "range s99 = white green\n");
+	fprintf(fp, "range %s = white red\n", long_range);
+	fprintf(fp, "range s5-s5:c0.c1023 = white blue\n");
+	assert(fclose(fp) == 0);
+}
+
+static void check_color(const char *range, const char *expected)
+{
+	char *raw, *color = NULL;
+	int rc;
+
+	rc = asprintf(&raw, "user_u:object_r:user_tmp_t:%s", range);
+	assert(rc > 0);
+
+	queries = overflows = invalid = 0;
+	rc = raw_color(raw, &color);
+	if (expected) {
+		assert(rc == 0);
+		assert(color);
+		assert(!strcmp(color, expected));
+	} else {
+		assert(rc == -1);
+		assert(!color);
+	}
+	free(color);
+	free(raw);
+}
+
+int main(void)
+{
+	char *long_range = even_categories("s5-s5:", 1022);
+	char *fits = even_categories("s5:", 398);
+	char *too_long = even_categories("s5:", 1022);
+
+	write_colors(long_range);
+	assert(init_colors() == 0);
+
+	/* The s99 rule is skipped and the first rule that matches is used. */
+	check_color(fits, RED);
+	assert(queries == 2 && invalid == 1 && overflows == 0);
+
+	/* No rule matches: there is no range color. */
+	check_color("s3", NONE);
+	assert(queries == 3 && invalid == 1 && overflows == 0);
+	check_color("s99", NONE);
+	assert(queries == 3 && invalid == 3 && overflows == 0);
+
+	/*
+	 * The label is valid, but cannot be checked against the rule with
+	 * the long range. The color of the next rule must not be returned.
+	 */
+	check_color(too_long, NULL);
+	assert(queries == 2 && invalid == 1 && overflows == 1);
+
+	/* The failure is not sticky. */
+	check_color(fits, RED);
+
+	finish_context_colors();
+	assert(unlink(colors_path) == 0);
+	free(too_long);
+	free(fits);
+	free(long_range);
+	printf("PASS color range error cases\n");
+	return 0;
+}
-- 
2.56.1

