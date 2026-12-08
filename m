Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737184;
	b=dng1wJzunR7ZiIhInj98FTK9Aark8VVIqzHuXAyBnFyrdohPdtHn3/jUFrLTaiS7l8HP
	 m4OOUwhknJua8ssd3gbVgZhN3w3qsfZv5jRVZ+nbzU79iUx+NgETEagPna1atSs8vBSIj
	 6U0M9Rg0PIz6wPaSszvcq8GmpDTYcxAXVKURG9d0K0w+B0DjntyxczaeR2WZb19QJFatK
	 vDUuNdNVcz93HU3KV9n1JD4Hzett4N7aqAEsc2Iys4CjJa7aT2ruzFJcLI5fXIJu3Iy+V
	 PChIhrBPDIvN7ZzVuKV7Ud9aQ9LupcFYpFOci8hqGdFNXG021HFFQdaDZh5UAvtrJ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737184;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=hNvFZQXjBOxBGPXP+q+PIGT3mvdAq/YotaOvftU73K4=;
	b=wysBQpRB53ZBwjlpVnjdgAfROeKzePvfDETT24xBlmE3EWvHE7Lw2R+VKojKIuJpEidz
	 s4RCeXoZYFrObnutcnqwavKsoidCS94l2d9wgiV7hyEdAGEVx97NybaYarkUr+xlf6Xma
	 z/sg01ey2EovMjqQJszdRO8XTbzk/KYDESlMFgHb08XuE5QS1FwAo034S5OEltxg8nzUy
	 /5A5O2s2Xwpk2VUhRYc8NvXKwHuyoe0G4JnfUOSj9rTJzRlNYn63P1NLQTKSx35EEGkfh
	 9t8ymXSOtJs4WmJcIFr1Z4IKH1rPpBcWTskaTGOziitL3AzGjJFRbxMlg7eOcn0VeAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asHNhePH;
	arc=none smtp.remote-ip=209.85.222.176
Received: from mail-qk1-f176.google.com (mail-qk1-f176.google.com [209.85.222.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9931606A32F
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 13:39:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9931606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=asHNhePH
Received: by mail-qk1-f176.google.com with SMTP id af79cd13be357-94ac21de8efso1954185a.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 05:39:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737183; x=1797341983; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hNvFZQXjBOxBGPXP+q+PIGT3mvdAq/YotaOvftU73K4=;
        b=asHNhePHIkRV0+4QPmn2PueSgrWvuH0lZOIW4awD5ndBBaN8ym/ncc1ZCOGF9HMIla
         2YgqwMp/Nb6J0AqolMZ16WtbKNeP0PE1GRfvyQR4HB1g4DryAH/XUJrB4V0PjGZHcCl/
         5mBfMjlHh2msHMJAbNfmJOsHDmsuRdWlyY9fD+7bl5PSRVK2ZUZmbtQgd1kzZ0NLdovZ
         rqP5Vba4DeJCqDLWHdbdOEu6mhKFmI3u1qbCR5bNvObxNdPSiIWxx6L2WAE0NM1vZsN6
         wQp0AN5TOJWh2oFgQS8frpJY4H8TwD/KZGhXHhs2TDnfe+GPMIhS2k7yXtdSG8drZm3B
         uRWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737183; x=1797341983;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hNvFZQXjBOxBGPXP+q+PIGT3mvdAq/YotaOvftU73K4=;
        b=JO/5KRjKZ9FxGhOcti8kwixas4iDkBPPbnRUF48Hhhne0Ea2vQsizxZLuD6prRru6K
         CuavzuvZtRB6bkfGHq+5wGuMem1ea+KLF7m3gNz2irp0/ghsr0N2rGsD5a5NpR/lyTUA
         jkDpmQcdpMy0/xkVLtBLbIQ4GIMBn310mR9FoiZ1xINx+N6wYiP6I3xxiQ+pyoBG3P9L
         T/OZxSR+HMdOYv1O4CdwTqtSheYWKVhhfEBq8ekSIEn+Vid8WS4ovDfya1rbgB3D+cIX
         7TE8lHZrHhCX3xy0cZBDwVZGVioqjHROvVodOQ/4s2HNWkKrUS7LfbkyNbw/LaRj3VZO
         qjBQ==
X-Gm-Message-State: APuU4Z82ToUm0vRTt3Z7653ahoS4sbYgu8DfbpJq7f0sT9DUEUzQVlgF
	Sn5jUFb/ogKXEOpEqQ1jjyetlQNDz2Kx9t0EKh5e5qXTVgoLBuxicaLKNnUvlGs1
X-Gm-Gg: AZFdTZdfqMsqkjM7scKiWQiVGwwLYq+PxPVDd/GRiPyD/jtOLvrelVkQB4kr1Ho4lGe
	eMmMuPEtqstjL910013QRItu+nAUavPlnYQsTpjnZAdqFcDD0apC1taIZygWngGBqXlpn6PpBHU
	g98xxE0z0qdqrlgWBM5VfvV5O+Qs9eTeNYfD2zuzgHNz+KpO0dNy+6qSlsyEIboVGaXLJ/mMgpC
	EUgkQLC4rJuy2f8iFVU7R5xqYrAlrfoYR7+yS1cS2n+onGjRT88WfBTEmLBHSb9f70kV8i2fWTN
	TW1LO1gPNl5o4SDmccMPbg5iYChIA5ZWMfonFFWtQxrjgXU0RKzqVWnCzhML4/FxjQn1SMAj1ou
	jkZx9PdkAPn8mGxYOV9rTyTu1dxUlnLFRljnUFOY8JwL+dFpK1Yc9lTQ4Ajfl0Du/IrWp6rkbPO
	GXxYsks1N0dtGpcUkKBuich6/ptgsoxWebT01KLUNqOEaBrHuuKoMsAQp1kbS4in2YJoETmR0QF
	bjZyLyxzSDtesu4HsHmNVGr78H2vGJcp56osjbV+wncaBygWZNCOYV9lRkj26TMvJE1weuP+ODU
	qNxFE0fRcBHUtQbznl3Gt/9hvAFdd5DvuOVTTEgnDHHlaUzYR5VQnF7Pj8Wi0qnYzPmwQmhRd/L
	yQ+osopQ6P1yNUlzvk/SPWON/6kPwUeLVAwyRViCu7pL3JIXFJQZmCNFZ4EvKYdQgwAIp6zcp9e
	p898yPeFSoaCSNSTpH8vK9FBNZe6Rit5I/OOIf0zZAD+SBFg==
X-Received: by 2002:a05:620a:1721:b0:949:c64a:82c8 with SMTP id af79cd13be357-94ab4615394mr426392385a.39.1796737182850;
        Tue, 08 Dec 2026 05:39:42 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f4787a8sm1190273485a.15.2026.12.08.05.39.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:39:42 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	vmojzis@redhat.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 4/7] libsepol: use the alias declaration predicate during expansion
Date: Tue,  8 Dec 2026 08:39:24 -0500
Message-ID: <20261208133927.5978-4-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
References: <20261208133927.5978-1-stephen.smalley.work@gmail.com>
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

