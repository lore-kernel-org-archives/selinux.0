Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933609;
	b=mGuQf3DyCVlK8UXRDfln/29DAhMPatJxf7mB9e7BMYHxBlTqibsIMxKw1sQTiXmzVs+c
	 waEGm6M0qxctHMNtnrZWsyZKFhFMQfCe3MJaBIY7V+v+wyn4gNLf6LAO0CCF4L42Tqkut
	 4gbf0sSdC3x0jXTaxTis7IAa8FFfKVUPxcyD3nW23UVPOYGf621+ngG+kVOyHuuRVGqJZ
	 0KCqQDtwKpVL0HKdO0IX6nIk5Qo96ondNinztFl91pCm8KTzVJ65BSurJlllJcvMKWLkM
	 wJDLvokaczMW7eX3fYs/Nm1ofehUGbW9liYibZ7Ci1cOlTz07ishabCPhGeMcw+CI2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933609;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VV3mzpLzJmTDKUh6PB7CfogBUWJzt2C6pu2dTaw9o0o=;
	b=MCbJ/vEGbiBXoWuquQBxIDIcWakKr6YuLZ/Rqf2E8NTgnx9TY8Phf23iLF86mpZe+xFj
	 EBn8v4DpS6jz7yDe5KbSfrkc9WxEb4pvcsS2DbhKlCBCHLloDq9D4iDoC0i4hOlJTBaU3
	 aHSdHR0LgLs4FaEgMupvYTZ5YoBmrdrH8+fZoGlfa7Mxyb1Y3INNOZ9dpoDEnD/R3VviD
	 2dKfcwurqFKWM2GQ6hkthY00v7ra86o3QwtCnUMssHX/s2coLPFr1ShxxqFhm0K5HCU0s
	 Q3t3/PoA2GwNJsv9YO6tOxz1sb/F/xlXOT9SeamOGrHqGlPT79RRVwDefS7JpL8xD5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+BthkV8;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4447606A336
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 20:13:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4447606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t+BthkV8
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c38cdd5b7so1202851cf.2
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 12:13:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933608; x=1797538408; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VV3mzpLzJmTDKUh6PB7CfogBUWJzt2C6pu2dTaw9o0o=;
        b=t+BthkV87Sk3skMLFq78MofcsT3Ok1DMvODcEg5gnEP8xfstuovkEJ9/6+wR6xPnQs
         zIusTuzcWNKWADIpneLxXW2gN1jXlofEpoHj9yChgBb8YiOPj3b4liYYRYzw6aMRPVm8
         tKrZOD7KjwMz+Fa/C8fP08h46oJFLaoXxdX+IjSl5s0oAHUblBpObIEoCWQyd+I1iCOP
         ZF0S0btB9TCHZV/BJAP+8BRxCEzFTVvzSF8lBGsvnu9zm1AwB+K8QZSsevIpknFIpS8I
         2eEGg3wqiRYsPGhAGr8+HmEn2kHitQ/GuX1qPKIVQ7tEj9eUagpzMnFeE5nJrEitnrD2
         2FFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933608; x=1797538408;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VV3mzpLzJmTDKUh6PB7CfogBUWJzt2C6pu2dTaw9o0o=;
        b=TNezloy71Mpiwk/4CVRuUU4En5AdoQTh4Wzr/0JWg78kuYX4Ky9VUvEb6zbBR8pHYR
         5hzyF62rLr9w8Dvwjb8upYDsEMWUQzn7Y5UFh94N94gR9d//oZ9CrCFXN4Mw8vtO5Xex
         m85KdqSsRhCojexgkmOvzSeqrUPc5NUqUVAEOFM8zUdzab7yu/BH32nBBYsXS7q1NIsc
         0iR1+BrOqdEXEPwp2QgMZl4FNPB12T06vZu+Zqp/bnVrJFo/QjlOCW6wX7s5KCmYXRcN
         jDpVeLsFymdoAaWm/73ZVu4YeZEOFGQzqvS+rjhXXwWKBqPKcde9BOuJWRVDXYvzFYLP
         fXnQ==
X-Gm-Message-State: APuU4Z+/nhYnGVQjqANkO8L+3YB47GURzcnhsisTXqcofR/jJnvw82Vr
	hWnasLQYHKolb+MIn7LEMj1alTkNpmVWV9uBuu6XeD6GbZSJnzHXjRQCt9k4f0F8
X-Gm-Gg: AZFdTZcGtx45wqrH5IjsxpAurTT+zm8X7JD6pzL/AjZe52fY2wl5BEsi7N0BTCGNEE2
	l+CRhsJoD3ZZtCIK/DhVrgbE3Ti7jkDPYMZVjN6kyqLtdvAg1Pco6gbcf4LPm5+/aDvyvcT22DY
	7P9evmV8YQYjjU8mtCs82zXnfx+fN3Buw+g3PM5u8q08V8NPHDIrGMidS3lWVGK7iqhcjOPeaVg
	e1in8Btxlef5CIaOpVJk0QPQyHAsG2eEQej6K1SLbqZGW4ZUjmYFy6At3gH8GyamV5iBPbayLS1
	zt8Xxgh/QQl44bGI35AH1GszQt38bwvtb08uhwR1ILKXU3kg3KpwmG02qTVPCNM5DAmwkaObi3j
	xX+pC8X1rd6P/5GNNUMJylkSnIBIp5NzADlKOAfQaa2w+fGbJUlUDyiN+/+U7nD5t6QxNaj3O53
	E91CDSU/9CzKQYvPqVLD/2GiblBLEBz/U0EeaN+FT5VyW+Q10LMxWwNrYbnmRA8N2JNtVyNIQc2
	auo3K865mEAAn9cj9zrCr5BcGHPfBSQTVvJHJ0GB7X3iVFTWhlWzPZ0NDkGSX131+fXQQ1GzH/r
	zEifh8xy8vzmPbRJFO+wASMLlLJzs6QNZVxPudNrl9G34JyCi+VFd5S8uuO0txQWNNuuOxlMR88
	CZwEalQ8Zzixj5mR5R9wMDY00+yQ19o0FH+UCmhQyxZ200ONMKSs+E+eN/3a5szH60toveufoi5
	USeBJ9XLKSunI5djj1px99UxKdCH33rWJ39JAne0D+9seBFQ==
