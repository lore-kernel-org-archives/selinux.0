Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492065;
	b=om8clOc9OwIOsXeofGDWQ1rnam3pmVtMPo2eZm3cuyMH5WEuyin7/r4VfZFMS/Wb9Sq6
	 QoyMVHRpcmWgYV4UAaGuWbkZAVgsjtTTFpZeZSk2SlureZmrhTCqMIzGF8WBcponCmqZX
	 vaMixFKlyGom4hoZTN5parnPZNWw+avhh49VZOlyAN7QdNauCfYxSEtc8rvLF1Va1fdga
	 B1FOtYvjP74/l4i2tb11RrUsoObSFMjAFgcaT3fM0OtZbpP/MYs4oOHmJ+WWv9Mr8/eEz
	 ooq+p5bDgave87Cn2PyVbjn2O1LMXh+3B8i0xYwAKmH7J+1pR2CRiSA+Yp72BJYBdew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492065;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sg0ybDdLt7cS60IyVGmjYV216YZxJiXW52wJ1SGUCSU=;
	b=d3it/WEBwCH885xzgR/CNWbAC085N80Lt9KrAcKU+Ow+Y2NRTrg4jZcvN77DhGOiwQZ2
	 obBIOabRuU6a0NCJRHwdRDNbV7YrKUaPyhc3GHcpWlxDMrrtsmGGMzWynhEH3zDf8jYnN
	 8eluyHmGEqqtXyC0y3zp2t/eDkfqaqDu7Ag1Cw/3HPXrgjHe6k1MEQfXfkuAByYNmk0cw
	 6sZtK1g8IqiV4jA+tuj7RjC44sXb1r1BYNyg52E7Xa4BUtCZ09Vuzyi6UzpdDwabr2nnt
	 kNfsDf6JRgx2mRTF61PQFu1LFmivJiD3GFKmHnfQ2KRIcbiDtaMt+M4Mus72jFbd3+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBKcD2li;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BAB6606A692
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:07:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BAB6606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UBKcD2li
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-9525216ba0bso715759085a.1
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:07:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492063; x=1799096863; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sg0ybDdLt7cS60IyVGmjYV216YZxJiXW52wJ1SGUCSU=;
        b=UBKcD2lisQRbU0D2aIz40bjHoFGV8Dury1NtzQJ3sFODkbv4vO1xR2voDqDbby3p5M
         gumFwWdGWVd8u5pQX6kZ2XPQFhRfHYe9IFnARjE8xfLPCnq6UCpXyBqnayv3YMqdMTeD
         Iza0oxRjLGdhO4wowVXzjbjK/yhQU1RwaN35qQEfNQtZvSrH+lfhCa0VbZvSWtXO/XHl
         EMG/BHkqOzdB3ZRH0dfjpdBX3HCu7txD0jz9xaY7NxGOch2fRv8mZK5jrDdhfh9T0qt0
         sP/RefA6cWSSewrzAkGu714HTFALgZUnBDuVQeeyXKnX/8xU82rF173BD3vIRemNM+JG
         eSIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492063; x=1799096863;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sg0ybDdLt7cS60IyVGmjYV216YZxJiXW52wJ1SGUCSU=;
        b=M1AI5jHhK2at+dv+8IzQiI4EgMKKU6N0Fi+7sWX/GihcUDx1LZZIFVF84vUpAwy+iA
         eGgZucjdMPE8Fqx4e8XXBm/5zfiFZQM90L2GCO4PZS2nIg1sZ0pILV2koWjzfnFfZ9VZ
         83HZ7YdDywf6jpLoeOXvX7nYPZbP83RJVsdtB1OjEMNfX5SiCOTsWQSsAB6HdZghaI47
         jZN88m3bdoedvVuCjCFZ3vUAZ88EhwQTWYRDb44FJB9WUHxJlVHWBEGFaoYfAGmNg5b0
         I2V6W3sRZ/QoEKXVhGN8U7fWY02KC1r5nAYz+xoTFTHmfjrZO1yubp8wV6kAS8dd5aPT
         MJnA==
