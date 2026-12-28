Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492110;
	b=QA6a7WaO8+Vmlv0dkEa9C73fXlplTija6OWSqtnRiYzWvMo2TStikmO9DnC5ME/IT5fI
	 hgpDazKCN2vzFjbwDF3lbS8AbqoqaTcVGMDEKOkuWpXSXsxpxKHITXSG3BM83a9ZtABMb
	 DnWY2/wim3tSw61sxUKwCGJH0SSkTcfvjkJ5U56qyvtOa5MjuU04IQrnXVUxC6YQyxKai
	 ZZfkgfuiwfRn46vrsnG5pFH1kZvu4YvDqxkh65PbNHq6BaNDe6ZN7hyTwlGkDySMAp9fC
	 Wt3qkot1tJs9C71dh6kZ6WYsH0IawWUTpyRCAm2EX0E/aPRTfWJwNo21JVA2dQExThw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iV3oXJ+WhBrK7IvtQvI/vY6JA+49jWdELJKW75O0xDI=;
	b=PXlw6V6bNHSTkQYW/07toHv0e61gNXTZl1Qa2HmdMbEiViCRnXgnliqCYkRaOuTRE37A
	 p33+xZy7pNBUjogLTEBxjQ9ZevGLpLGWf/hX25QkLmwhZSf1W68TYcaWcYkLM8min+FrZ
	 LVEc0txOC0FT1+QhOSB+2h41EQHEnuX2bZr/3Il4+OSdRYhDYCQdqbRIeg2OexOlmliwC
	 Lvi+xeERvbb5h5ZE+l7rCe4Rt8CH/im8vM2bym3lwY9Qqb/RXQ1K33/Fx943fPwymUE43
	 PEpoCX3Ym4O/a6QIB2Elr5vqAFqCFW5gFkSZZaCRPzllKm8KnAS9PmHJHmhJRwDdvXw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olSrqWkb;
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5428606A31F
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5428606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=olSrqWkb
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-951589aea94so579453285a.3
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492109; x=1799096909; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iV3oXJ+WhBrK7IvtQvI/vY6JA+49jWdELJKW75O0xDI=;
        b=olSrqWkbGZtKEa3MPCJKLffxTeMZuhQYesdcaXcBaPmNKOqHEwcAco9Fh+W6LepGz5
         RBA2Hz+4l/8/GHGEV0fMdXz0cY7kXYDVDUNak0KrVFSKLf743ZX97N8in/py+rxAzYtB
         fzF0CpPps6G/2Cfcr2v3a7VT6/aiEze4o0dkL1A0XMMAP0JNEjWSEHt+higj9vcVm/01
         +7cUJGeEzdzQFmRYavnbHWCiG3tQA8ZHkcU47ODDRso0Ilos3dXj6881T3YRwLloNau1
         yEQVG22i8lkQZhuRZCjGL0uVuu09tJGt2oAKfHcbSvwKYxe1HtHd41P4lCzN3v5kdKP6
         BkNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492109; x=1799096909;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iV3oXJ+WhBrK7IvtQvI/vY6JA+49jWdELJKW75O0xDI=;
        b=rHTm5udWyNueux53OfeJ37hukCX9y0CwTBmLCm2Hpc2oambhWt0ZhCY+GXJQ72qGR9
         6YWuspcHpx8QsxYVszLvsbyAQ0vszHBDcclruVxpWb9kvPnbficEA9JRDC0Hu03FjIKq
         YY6h0umJPrL28TzcqhFDOIoOBuIFLTN6oW8GFjmi0zOpcTsk3UedXv/GfAH38jRbuGZA
         1Ub7YUlwMoOTN09zWgJxFqN+XhYQGc0a331vl3P14VU2jaBVDDEvZZNvon71FZO59/xx
         R8clCHAIJuODsVlrbPFwGGPv0+Fk5Zo/HPYnAV8N3V1ZsA1RmAn2XvLg2n3bswkxVPuK
         gHpQ==
X-Gm-Message-State: AB4q+uGBK9z3zXtQEpd8Rs/6lIpi8uRjU7t4jK9VWR21PZMMv2ewM0Th
	e8HUVQ19CVcIXDLEg7nUcW9JjUbZ+jIIuDj7U/hKgZKXMUFqJ0+8RuqApswxRx3w
X-Gm-Gg: AZFdTZc1b+WP//tz44p6pKW/Y+mSnt2AL9/V1Ey0chhsYklPHVi4R2S+QH8CyMmw/hQ
	/uC+joCAat/9x7dU5WUmlUqsjDVktc3uuEMqVIA9Ac+bQPerlfOqP07ZqAM0VSzMStnjcbHezbg
	DFthgncD6lf2XSAl6/a/ibYk7H6OFn8BcFy43kp18KEYzhPkyiXRNGhPaOlhBcQrkHBxk/kohbZ
	woGFgc4HOaXM8PZgAd0mtBpcxRSSVNPCBVdbIbEC7zkqOSOKW9OdwD1vwZcCC9VcZc1u5SkGdje
	Q/ZlKX8uiEAgF5yxd57eJamwpG2kjami5peV3Xo9wqdh49PEydgdpRamVWKutSonRq355/0yQHp
	BTScaPwig7pO0lWmCbSWA/kBbNgmeKZATH1cdtLJOKwVFOou22pk/GM1LX6taaoM7gs30F+oTp4
	ab4a6DkFOPAoNS2dwk6t/eYYy2nMEX3w7M8jI2Krvok63ig89PYRNnNbhB/BnYpEmj3/3SxX2x3
	M5qm18x2n4c/rxlBPIPMwpBh4xYCCLJ+R8BIIyudZb49X4bfJ+q9NJiWgJiLCSlBPpwSIaGInd1
	+Kd5zJxLf33UuaRI0/KB5ZsRIvTrO7dGBiLuEU/JiO2SaxJgcgP6X3xoFv1cEybL0Zqtwrm+Wb7
	VYtbQV89TjQZqyxtUPLoXAiDUcouEEBab0At6p0cSbaJlpZrVGRMGU5gmTphQIfZeAjAMNcDMmF
	pnD7Y95ibv2SEdi188VQ8Tn/uYLYjBiT8VMH4AB4jwL3NvKBLVQiO6WAnehAD+ystHV3oVMA==
