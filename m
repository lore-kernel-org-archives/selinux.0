Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797531717;
	b=XbbQ9VtCJpEhx1+0FMEcRuUhKswDjUkNzzzxb/Iv4XL3luYWxinY/Jh+JYfmRQElOJ7S
	 mEbuWtPoqayflXLHDykEal1BlVeP8QQpe2CiVTW6vj9bOBpe1zH7k2aSwHBtixHTox6n+
	 93vIGsNe+fSeHDs6W757MmpS0cPDvFhCJQHWtUA7LKnDeRbjn0+pv+XmpETxa5b4J0Dxt
	 o2okxgk/O2jE7Q+RuFtTXVLd//B6rfrZYPox9bvpLvnl8UiAMfDnDNSTiQwVG4fs//Vx9
	 DlPqDyEr8tunXn0g5K/c/wiJTp9OgmAOFuN2rEZ92RImiy7mA60gy5ETfRyE3RhQOGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797531717;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=27bnA4e84F35DzXVmZy6lpHBJj+kFba4e+QAO12zFR4=;
	b=Yweo1xrQGkjIKAnCIzWU8enRwYLIBEkdGvEVvrOUeIEjmZFlvVvkB6IR4d5fckypom8B
	 noJv0LGUmp7jG4UaCVgI+u3HLMkLKUnZ8a+kroiawM29n49SHz086Y6wuIyJfJf9egb5w
	 P+9gDbTlFYS1Y8Jpu3Y2aU4MJpUyZeoHFzsAn8XG0wrhYnwqc3S3qArV37tv0REXYESd5
	 qYvMs+4zweFTE4fUI2+U6p8tt9rPGbhCLMGsqkghZMOy2sS4ThxMGx2sLh35FccLi92X3
	 o1lkT8i0JixNiLGHv37MJqAAColFRYBphifkvvGpUCT9ffE1a6wJSz0aSGRGRdb/dDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OClcfMOo;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C5B5606A68C
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 18:21:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C5B5606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OClcfMOo
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-923f3cc84f5so6903736d6.2
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 10:21:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797531716; x=1798136516; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=27bnA4e84F35DzXVmZy6lpHBJj+kFba4e+QAO12zFR4=;
        b=OClcfMOobo91EpisJcAZ8yqYP7bN85P37Paku0QPOpTPKIgadp09M+IB8A/J6WZVSz
         /B/5n9RReDpNNPLd+mCPoBsVH5ZcEz6QcrPl2GChwLH5Tbgigc6IzBdyiPmuhrK2P/Uz
         2KCmYqTY8cffLa2qFgIhmRGABEQjEHk/cO6y1txBq3OzlDaX0orp5qZQj6Q5ViP3HkCO
         cZ8Gu1JyvC5f6kF/VC03s2cMZG7INOlmVQ3EDnbjwtK59HMnXfOzg1xC1AEJw66cylfa
         7bsYjgByDKl/d3LHtzpo385LH59X5G38lVtGilGCm5FrvZLpXXO3eoPEUBSt8NV8g3CE
         KMig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797531716; x=1798136516;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=27bnA4e84F35DzXVmZy6lpHBJj+kFba4e+QAO12zFR4=;
        b=OcwpStOp6SsIehzH/xp/QkvQ1tfZUNqNx4+gvy9tl6TKplwzdHVzbfgjiguVXQgD+Z
         vX/WhptCbA6JCNBLzz5Nly96x0W4TPJCQQRb4vTTuwAdkladExGSaYPUclGCYLGtxpIY
         hrnB+EQXIZ9z1pouGXkpHfNSEHJ6rlI6TDNV+8jy82fL/1wistMJL875ZstNp2qFfQBR
         Pulj/GkosKiARibuDWLTZGlhtSoMUEzPUnU2R9NFrq6XC+HLhfP2QhLa2ZHg7WVBQsTW
         Efr6KRVhzyicL/JzrdU4Zx3axTUAW1SV8+e33Zdd3rJMx7OhkN/Nv9bWSrDFyl8BdZlV
         Z+5g==
X-Gm-Message-State: AB4q+uHg8KQ7Ptx3/QlXamuE8t42Xq5IKx0Z/yaU6SeQmYXv9M9cHFBg
	LWuAOK1zvyhHxPJUUYf1Gt0cZ78kjy2R2bkIsIv7sv82wsSAcYAQZailAqWDhOLM
