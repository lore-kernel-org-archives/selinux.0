Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742562;
	b=AfjXI8FK/8F4GVcR6pIYW/unHAH4bvy3SzLVRFx9xPoleI15a/Tr2nVGITc50jrq608q
	 tmGKaBCT02lIu03w6f7o7xgX+mbGj/GvlmZfY/+iQlRQJwSKId3p2qvXnTWNyhFEEkBJb
	 2FVC+eoyng6iCea9++JMrOa1WdhtLb8gA8KOYDvvnQGcsfHZGv5eRp7wOXa8qcB3F4PlG
	 SNnfZ2qitYlGmRFcuI0rLlAT2OnIQd7KwdIwx2/IxTJ/Ig5ZY9gSj4JsBhpGyOXoBU0XV
	 GUJfeNJs5G4mfPTuO+HG1tCwQSYHD+oTjrhGOEU5rU7qCi3mCY7uDJgpCQb6iXUbtvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742562;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NndrBd7tNDFSbYQ/aYxtOyW61INfC9Uz0FU9BfzkL0c=;
	b=3ykJvLEx8Fxgbi0mS1nBuLYvQR3xLXwpswt4j6BXGyD54UypFssx72mcumnnm+1/T4qi
	 TrZoqYeqQtCz7PJZY2CywPglO/Vd54/f4wunYRNj1/wjAs5ybGBtx/UXQ+Lhr9djqDzFK
	 UpR7Pdv4PW2QIxEmSMMcInojal/3EPbV4TcrorMcEe7Fw/+FWgG/UXTnY/by5btZ8b0oW
	 5R4QxN9k1Qr68wZJryf9F+/8xN7/ZemCAVZPUjqNTxMymzBY0huzJXiVaLw5br3liBoHX
	 swTgiZHwdhF6qbp38RePOi4IFoafdIYgrc7yYW0+AB+DT7ukMST2MFC6lv+LLhizZ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyIXv0qY;
	arc=none smtp.remote-ip=209.85.222.180
