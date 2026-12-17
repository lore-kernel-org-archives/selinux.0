Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522230;
	b=zS9WgoBMHauZKNbWXOuZqz9aNr5p4Ljv6opifEMna4TRXs1fSVpah8GKyK7VpzL4i1SZ
	 HVbJ7I5S8mfJKDlt1f3L1tgep/wj9bhxzcpWAzxr59JrkKhnj5kUuqzNpfKsK+Q8mLhdZ
	 lMxG8pqTRtOIszwnNrvv8mGUg7hVhSxGA/YFaQuQny+EsekBvwqBeLhWWaQRM3nR53APF
	 +oMsEl6xrS2uc5LTEprOWBc+NwR/9fVrKlks/ZdCw3e57ILSUsK2sxwE0oQM+MoYmssMM
	 BvrqDI8HHNNRvCPBEd6of2e245ap1L7PsJ/BT241EDfVWGCKFQqxuB/G1D3x9nem7Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522230;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=27bnA4e84F35DzXVmZy6lpHBJj+kFba4e+QAO12zFR4=;
	b=IYw50Nz7xv8WdEbuwl6CAVvlXx+m7c7O+GKtnu+vPsvLpCPjylZwizo+MtFcspx+LJs7
	 8Nhr8+b7iovDQ2IrKkV8OYdlWyp6xcuRcSkVTO6EkIzejlHx3qXFvXdLQhrTyfv+3jDih
	 RODgFQ2dWu6Y6WiMqFyPFVHedx24FmpblC/TTVTUJFIv2BiqKhDpEr/9n++5BSz3oxn9A
	 kLcNV2T9cBWPFBWrcveRdzs3c9SHLABC/SnF9UKzPFHgUkZGekEqzIDVnOYSM2sOJINc0
	 qvaloCRIIp28b7ss5e955sJsx9RB49Jbq6Z/cexCQnKPcqr59QdX2hA2ovCGs/MBIjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3fErCex;
	arc=none smtp.remote-ip=209.85.160.169
Received: from mail-qt1-f169.google.com (mail-qt1-f169.google.com [209.85.160.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29693606A32D
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:43:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29693606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i3fErCex
Received: by mail-qt1-f169.google.com with SMTP id d75a77b69052e-5364d86f7f0so12422301cf.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:43:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522229; x=1798127029; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=27bnA4e84F35DzXVmZy6lpHBJj+kFba4e+QAO12zFR4=;
        b=i3fErCexOqba3xRqFydUfClAwPi3E1VkzN23aDddS297adMpxgWfWVEasX8L/SDCCB
         v+YNrPmAA9h8zThLVRiD1Ey59mCpYk/cr0ZNkPRTGi6tgJPufq5j3ztW+eFhc5qH/IDM
         euv9h0wR1kHzYbPeBWOVyzKicKhzerMjJhlWWw6OG/0QUztFnESHPo32EbmVWj6xjXz1
         XuPB9R90vz0E/a3e83UIFlE3IsCOE14DWkL+sw/LiwKaa+lPdyGc51xxIHSPRfRvoKdk
         50ivL4LYkGQ18bzaK3MfMpvozrU2fWgIMwviNGYApoIqORt+BO+pyIeG3xbv8LoMFvpB
         kqIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522229; x=1798127029;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=27bnA4e84F35DzXVmZy6lpHBJj+kFba4e+QAO12zFR4=;
        b=YhvtZbHYvDdd0ImWMlZQCNujh200mwMFZH+cRMTyGLeeIq+dwM6J3ChV5m7hcCdGhg
         BmOu6SZ8WuhhzlBhm4tqIoQtGBCYG8d5Cc0PiamsNIDpteXhsgolnM4o87qdkWBGbkK3
         HTaPigtb4+php72wFwO5ApmTd9IS/0eDItXrYAlRTlhxbpMlkF0I22l9noO64AVxW6/y
         Ab9LTmMavzEPnIkcC8cKNXAUhUv7H9JHtUvDsCZeIW1xyDl1/kI0KeaWmO8lGO4kgsqN
         Lit3HCBc3glw6DnWvolUzH315MPU6Rz8ySsmZvrpm2vlSXvIO0dokzGR8//obW+vyxjO
         CvqQ==
X-Gm-Message-State: AB4q+uE8SCuD7dVHvak+ud9HFfEUumYrnRXfNm/2aFrzAyY2SrDT7Rud
	AMd8c5FxdadNnyD7UE5FXNEIa64Hm9KjyNMSTSPFSQdhdiCAIKmM04AJlWrVUJJv
X-Gm-Gg: AZFdTZct+WTNU5sbGzaAYG9e49vzAczZEsCkv9v40103XGkCBGh5o8SpFPOJtPrBtLT
	oxbBte98cp7LZkGgj3Q9REYZJRnpUTQPBKCbe2vVmyxmlwE4wjrTSJ9EKmAmnZzKRw83jYuxvYl
	b8TzCInNlp03ptmbAuL4rBSaMhJfYTAu8e6OCHaXkOkY7JOoevag/OHHtooqEjn2ls6NDBXKKlv
	l0HsFgTK4fND7wZ1qSMQX/udx9I4tEole3u5gr/izC3K+eX3AvzuI96bg/UBLa3IzrS7d1kU+aB
	omF1GgL3A6GLnt3zf0hctWSsED0UjxC7FwH2kfQOhQUATca75ToVO+HCnsojH+/v9pQd5lfBKjT
	Zna/G44VYte9rqLtorRKXiiFv97I/rxMgK3e9Ife7Z7fenb2m2HjAqtQ6TSMJlrKIUcwzgVDWIM
	HbUf6rr1Tjc/4p2dmfX7WzqG63mMc0CV2noErgADx1Zuzv0THMEPLzoFSvof6baRw65/DRjsIz8
	7/mboahbsdx4+RzrBUr9zD+SqOH6S+B4bcmacBUrBpFhFGPnTGexU8jNKXYTS2wxbHSpMCdAhgK
	VSjqQEUyDZtK6f+aala2jkH7odYD6oVPIAgh/OROJv4rPPcjnk3WhN5kUqNNx89sk/De/PleIkz
	/WeavGtmDt8/JobGeRikUVp0ZWs7D3iobzhKZvoq/iI/BlENP2jIbuQa+s/vWraFV78tkZnICXT
	IV+DHdzi4dtMU2+bVziFZ5JkifB1D+rRUYmdMa6Umay+AKjXu3PuM4vYHhJvzrFnjVgXYk
X-Received: by 2002:a05:622a:44c:b0:560:34f9:fc5e with SMTP id d75a77b69052e-56050a37536mr37326181cf.43.1797522229128;
        Thu, 17 Dec 2026 07:43:49 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm47877451cf.1.2026.12.17.07.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:43:48 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 3/5] libsemanage: validate login mappings when users are modified
Date: Thu, 17 Dec 2026 10:43:12 -0500
Message-ID: <20261217154314.1621921-3-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261217154314.1621921-1-stephen.smalley.work@gmail.com>
References: <20261217154314.1621921-1-stephen.smalley.work@gmail.com>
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