X-Gm-Message-State: AB4q+uFce/0pTUVSx1lECagBloyb5cJaEdjpm68AWxnHPf/GDSesDTD5
	kUFCOoJtYK4xrQiRDv98qxe5ySqAkOi3GIN//HWqG7/EE1yP/4T+gXganS51ZNr8
X-Gm-Gg: AZFdTZcmtj+2k9odPxnCZAx52Nu8IJhC+2AtWlAfIL0hQ8LpPjmHldB8ej8Et/OV/xu
	L3jWNwzpqAXG79UmY+IefjdAJN3lrV1cdg8oOxVuoZlmXctFI0vrD1HG8Dd19X5EBGd4w9MG7XQ
	qBuFzKUHhX52Y34rSDpsuTyxh3h/jACgZlZQl9UO2F2mM18nOnihjUQu7gvVDflV6G1COk0ePhT
	QQxJqEz2eEFWDdNuKL43lxX4FoBdjNRVu+umuOXS9NX6KZUsa0pgSBXW+G7p7AShPq3Vz5HxgwX
	3UJ7RxViSIRUDaVbKCGxPSXRErHmhoYN99zB5+Zra+x9b0pRjUXB5j1ZkyWv434mJopfzaRI6i1
	+C+TZswidaFaUE1ZzCqotcjSdpp+4Pymn8RBcNtf+Gxp4pd5U+EwGj0hLsUmmVHNMtJ4K6v833q
	GC4F0Dyd4nXY5zRKHG6sRAtgIt/mr5+piGVb59SyQsX74bkHGKTpHg8CbFu9HeZRC66rL1YReVJ
	amCZZL5wwSJ6V3iVFf/T1hdiLLIvjIpkP7mecx8G/Yvh75cWYqtWxrowtDuX3OLHPhhUN/SS6LZ
	+GFAmqyn69+zycoYSkP8bWY7z/Wyq5M+GCuRXFnpj7SRmF9tQxqh5W90zGlcvetHqorOjv8+xhz
	r/Y94XMX352h76oiWw9L2FsNZ4B8cH2uDBa+sW5h38ypKS5tb2/Wm4MK0G4MKkKeUfYpb7tUs41
	liGepbtVkmF5bgKV47jk5uwq3jcARiRPijyUcAdYCOJmBAqbkKK9dJGY6Ss+vahYNMBplh
X-Received: by 2002:a05:620a:f06:b0:952:eb7c:8b38 with SMTP id af79cd13be357-9562c4dab48mr3560852685a.32.1798492063025;
        Mon, 28 Dec 2026 13:07:43 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.07.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:07:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 056/423] secilc: read CIL input to the end of the file
Date: Mon, 28 Dec 2026 16:00:07 -0500
Message-ID: <20261228210648.3758819-56-stephen.smalley.work@gmail.com>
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

secilc and secilcheck take the size of a CIL file from fstat() and skip
a file of size 0.  That is the size of a pipe whatever is in it, so

    $ secilcheck policy.bin <(m4 rules.cil.in)

never reads the neverallow rules, prints nothing and exits with status
0, also when the policy violates them, and a module that secilc is
given in this way is left out of the policy without a message.

Read each file until its end instead.  A pipe then gives the same
result as a regular file with the same content, and a file without
content is accepted as before.

Not changed: secil2conf and secil2tree, which say "Failure reading
file" for such input.

Reference: ANT-2026-GH6QJ6AJ
Fixes: d1a34d3f1df5 ("secilc.c: Don't fail if input file is empty")
Fixes: d8507429f15c ("secilc: Add program that checks CIL neverallows against a binary policy")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 secilc/Makefile                |  3 +-
 secilc/secilc.c                | 43 ++++++++++--------------
 secilc/secilcheck.c            | 34 +++++++++----------
 secilc/test/test_pipe_input.sh | 60 ++++++++++++++++++++++++++++++++++
 4 files changed, 95 insertions(+), 45 deletions(-)
 create mode 100644 secilc/test/test_pipe_input.sh

