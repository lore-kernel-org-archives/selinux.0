Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826392;
	b=TjYY8Itv00vS7gJlzdNxTMtOAooIDYWjFJdzupueaHumbkZ6ugBJSfikfPn4vKoA4dT6
	 oH0frcK0/FAl6EHf6IgyUql5uVWKUm1eBM57g/tsRL7OfITc/Zn1RidYd8BDCMvTLv5qR
	 8FI+f6+uFnQEEjzkrFJylicloTTVW3LwuIv+wANcb5uVMgNKHeUFlyoMCMFjo35teVyD4
	 UBt9N7cGFYGYMGRSi2DyTC/tyzASnIc7SA4r4jfxBv6d9jQ1fNJmvTCGW9pddK8bFw9dd
	 tqk820CQmag7bP2DasYnkZRxxeocjmYMQHQbuxIduVyeWyzUr0YQkQfGK2xPl9WroQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Rr0jjEuU9jVnsKpXl7pFnzqxAW7SePJG1HOmEiNQXFE=;
	b=ZR0mu5FH6/BmJy5MS82Gn8YAdWcXhokbqdp3mm7Ey9ixO9060cvHTu2WNdUw76vfxn9o
	 uApXVxaadM8jaPQB1/WGEeYBOZ3akX0WgexslBOt5cQVyt28mt3xYAoWkKYsXS4bU56q/
	 AVz5Gu7CnRg/j/BuXGF6x5JawFMOn13Tm5z8sS5C26qTXsUV7VBffpuU1/dwVG9pntYKg
	 tbM1ZmdJ73rw3AKm3OkQFf+r+KcF/T7My1VmpTDZeiD9oiPJ90bYiNdPTTmghKLn4rqhp
	 2xioz3nNzTCSq5dmtNUClr+lZRv7nv/FZNHWN4d81F/xv/VmuUZxcASGOwuUc+WMy3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZ2XSTOo;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96131606A31D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96131606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kZ2XSTOo
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-9495f083657so115804785a.0
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826390; x=1797431190; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rr0jjEuU9jVnsKpXl7pFnzqxAW7SePJG1HOmEiNQXFE=;
        b=kZ2XSTOo4HxSfYhCBf0UIhOh4tpVPWVeNKpjVw+6K4j5wG8RJ2MEN6A7Wv5Pf8gXId
         XsYTLLbarzI3POTjoIA2Tbt2aiTLDt9NQHj0VTagjf+TiMv7/aQyyr0/AtSU6jdCLE7s
         X9bAHR3qfrJzcQdpGBCqPoqbRzOFZTjFCkxhqiCbHDOzexbLHHdbhCyphsqxJAtWwGsY
         Cyt6CEGIhx8X7BPK1OW6h18koMYh4/8uWBcF2ydyZCUJWSwt/lg7S9KHfL3a5QAzPslW
         s4Q8YT55VkMNTwV3AlLiAbYYnwJGwAsgSLePghniDfKoz1vBc8Lbj1eZytEAWr3pxE8z
         LWyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826390; x=1797431190;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Rr0jjEuU9jVnsKpXl7pFnzqxAW7SePJG1HOmEiNQXFE=;
        b=yEXcXcs/k5QLlxyViPVEnCyNeyvjpeFnavQX6t/oMmdYSROKeotaxjcQ+4gR4WzqxX
         oUHEGnywEgqTjkUEOlyCtT6d5RCoq6rfv2+0lvvn3aQZ7E/o1P0DE7Lg8lpkdTDqSMpx
         QqxLBkQZ3qvo+/S0ep3DA1BAREvx0ydh+ZXwUR69ItcoHf1wW8xnGIcyrkk2qSzsxD7Q
         8oXQyAMcJOwEpDvZM0n+d7l/rqXay+roPyG5LDJN8vqizLTXBieWm3rJ7aufAR9uL2f9
         Yw+C2NB4mtA005ev7toMWzN73F9ro5IDpMHtdQlGjJEVW37FpdLLiQCDKY1h1LZuq8sq
         3VGA==
