Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796663620;
	b=5tS8ku1a1tbU0c0dKQ8XOn51Q+tYUZbWt5/WfSLaFGVwdFo5xXCcwoDxhc9u1Zrjkssk
	 6Mdsbu6B1BzpF7OqQdL0TwKV4k+biZ1rfeGoXsgJYgEc4MKbZxzEOhQNUWNXeRKYdRJpq
	 J2v/96CwdedAW7Dvrz8Pi3HMAanPRfdpdt0HyK6edsG1mkCNNLgGxjLRKWt5tSytZDsgn
	 YctUDARwclgpDXMTP3/KNo/Oa/RliFmj8p2A2lOGf24qqfe3FHehZ2366u7b+hItHOfjE
	 cXpoB23vgYckfg0yCDbVQAdUcIy1dILLbhs/JIpviDHtqLWfQHF058t+aYUsVaOoTBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796663620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hNvFZQXjBOxBGPXP+q+PIGT3mvdAq/YotaOvftU73K4=;
	b=ALWVp9qUJgynmhxuw547datLRIMvVUB8kLejK9YfrDM1e1nN1ZQJ5xuIXfn9RF+csf1N
	 N2WR39dLyHiek/vCTkydM4BpODGhNqO2DliTuFgreNVxlbV/TUeRixrdlkbLsA8tyP5Dj
	 SgTqApt8IhC1YGgqTzS7+NQuVwvzUdLwvyKgfIik1HZOLP9xr6M0zr5Ja5XfAejmCvL8E
	 NLPWAMfUBLHOO3RUjTWh3df4/CRpF0Lnphl1AklSbciIRWCVpQi69qo+CZndRr4IeBery
	 D4QwnjWfdgvmtr5a/iDI41pN4ZxgVRXYJ4GADcxcQTiNG0Lvuz7Vt8uJFuGpACe7G/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PwsVPsfc;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7269606A32F
	for <selinux@vger.kernel.org>; Mon,  7 Dec 2026 17:13:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E7269606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PwsVPsfc
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94961bfe1a0so239676285a.3
        for <selinux@vger.kernel.org>; Mon, 07 Dec 2026 09:13:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796663619; x=1797268419; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNvFZQXjBOxBGPXP+q+PIGT3mvdAq/YotaOvftU73K4=;
        b=PwsVPsfcwi+H/CFiDkGv1DyS/3Lys3nIL4k3efmo4yaZ6BOpqwNgXKJXyAc5Ax8Hn4
         19UeHqljqZvtt0hw6nZNVOe1aaTvhgpSThBcxsJqgWMLMSr6N2IyqYwbO0+lqOKg3lDi
         FD+su1unmIKweufl80jb5g5HgqML7NIc6xb6HwWsX2rMQsRCvFdC55aFBc7JrJXuTVgQ
         Wdv3/wiD5U6j9qXotmDbhiOt29yb7tKRjUS3EQEzmhE2yQPO83YQHlQDmzxharTVlFY8
         ypHJK7K8fUGPPjMGrMVNn0gD7YY/YHJ4DiEKOUVw5O3GhG+cHYpWYRww9W/IRpVrEpsD
         nxWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796663619; x=1797268419;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNvFZQXjBOxBGPXP+q+PIGT3mvdAq/YotaOvftU73K4=;
        b=N/F1a5UsZz10tRoYI3QCyFuXfD4chsELokQP0yHRUr+y+1tpTTIgV8Eu1Y9RiI09ei
         +WSKcHeabcukhOUj7DIk3TQIp81F2/hRku2siDqkoKIvg1NeDra1GW1LghFowaJxJge+
         pnNbACpikUY/6rYnkqL/WiBYC/THfGDu4JtRIZhFbGZe+1hkaMfu6dZ3ZlVpZae0rTPR
         4aJqDZs+o1cSxQJhwdsxW8+lNohXADBfsaF+ril4pJsBB1la60azapdQltAy4XFZgEuF
         avu02GkOYh3ajfWtIz66V5WIaxJr6MNvs+MqTjh0lV+++X5O1zQHy8reJflOq4hFn1IV
         t1vw==
X-Gm-Message-State: APuU4Z8YV/TCcGrdaUCxRoADpd44D/x5Qk4BSpZg2REukw6TyR33H+AA
	BNjGYf1BJNDOvTdidXz28lf2hBNjuX2GuzpT6rbF7R72ngu4l63cLaRyStizhNWG