diff --git a/secilc/Makefile b/secilc/Makefile
index ebcc9d7ce7e0..3f0b662810f1 100644
--- a/secilc/Makefile
+++ b/secilc/Makefile
@@ -38,11 +38,12 @@ all: $(SECILC) $(SECIL2CONF) $(SECIL2TREE) $(SECILCHECK) man
 $(SECILC): $(SECILC_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: $(SECILC)
+test: $(SECILC) $(SECILCHECK)
 	./$(SECILC) test/policy.cil
 	./$(SECILC) -c $(POL_VERS) -O -M 1 -f /dev/null -o opt-actual.bin test/opt-input.cil
 	$(CHECKPOLICY) -b -C -M -o opt-actual.cil opt-actual.bin >/dev/null
 	$(DIFF) test/opt-expected.cil opt-actual.cil
+	sh ./test/test_pipe_input.sh
 
 $(SECIL2CONF): $(SECIL2CONF_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/secilc/secilc.c b/secilc/secilc.c
index cc528432b569..36fafa4f850a 100644
--- a/secilc/secilc.c
+++ b/secilc/secilc.c
@@ -32,7 +32,6 @@
 #include <stdint.h>
 #include <string.h>
 #include <getopt.h>
-#include <sys/stat.h>
 
 #ifdef ANDROID
 #include <cil/cil.h>
@@ -86,9 +85,8 @@ int main(int argc, char *argv[])
 	FILE *binary = NULL;
 	FILE *file_contexts;
 	FILE *file = NULL;
-	char *buffer = NULL;
-	struct stat filedata;
-	size_t file_size;
+	char *buffer = NULL, *tmp;
+	size_t buffer_size, file_size;
 	char *output = NULL;
 	char *filecontexts = NULL;
 	struct cil_db *db = NULL;
@@ -290,29 +288,24 @@ int main(int argc, char *argv[])
 			rc = SEPOL_ERR;
 			goto exit;
 		}
-		rc = fstat(fileno(file), &filedata);
-		if (rc == -1) {
-			fprintf(stderr, "Could not stat file: %s\n", argv[i]);
-			rc = SEPOL_ERR;
-			goto exit;
-		}
-		file_size = filedata.st_size;
-
-		if (!file_size) {
-			fclose(file);
-			file = NULL;
-			continue;
-		}
 
-		buffer = malloc(file_size);
-		if (!buffer) {
-			fprintf(stderr, "Out of memory\n");
-			rc = SEPOL_ERR;
-			goto exit;
-		}
+		/* A pipe has no size to ask for: read until end of file */
+		buffer_size = BUFSIZ;
+		file_size = 0;
+		do {
+			buffer_size *= 2;
+			tmp = realloc(buffer, buffer_size);
+			if (!tmp) {
+				fprintf(stderr, "Out of memory\n");
+				rc = SEPOL_ERR;
+				goto exit;
+			}
+			buffer = tmp;
+			file_size += fread(buffer + file_size, 1,
+					   buffer_size - file_size, file);
+		} while (file_size == buffer_size);
 
-		rc = fread(buffer, file_size, 1, file);
-		if (rc != 1) {
+		if (ferror(file)) {
 			fprintf(stderr, "Failure reading file: %s\n", argv[i]);
 			rc = SEPOL_ERR;
 			goto exit;
diff --git a/secilc/secilcheck.c b/secilc/secilcheck.c
index b7c32bc6dbd4..d21a1fcd590a 100644
--- a/secilc/secilcheck.c
+++ b/secilc/secilcheck.c
@@ -138,9 +138,8 @@ exit:
 static int add_cil_file(const char *filename, struct cil_db *cdb)
 {
 	FILE *file;
-	struct stat filedata;
-	char *buffer = NULL;
-	size_t file_size;
+	char *buffer = NULL, *tmp;
+	size_t buffer_size = BUFSIZ, file_size = 0;
 	int rc = -1;
 
 	file = fopen(filename, "r");
@@ -148,24 +147,21 @@ static int add_cil_file(const char *filename, struct cil_db *cdb)
 		fprintf(stderr, "Could not open file: %s\n", filename);
 		goto exit;
 	}
-	if (fstat(fileno(file), &filedata) < 0) {
-		fprintf(stderr, "Could not stat file: %s\n", filename);
-		goto exit;
-	}
-	file_size = filedata.st_size;
-
-	if (!file_size) {
-		rc = 0;
-		goto exit;
-	}
 
-	buffer = malloc(file_size);
-	if (!buffer) {
-		fprintf(stderr, "Out of memory\n");
-		goto exit;
-	}
+	/* A pipe has no size to ask for: read until end of file */
+	do {
+		buffer_size *= 2;
+		tmp = realloc(buffer, buffer_size);
+		if (!tmp) {
+			fprintf(stderr, "Out of memory\n");
+			goto exit;
+		}
+		buffer = tmp;
+		file_size += fread(buffer + file_size, 1,
+				   buffer_size - file_size, file);
+	} while (file_size == buffer_size);
 
-	if (fread(buffer, file_size, 1, file) != 1) {
+	if (ferror(file)) {
 		fprintf(stderr, "Failure reading file: %s\n", filename);
 		goto exit;
 	}
diff --git a/secilc/test/test_pipe_input.sh b/secilc/test/test_pipe_input.sh
new file mode 100644
index 000000000000..7a77082b15df
--- /dev/null
+++ b/secilc/test/test_pipe_input.sh
@@ -0,0 +1,60 @@
+#!/bin/sh
+#
+# fstat(2) gives a size of 0 for a pipe, however much data is waiting in it.
+# CIL input that arrives through a pipe has to be read like any other file
+# and must not be mistaken for an empty one.
+#
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+SECILC=${SECILC:-"${BASEDIR}/../secilc"}
+SECILCHECK=${SECILCHECK:-"${BASEDIR}/../secilcheck"}
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+compile() {
+    output=$1
+    shift
+    "$SECILC" -f /dev/null -o "$tmp/$output" "$BASEDIR/minimum.cil" "$@"
+}
+
+fail() {
+    echo "FAIL: $*" >&2
+    exit 1
+}
+
+# A module too big for the first read buffer and for what a pipe can hold
+seq -f '(type OTHER%g)' 10000 > "$tmp/module.cil"
+echo '(neverallow TYPE self (CLASS (PERM)))' > "$tmp/rules.cil"
+: > "$tmp/empty.cil"
+
+compile policy.bin
+
+# Reference: a regular file on stdin changes the policy and trips the check.
+compile module.bin /dev/stdin < "$tmp/module.cil"
+if cmp -s "$tmp/policy.bin" "$tmp/module.bin"; then
+    fail 'secilc skipped a module in a regular file'
+fi
+if "$SECILCHECK" "$tmp/policy.bin" /dev/stdin < "$tmp/rules.cil" 2> "$tmp/error"; then
+    fail 'secilcheck missed a violation in a regular file'
+fi
+grep -qF 'There was a neverallow violation' "$tmp/error"
+
+# The same input through a pipe must behave in the same way.
+cat "$tmp/module.cil" | compile pipe.bin /dev/stdin
+if ! cmp -s "$tmp/module.bin" "$tmp/pipe.bin"; then
+    fail 'secilc skipped a module in a pipe'
+fi
+if cat "$tmp/rules.cil" | "$SECILCHECK" "$tmp/policy.bin" /dev/stdin 2> "$tmp/error"; then
+    fail 'secilcheck missed a violation in a pipe'
+fi
+grep -qF 'There was a neverallow violation' "$tmp/error"
+
+# Input without any data stays valid and leaves the policy alone.
+for empty in "$tmp/empty.cil" /dev/null /dev/stdin; do
+    : | compile empty.bin "$empty"
+    cmp "$tmp/policy.bin" "$tmp/empty.bin"
+    : | "$SECILCHECK" "$tmp/policy.bin" "$empty"
+done
+
+echo 'PASS pipe input'
-- 
2.56.1