X-Received: by 2002:ac8:5e0c:0:b0:55e:e89:9d79 with SMTP id d75a77b69052e-55e9912ebfdmr13193811cf.52.1796933607871;
        Thu, 10 Dec 2026 12:13:27 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e9a78f1b2sm1545971cf.23.2026.12.10.12.13.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:13:27 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 9/9] libsemanage: test fallback filtering on new writable stores
Date: Thu, 10 Dec 2026 15:13:08 -0500
Message-ID: <20261210201308.28330-9-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
References: <20261210201308.28330-1-stephen.smalley.work@gmail.com>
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

Exercise connect-time and transaction-time store creation in separate
processes. Verify that self aliases disappear, vendor paths retain
their order, and previously borrowed path strings remain valid.

Reference: ANT-2026-L31PZ5MG
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 .../tests/regression/test_ro_store_self.c     | 63 +++++++++++++++++++
 1 file changed, 63 insertions(+)

diff --git a/libsemanage/tests/regression/test_ro_store_self.c b/libsemanage/tests/regression/test_ro_store_self.c
index f02d137e01ee..541da68e33ee 100644
--- a/libsemanage/tests/regression/test_ro_store_self.c
+++ b/libsemanage/tests/regression/test_ro_store_self.c
@@ -10,6 +10,7 @@
 #include <string.h>
 #include <unistd.h>
 #include <sys/stat.h>
+#include <sys/wait.h>
 #include <semanage/semanage.h>
 #include "semanage_store.h"
 
@@ -90,10 +91,72 @@ static int remove_entry(const char *path,
 	return remove(path);
 }
 
+static void check_new_store(int create_on_connect)
+{
+	const char *borrowed = NULL, *vendor = NULL;
+	semanage_handle_t *sh;
+
+	assert(mkdtemp(root));
+	make_dirs("/etc/selinux");
+	write_file("/etc/selinux/semanage.conf",
+		   "ro-store-root = /alias:/first:/writable/:/second:/alias\n");
+	make_module("/first", "first");
+	make_module("/second", "second");
+	assert(symlink("writable", in_root("/alias")) == 0);
+
+	assert(semanage_set_root(root) == 0);
+	sh = semanage_handle_create();
+	assert(sh);
+	semanage_set_store_root(sh, "/writable");
+	semanage_select_store(sh, "targeted", SEMANAGE_CON_DIRECT);
+	semanage_set_create_store(sh, create_on_connect);
+	assert(semanage_set_default_priority(sh, 100) == 0);
+	assert(semanage_connect(sh) >= 0);
+	if (!create_on_connect) {
+		assert(semanage_ro_root_count() == 5);
+		borrowed = semanage_ro_active_path(0, SEMANAGE_MODULES);
+		vendor = semanage_ro_active_path(1, SEMANAGE_MODULES);
+	} else {
+		assert(semanage_ro_root_count() == 2);
+	}
+	assert(semanage_begin_transaction(sh) >= 0);
+	assert(semanage_ro_root_count() == 2);
+	assert(!strcmp(semanage_ro_active_path(0, SEMANAGE_MODULES),
+		       in_root("/first/targeted/active/modules")));
+	assert(!strcmp(semanage_ro_active_path(1, SEMANAGE_MODULES),
+		       in_root("/second/targeted/active/modules")));
+	if (borrowed) {
+		assert(!strcmp(borrowed,
+			       in_root("/alias/targeted/active/modules")));
+		assert(vendor == semanage_ro_active_path(0, SEMANAGE_MODULES));
+	}
+	assert(is_listed(sh, "first") && is_listed(sh, "second"));
+	/* A module present only in the old active tree must not be listed
+	 * after the transaction has taken its copy. */
+	make_module("/writable", "local");
+	assert(!is_listed(sh, "local"));
+	assert(semanage_disconnect(sh) >= 0);
+	semanage_handle_destroy(sh);
+	assert(nftw(root, remove_entry, 16, FTW_DEPTH | FTW_PHYS) == 0);
+}
+
 int main(void)
 {
 	semanage_handle_t *sh;
 
+	/* Store paths are initialized once per process. */
+	for (int create = 0; create <= 1; create++) {
+		int status;
+		pid_t pid = fork();
+		assert(pid >= 0);
+		if (!pid) {
+			check_new_store(create);
+			_exit(0);
+		}
+		assert(waitpid(pid, &status, 0) == pid);
+		assert(WIFEXITED(status) && WEXITSTATUS(status) == 0);
+	}
+
 	assert(mkdtemp(root));
 	make_dirs("/etc/selinux");
 	/*
-- 
2.56.1