X-Gm-Gg: AZFdTZesiBjufyMrAZRAT8aP16mJtpw6rDmtXuSrR34HOFxp34d0thIAWdw5VKk/q45
	GD669Il1dT0Gl45U7lrfeDOJXzzPJ7yl/JDKUUuOp8xmjEGu3LyQB7gxiY1BzKZ8qzgHiHNgPqI
	QsyYRcMD5cpmKLBz867QotpNfPm47ok+zVKbseICQIjEs5mTRk7D+7JzM9BUh6BGvUiLMDhl3wR
	l500MJ2AYvx3ILEAPq3cyY7i1uOaI+c7gLcjjFsha08RB1YJrV8w0Fcw0kUIcLW9kecOw6WF7Uj
	uiIncs3fF3W+TXmg6k3nfxJLDwsejvGj2WtsYYTVmDmpTPfMYYc8H3g2IML/Drn7KoujpkD7dxE
	22nCLcZm1oUDn/Zq6g/L4jlFs4SCD6RgvthZP/p3yLIwSxwchxDlsAl1ZD22tjF3cpADbVEcsLO
	w5mai+QuczBKINbDU8q6wfrBTZ/dwmxGqofKZZsfYhxjkVuDe0wMOlcxwb8tWYQ0gnh/rnsPeb6
	M/kTopm9VBWPsm7+meTpeG5BOKMgmbWyPsMHSbFNFUQh3leQW3M3MhxF4Apo0WgnU/4mbkr7E9N
	h/0VYRPNusXcXuQagHsvFabAphPe6iB88c5fqzPCzdQeRPuATujjFTFyO9GnG14XtXBKwZjq3tw
	XaXLDNiat8dHBRutbvOGGL2HUnWAvbsGQiv71VSWicSaciaE5Z31XI4G2/DdPC9ItF4J3huztHG
	pk1eb+op+pwdDooJHt8iZDuamaF2eMpWypMEZwhFxPD/UQoA==
X-Received: by 2002:a05:620a:472b:b0:949:78dc:f90c with SMTP id af79cd13be357-94a82ddc06fmr1543238285a.60.1796663618788;
        Mon, 07 Dec 2026 09:13:38 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4a379asm980839085a.19.2026.12.07.09.13.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 09:13:38 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 4/4] libsepol: use the alias declaration predicate during expansion
Date: Mon,  7 Dec 2026 12:13:14 -0500
Message-ID: <20261207171314.9853-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261207171314.9853-1-stephen.smalley.work@gmail.com>
References: <20261207171314.9853-1-stephen.smalley.work@gmail.com>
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

The predicate now checks the declaring block for both forms of alias.
Do not override its result with a lookup of the primary type.

Reference: ANT-2026-9T48X7VT
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsepol/src/expand.c | 28 +++-------------------------
 1 file changed, 3 insertions(+), 25 deletions(-)

diff --git a/libsepol/src/expand.c b/libsepol/src/expand.c
index 0d76794c..d2130e72 100644
--- a/libsepol/src/expand.c
+++ b/libsepol/src/expand.c
@@ -746,9 +746,7 @@ static int alias_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 	char *id, *new_id;
 	type_datum_t *alias, *new_alias;
 	expand_state_t *state;
-	const scope_datum_t *scope;
-	const avrule_decl_t *decl;
-	uint32_t prival, decl_id, i;
+	uint32_t prival;
 
 	id = (char *)key;
 	alias = (type_datum_t *)datum;
@@ -774,28 +772,8 @@ static int alias_copy_callback(hashtab_key_t key, hashtab_datum_t datum,
 		return 0;
 	}
 
-	if (!is_id_enabled(id, state->base, SYM_TYPES)) {
-		/* The block declaring the alias has to be enabled as well. It
-		 * records the alias under the value of the primary, which is
-		 * not where is_id_enabled() looks for an alias that has a
-		 * value of its own, so search the declaring blocks here. */
-		scope = hashtab_search(state->base->p_types_scope.table, id);
-		if (alias->flavor != TYPE_ALIAS || !scope ||
-		    scope->scope != SCOPE_DECL)
-			return 0;
-		for (i = 0; i < scope->decl_ids_len; i++) {
-			decl_id = scope->decl_ids[i];
-			decl = state->base->decl_val_to_struct[decl_id - 1];
-			if (decl && decl->enabled &&
-			    ebitmap_get_bit(&decl->declared.p_types_scope,
-					    prival - 1))
-				break;
-		}
-		if (i == scope->decl_ids_len) {
-			/* identifier's scope is not enabled */
-			return 0;
-		}
-	}
+	if (!is_id_enabled(id, state->base, SYM_TYPES))
+		return 0;
 
 	if (state->typemap[prival - 1] == 0) {
 		/* The primary is another alias that has yet to be copied.
-- 
2.56.1