Received: from mail-qk1-f180.google.com (mail-qk1-f180.google.com [209.85.222.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 395D1606A685
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 18:42:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 395D1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CyIXv0qY
Received: by mail-qk1-f180.google.com with SMTP id af79cd13be357-94f7bb4890dso1334924785a.1
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 10:42:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798742561; x=1799347361; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NndrBd7tNDFSbYQ/aYxtOyW61INfC9Uz0FU9BfzkL0c=;
        b=CyIXv0qYVZ56J9q07D91oM+CLY3ndc3HDvVddPdAr2lpfiLIzH7YcdXPXvsP5Bah5l
         QiNcYJwu2RkZSXzXUBQKy++qMBopewe/0eo732mzJ4322TE6QkRqMIykjG3u3TbDMYvO
         xqNenm4Rhhc2q2YIPDCJGOnn68/3ni2NCgkWcwe22XDREowz3DkCnygz1kfg7+DidCoH
         nidrSVQBvowFfzFwQyD9STrCyeN9y5025/s6PQmfUt7dmjcfrd4Rdn00wGa90ROG7Wgi
         lpaO302EGoJ8eL8QHXC/WuH1YbJuPtvFEKUad2fgzuAvbQBCen6VzW+2O0Z9JC4FsiMu
         YqQQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798742561; x=1799347361;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NndrBd7tNDFSbYQ/aYxtOyW61INfC9Uz0FU9BfzkL0c=;
        b=ppnl1W+3oZTQRfgyOQHtI17UkcDVUAMlPzB28DyYurOmwEAKV0kujybjI63Y0vJAXb
         fS3OemxlGaaBVYvMF5nMIwoaFcenR/foGZYvKbgwFhOVo7YDBuXrlYNnLLJY4Z+lqzFb
         6z/rpvZ4i4YN5fAwH+o72nN8yzOnq5mqr+BrEEXtb37pAbvcbnbiYNuWPWk6AZQIskjj
         7r2ydKxsoe4dEIrKRp6MfSOgx3FvfiMswGkLmBWTMojSzlyQU/9VqL7ZPgYxM+JNgddI
         LjDB7QU2VjBlgP1WBLqIoTJW+M900sQHCVO6dJ7+PvCziM+tQiKi2dj/qMlxwYXcDu7a
         1bFA==
X-Gm-Message-State: AB4q+uGBUMXn+e6dw5Kc5LSL1AHKDdP+R4Q53OedeiTiKH/XSJEU6Wem
	X5uxUgdkB0w0I4rrBAfD4M7cs3RfroJs+Pe0dqZWk2/mNbGdzN1g3RZbl8a5N5cP
X-Gm-Gg: AZFdTZfvFRTsTleAiQdtLrtVw7CAdiEmbQGaYttKBlASDSkNhxWYFNtlFcWjsJDWglO
	1YgMG2pGIg5DZTLvtGdkDbUtF8gWIEmL1lvABrMfOLkUlPMWYu9F+9nItZbB0Kgav9jhcnsdtym
	N7oRcOgh8AWFXJNHiJCA4oifIrmUorN1Lfu7rjX0g96TCKM3Li9DvfobxM1M6s4L5a3qqCg0BcT
	7c0AIUBfQ6gvD1KAU1kcMAcIut+JXMm7VPa9cA8aLJUoDrxIIksgq78k9gaiQpz+WKZenYP9mWE
	8zg23k4SZbW903+1KnCa0SO/ulo8DcwOUvzX5vkU3SDPFN7cvraSEIACgBDhUmxmqXkoHgjsU/U
	WymcfPQ25zAru1D2FpkFBBCjBY/tg56Q/hbSjoI/CJF0bvFNJUvAwBD7rMJ3RY6hBSc/Cc64DJP
	d076TisMlVw5x4u7jzy8aSeoSJIw2HKKDMn8ZrLGyv9fzggW36TPzXejqxPgMWHeA3f4+spPllS
	SvcJR8cICDCJYuyLN5ScszjFgtaqvwjb++V1qqZvI0r3/ZOpqB6Z0mYB49DIqRhKlVFFACMVBOf
	7WveqfAqD+Vsq7seXJF3NsGOtrWp0UjgJxlRvHC4HP66B70xXnObXyt3LLeLkSdXNq8N/Zyl8V3
	8/UY+Njn3oX01HwVgsYRfJjbqTHx5UaM7Wiw6SBJ7aaBuDy9ogn5T63sb89YWxPs4S9qRtjpPiA
	GxF8Yp/pKZ8UyGgjrdXuUcbBaCdMxJ159bJghjae1/yQpNtBH8dRUcfwq3Tl2ILRLrH4mo
X-Received: by 2002:a05:620a:45a3:b0:949:5e26:e92c with SMTP id af79cd13be357-9562ba389c9mr5545709285a.72.1798742561166;
        Thu, 31 Dec 2026 10:42:41 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df522d83sm2836238385a.18.2026.12.31.10.42.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 10:42:40 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 8/9] libsemanage/tests: pass CPPFLAGS when a test is built from C sources
Date: Thu, 31 Dec 2026 13:42:21 -0500
Message-ID: <20261231184223.539356-8-stephen.smalley.work@gmail.com>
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

Sixteen of the regression tests are compiled and linked by a recipe
that passes $(CFLAGS) and $(LDFLAGS) but not $(CPPFLAGS), while the
other forty recipes of this Makefile that compile C sources pass all
three.  In a build that names the headers of libselinux and libsepol
in CPPFLAGS, as a build of this component by itself against a DESTDIR
does, those sixteen tests are compiled with the headers of the host.

Pass $(CPPFLAGS) in these recipes too.  The recipe that links
libsemanage-tests from its objects is left as it is.

Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/tests/Makefile | 32 ++++++++++++++++----------------
 1 file changed, 16 insertions(+), 16 deletions(-)

diff --git a/libsemanage/tests/Makefile b/libsemanage/tests/Makefile
index 9bcc8bb803dd..7932be5676ef 100644
--- a/libsemanage/tests/Makefile
+++ b/libsemanage/tests/Makefile
@@ -159,20 +159,20 @@ test: all test-ro-store-policydb test-read-lock-release test-install-stale-disab
 	$(NOT_WITH_LTO) ./test-genhomedircon-shell
 
 test-config-empty: regression/test_config_empty.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=strdup $(LDLIBS)
 
 test-ro-store-self: regression/test_ro_store_self.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test-read-lock-release: regression/test_read_lock_release.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test-pending-user: regression/test_pending_user.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-failed-commit
 test-failed-commit: regression/test_failed_commit.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 $(TEST_THAT_WRAPS): test-failed-install
 
@@ -185,7 +185,7 @@ SLASHES_WRAPS = semanage_findval semanage_findval_last sepol_context_check getpw
 test-genhomedircon-slashes: regression/test_genhomedircon_slashes.c ../src/genhomedircon.c ../src/path_subs.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/path_subs.c ../src/libsemanage.a $(addprefix -Wl$(COMMA)--wrap=,$(SLASHES_WRAPS)) $(LDLIBS)
 test-failed-install: regression/test_failed_install.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -Wl,--wrap=rename -Wl,--wrap=is_selinux_enabled -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -Wl,--wrap=rename -Wl,--wrap=is_selinux_enabled -o $@ $^ $(LDLIBS)
 
 PARENT_WRAPS = semanage_findval semanage_findval_last sepol_context_check getpwent setpwent endpwent fopen stat semanage_fcontext_iterate asprintf
 COMMA := ,
@@ -194,7 +194,7 @@ test-genhomedircon-parent: regression/test_genhomedircon_parent.c ../src/genhome
 
 test: test-stale-kernel-policy
 test-stale-kernel-policy: regression/test_stale_kernel_policy.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 $(TEST_THAT_WRAPS): test-genhomedircon-nested
 test-genhomedircon-nested: regression/test_genhomedircon_nested.c ../src/genhomedircon.c ../src/libsemanage.a
@@ -209,11 +209,11 @@ test: test-check-ext-changes
 
 test: test-verify-kernel
 test-verify-kernel: regression/test_verify_kernel.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-verify-linked
 test-verify-linked: regression/test_verify_linked.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 test-check-ext-changes: regression/test_check_ext_changes.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
@@ -234,30 +234,30 @@ test-ro-store-policydb: regression/test_ro_store_policydb.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test-install-stale-disabled: regression/test_install_stale_disabled.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test-ro-store-clear: regression/test_ro_store_clear.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-ro-store-cil-cache
 test-ro-store-cil-cache: regression/test_ro_store_cil_cache.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-ro-store-commit-num
 test-ro-store-commit-num: regression/test_ro_store_commit_num.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-ro-store-records
 test-ro-store-records: regression/test_ro_store_records.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-ro-store-unreadable
 test-ro-store-unreadable: regression/test_ro_store_unreadable.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test: test-stale-linked
 test-stale-linked: regression/test_stale_linked.c ../src/libsemanage.a
-	$(CC) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(LDLIBS)
 
 test-genhomedircon-user-home: regression/test_genhomedircon_user_home.c ../src/genhomedircon.c ../src/libsemanage.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) -D_GNU_SOURCE -ffunction-sections -fdata-sections $(LDFLAGS) -Wl,--gc-sections -o $@ $< ../src/libsemanage.a -Wl,--wrap=getpwnam_r,--wrap=semanage_fcontext_iterate $(LDLIBS)
-- 
2.56.1