X-Gm-Gg: AZFdTZcBBAUWaSeNNn5mobTn8YHNB1Q/sEOJ19Y0y1LODNaEQPJlUXvCBn+G4C8Exlt
	4X1npQ3hLJHlVJ6GsmryrR9dinD7RN2Dh8O39SPelUU3GNwahIyLGs2wMNnqs5IGfVO45O7brFU
	RvQrkw1Bma9hHphb7c+n9Ue/Wb55Der78YqMLcySLXogeijVrHh4VbN2ZvUkcsyG5q2prBxtif5
	FGSoW3OF1A9xQVpDl504oILlJeqMbGe9paELUilQb+o2GPLISxaSemS3RDHdG+YcumN1tnWYCtz
	h5FuboPQSzl8V30EOnPwOYlkSNhDY4Rpj7U6dDjmJ8azqfjYSS37Slg7RCOeuv0Cb0GK4JWjNMF
	h+S8gY4j8ZOAhffWzlpebDxmyN5c/otr2UyF0Y1yJE6UUcvc8AT5KX0UkhtQSgOp8+CtdmL3++N
	rjgbS1GCZ8RWgTM8MrW4oqdVr+YuKOQ56BxT51kvjKWCoTRMrUXiDuyfpnGkF0F9syFnxsgVE/p
	oO1S/8O2oNiwXSAj5mASIzX5f5Tf7KwrFhmzDV/TgiGzZLN/Rf/gge5q5Jb0kj2BzO27msRDGsd
	BP8mkO9B3hUXWsxki3zrV8M6G4f+RXRv4Tzfrf2eimDgc7gmMu/ZZBK//nhC+9h4jPGHKHS9bcG
	3BIO6ZGcemN+F9elK4nLAMd75cFOcTesw9idKg8FKXuGJPaCL7m1mUSPb1QgjF6d167E8okk5RW
	iyXQgEf7Qag4HQFaMH3xlhxUhOWlAGIIvRh3xL0IA8xE6zhcSkJT5H+yErDlRrqtsfjvzE
X-Received: by 2002:ad4:5c67:0:b0:924:3d1d:7da0 with SMTP id 6a1803df08f44-9245336fddamr55888466d6.28.1797531716470;
        Thu, 17 Dec 2026 10:21:56 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357d172asm50219766d6.7.2026.12.17.10.21.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 10:21:56 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 3/6] libsemanage: validate login mappings when users are modified
Date: Thu, 17 Dec 2026 13:21:33 -0500
Message-ID: <20261217182136.1937105-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
References: <20261217182136.1937105-1-stephen.smalley.work@gmail.com>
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

semanage_direct_commit() only validates the local login mappings if it
rebuilds the policy or if a mapping was modified. A mapping also becomes
invalid if the range of its user is reduced below the range of the mapping:

  # semanage user -a -R user_r -r s0-s0:c0 probe_u
  # semanage login -a -s probe_u -r s0-s0:c0 probe
  # semanage user -m -r s0 probe_u

The last command succeeds, and the next commit that rebuilds the policy,
such as the installation of an unrelated module, fails.

Before commit 8702a865e08b, any modified local component other than file
contexts led to the validation. Do it again when users were modified.

On a store that already has such a mapping, modifying users now fails
until the mapping or its user is corrected, as a rebuild already does.

Fixes: 8702a865e08b ("libsemanage: Save linked policy, skip re-link when possible")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/direct_api.c                     | 12 +++++++-----
 libsemanage/tests/regression/test_pending_user.c |  4 +---
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/libsemanage/src/direct_api.c b/libsemanage/src/direct_api.c
index 9d908e3c16bb..5200c7942495 100644
--- a/libsemanage/src/direct_api.c
+++ b/libsemanage/src/direct_api.c
@@ -1395,8 +1395,8 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 
 	int do_rebuild, do_write_kernel, do_install;
 	int fcontexts_modified, ports_modified, seusers_modified,
-		disable_dontaudit, preserve_tunables, ibpkeys_modified,
-		ibendports_modified;
+		users_modified, disable_dontaudit, preserve_tunables,
+		ibpkeys_modified, ibendports_modified;
 	dbase_config_t *users = semanage_user_dbase_local(sh);
 	dbase_config_t *users_base = semanage_user_base_dbase_local(sh);
 	dbase_config_t *pusers = semanage_user_dbase_policy(sh);
@@ -1425,11 +1425,12 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 	ibendports_modified =
 		ibendports->dtable->is_modified(ibendports->dbase);
 	seusers_modified = seusers->dtable->is_modified(seusers->dbase);
+	users_modified = users->dtable->is_modified(users->dbase);
 	fcontexts_modified = fcontexts->dtable->is_modified(fcontexts->dbase);
 
 	/* Before we do anything else, flush the join to its component parts.
 	 * This *does not* flush to disk automatically */
-	if (users->dtable->is_modified(users->dbase)) {
+	if (users_modified) {
 		retval = users->dtable->flush(sh, users->dbase);
 		if (retval < 0)
 			goto cleanup;
@@ -1786,8 +1787,9 @@ static int semanage_direct_commit(semanage_handle_t *sh)
 			goto cleanup;
 	}
 
-	/* Validate local seusers against policy */
-	if (do_rebuild || seusers_modified) {
+	/* Validate local seusers against policy. A mapping can also become
+	 * invalid because its user was modified. */
+	if (do_rebuild || seusers_modified || users_modified) {
 		retval = semanage_seuser_validate_local(sh, out);
 		if (retval < 0)
 			goto cleanup;
diff --git a/libsemanage/tests/regression/test_pending_user.c b/libsemanage/tests/regression/test_pending_user.c
index bb341a8d1dc6..8ac902f02214 100644
--- a/libsemanage/tests/regression/test_pending_user.c
+++ b/libsemanage/tests/regression/test_pending_user.c
@@ -182,10 +182,8 @@ static void test_commit(void)
 	end(sh);
 	check_login("third", "first_u", "s0-s0:c0");
 
-	/* A range that the modified user no longer allows. Only a rebuild
-	 * validates mappings that did not change. */
+	/* A range that the modified user no longer allows */
 	sh = begin();
-	semanage_set_rebuild(sh, 1);
 	set_user(sh, "first_u", "s0", 1);
 	assert(semanage_commit(sh) < 0);
 	end(sh);
-- 
2.56.1