X-Received: by 2002:a05:620a:44c8:b0:949:6e15:e1d7 with SMTP id af79cd13be357-9562c2e8c39mr3849441585a.25.1798492108620;
        Mon, 28 Dec 2026 13:08:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 131/423] secilc: secil2conf, secil2tree: fail when an input file cannot be read
Date: Mon, 28 Dec 2026 16:01:22 -0500
Message-ID: <20261228210648.3758819-131-stephen.smalley.work@gmail.com>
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

When a file named on the command line cannot be read, e.g. a
directory or an empty file, secil2conf and secil2tree print "Failure
reading file", write no output and exit with status 0.  secilc exits
with 255 for the same arguments.

The return value at that point holds the item count of fread(), which
is 0 for a failed read, and it becomes the exit status.  Set it to
SEPOL_ERR as secilc does.

Fixes: 93e677d83078 ("secilc: Add secil2conf which creates a policy.conf from CIL policy")
Fixes: d0a07a7f1371 ("secilc: Create the new program called secil2tree to write out CIL AST")
Reference: ANT-2026-JHVSXTOU
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 secilc/Makefile                  |  3 ++-
 secilc/secil2conf.c              |  1 +
 secilc/secil2tree.c              |  1 +
 secilc/test/test_read_failure.sh | 22 ++++++++++++++++++++++
 4 files changed, 26 insertions(+), 1 deletion(-)
 create mode 100644 secilc/test/test_read_failure.sh

diff --git a/secilc/Makefile b/secilc/Makefile
index 5ec99a59c01b..ca8b2dfe9c34 100644
--- a/secilc/Makefile
+++ b/secilc/Makefile
@@ -38,13 +38,14 @@ all: $(SECILC) $(SECIL2CONF) $(SECIL2TREE) $(SECILCHECK) man
 $(SECILC): $(SECILC_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
-test: $(SECILC) $(SECILCHECK)
+test: $(SECILC) $(SECIL2CONF) $(SECIL2TREE) $(SECILCHECK)
 	./$(SECILC) test/policy.cil
 	./$(SECILC) -c $(POL_VERS) -O -M 1 -f /dev/null -o opt-actual.bin test/opt-input.cil
 	$(CHECKPOLICY) -b -C -M -o opt-actual.cil opt-actual.bin >/dev/null
 	$(DIFF) test/opt-expected.cil opt-actual.cil
 	sh ./test/test_pipe_input.sh
 	CHECKPOLICY="$(CHECKPOLICY)" sh ./test/test_expanded_attribute.sh
+	sh ./test/test_read_failure.sh
 
 $(SECIL2CONF): $(SECIL2CONF_OBJS)
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
diff --git a/secilc/secil2conf.c b/secilc/secil2conf.c
index 8378aceb3d39..08e3e03e03e4 100644
--- a/secilc/secil2conf.c
+++ b/secilc/secil2conf.c
@@ -164,6 +164,7 @@ int main(int argc, char *argv[])
 		rc = fread(buffer, file_size, 1, file);
 		if (rc != 1) {
 			fprintf(stderr, "Failure reading file: %s\n", argv[i]);
+			rc = SEPOL_ERR;
 			goto exit;
 		}
 		fclose(file);
diff --git a/secilc/secil2tree.c b/secilc/secil2tree.c
index e7238a94976e..3f78e39d8a68 100644
--- a/secilc/secil2tree.c
+++ b/secilc/secil2tree.c
@@ -172,6 +172,7 @@ int main(int argc, char *argv[])
 		rc = fread(buffer, file_size, 1, file);
 		if (rc != 1) {
 			fprintf(stderr, "Failure reading file: %s\n", argv[i]);
+			rc = SEPOL_ERR;
 			goto exit;
 		}
 		fclose(file);
diff --git a/secilc/test/test_read_failure.sh b/secilc/test/test_read_failure.sh
new file mode 100644
index 000000000000..8c3d03fbbbfb
--- /dev/null
+++ b/secilc/test/test_read_failure.sh
@@ -0,0 +1,22 @@
+#!/bin/sh
+set -eu
+
+BASEDIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
+tmp=$(mktemp -d)
+trap 'rm -rf "$tmp"' EXIT HUP INT TERM
+
+# A directory and an empty file can both be opened and stat'ed but not read.
+: > "$tmp/empty.cil"
+
+for prog in secil2conf secil2tree; do
+    "$BASEDIR/../$prog" -o "$tmp/$prog.out" "$BASEDIR/minimum.cil"
+    for input in "$tmp" "$tmp/empty.cil"; do
+        if "$BASEDIR/../$prog" -o "$tmp/$prog.out" "$BASEDIR/minimum.cil" \
+            "$input" 2> "$tmp/error"; then
+            echo "$prog: unexpected success reading $input" >&2
+            exit 1
+        fi
+        grep -q 'Failure reading file' "$tmp/error"
+    done
+done
+echo 'PASS secil2conf and secil2tree fail on unreadable input'
-- 
2.56.1