X-Gm-Message-State: APuU4Z/YJEJdv8osdBeanNa0gVdbUSN1+zO7MpACm9+QvLqSF0siZkNm
	huRgClYpq/EoHh1F/8CS8kb3z1N1wSeHF0IhcmaMBfW9wAc5dRI5SkLf+oTf+1Jm
X-Gm-Gg: AZFdTZcGIlLaDfMQO6KOlWaSPbvLa4/VaRWN75s+vn/7ZtWC8+zrgbEHjpkbkhJJ9oB
	y1cmuSVVTuaPquZlBETJu++fntraH5H4kjdBtajKeIzjMVBZ0cKCjeSlMEZaVv6Lbuyy/FvMpNb
	gsqDb2OmTyQwrAosWa7NpW6yUl6ERxOVb6uQlREXJknHwjLOrkERWDldVoSVxdy/+zJpcH6IVet
	exxNa6MPTo2fRuRZokulNVG8m7nUG9mbW2JhkOowyQoOYXcbg0Fi0+pUHM28teltLUxXJ0gtoHo
	6+Dqbj/rHaTw3/GgRk8JU8zS/pp/0nwuy/IfvOgtwCgKb85VNIdOyzVOO3DATR/Sfv/Om2xiavb
	1pTa4h2QlwBlQvtbm/zPlTXkrSuMwLsTfrA/ZSm6RUverRMea6aFrwn/32OdYOCAjNM0kw5IJT8
	VHUtEh9er+/5ff8TvN4Tz7JgMDTq+li8b2D1IrhTvNrKAT6oR4SfDqTBobmvRlXh+44YjvBfouR
	hW3noRMIrN/qXXVggVRcv6tIkR4pLYzBi0yZVQIa41hUIfD77vU87jn1ZUsYu1luXXobzMlU7j+
	vhf2qMUNETII2HllGd6qA44T+U2Ok3C+vhUufZmkGTN9imeZ/NZQIu+JfTSshKxS73s4WEq7gtG
	mViq1UqtEONaAy4CtJK100GTlLYdG805b524SaTHwA67gIVBtPwyrCJZkWQMIT4vzWQ9A9GFB+h
	qEB9QdFiSwbn9dQI9LsV/73RWfIE0bbsmp147A1VI44oOUEw==
X-Received: by 2002:a05:620a:2301:10b0:94a:4246:d608 with SMTP id af79cd13be357-94ac2d28663mr341895585a.15.1796826390463;
        Wed, 09 Dec 2026 06:26:30 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:30 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 08/13] libselinux: accept logins/<user> entries without a range in getseuser() instead of silently falling back to seusers
Date: Wed,  9 Dec 2026 09:26:06 -0500
Message-ID: <20261209142611.127630-8-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
References: <20261209142611.127630-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-SY2PVETF
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/seusers.c | 29 ++++++++++++++++++-----------
 1 file changed, 18 insertions(+), 11 deletions(-)

diff --git a/libselinux/src/seusers.c b/libselinux/src/seusers.c
index df9385eb..8b7426fb 100644
--- a/libselinux/src/seusers.c
+++ b/libselinux/src/seusers.c
@@ -337,23 +337,30 @@ int getseuser(const char *username, const char *service, char **r_seuser,
 		goto err;
 
 	seuser++;
+	len = strlen(seuser);
+	if (len && seuser[len - 1] == '\n')
+		seuser[len - 1] = 0;
+
+	/* The range is optional: service:seuser[:range]. */
 	level = strchr(seuser, ':');
-	if (!level)
+	if (level) {
+		*level = 0;
+		level++;
+	}
+	if (!*seuser)
 		goto err;
-	*level = 0;
-	level++;
 	*r_seuser = strdup(seuser);
 	if (!*r_seuser)
 		goto err;
 
-	len = strlen(level);
-	if (len && level[len - 1] == '\n')
-		level[len - 1] = 0;
-
-	*r_level = strdup(level);
-	if (!*r_level) {
-		free(*r_seuser);
-		goto err;
+	if (level) {
+		*r_level = strdup(level);
+		if (!*r_level) {
+			free(*r_seuser);
+			goto err;
+		}
+	} else {
+		*r_level = NULL;
 	}
 	ret = 0;
 
-- 
2.56.1

