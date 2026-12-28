Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798492091;
	b=GixvvG4P6tvFGLfl0jmCJsAuOW8mj29bd+SJw1XPPds5saYq/nZKdFlV3z6biqljyqKY
	 mhsEEhrzPcMtmb8sJK9PAgNRVFCojnKplj+pmeGi2rxnjxcR6fZh4OfUKHlYIvjKha0l4
	 guyZaC5Xg7t7U2NunL2/OQs2uxUJkIeg/ZhGyPGbyDFJHCyToR4e+7WjRy3E84SJ/U42A
	 Ni1tf8rRkbgukIXRK2nbunlsDqFPImOJ+n44ppClTbzLWRyM4WcPJeSGnw6r6X9PGkuwI
	 B33zpsiyThU+91vzbXr4UFHi6yVE+IRWt8k9sORj9OTQgmdTjbRDBxqMATwfCywE7bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798492091;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VgMhmMmK3Oaya9HMRpt1Pnu5Pn4igxApV+hB52ftZUk=;
	b=SoGDg0BKfTooTXi4wSQaAni8MJteAmu7JA8WrJE2GhTiHc9u6Lat89FY6E1082aafEmJ
	 ojU0ddxQaWwQ5zw5PpZOX04YFq1qKLGr7W+B/N3htO/uXJ7bjPt5DGl9ZnrGj8Wvy021+
	 apTHS/JOQTRJ7Y3byi32PGd8GFPqn9WHz3zFvz8UOt7b0tcrXswj9Q0rnpr1uUSp2vxQJ
	 r51XuxuuzTc/cIVq68t0PyT6VvXkaaH7755dtBEyaAZ2BgXnIDKoBLaJaogh6P5BOb4KU
	 1nZdg0B5cZhTL+vxosHtJ154Eg7vMhDkOjovB8zKtsepWMTE3XIFKTqlbYR1mp0YB2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXz+uCom;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9849F606A686
	for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 21:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9849F606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xXz+uCom
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-954596b8e8cso609913185a.0
        for <selinux@vger.kernel.org>; Mon, 28 Dec 2026 13:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798492091; x=1799096891; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VgMhmMmK3Oaya9HMRpt1Pnu5Pn4igxApV+hB52ftZUk=;
        b=xXz+uComr/rdqYObVKkeV9vgOCrGeEjs+NEj+kIgVrZBYDKtbQ25km6S2ti0YYXbzw
         hflalV5EPzh5QfNj68LjECgmSj/TMHYXGKm1TYG5sVBDfBW5uwDrraTXTo04UaI3FKFZ
         o7JmvYsUzYSICLHGpdyAwz3VizPNVR/7yHHYmfunOeanx330/j2C10LSeaPCrqlPE38n
         9A2BCInzYFpIO9mQB95ARJq212JOM24qBYJCFXpnef/n4a1X0/7c5ylsrWvn+bmRbfOl
         n3ahxiUkoF6dvnwX0aKOVcSwwJIdelynxDec/s7P2vq51huVrWUBwArtr7OzhJj94tEZ
         CBrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798492091; x=1799096891;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VgMhmMmK3Oaya9HMRpt1Pnu5Pn4igxApV+hB52ftZUk=;
        b=arTZdhbJ8ICqgOhCfhU+bxj67jPIoU/m4dq4rCAGHq52ERD/BXLb59zMe4xvgNyY4p
         k+zQ+GPss/AMe7Z8ryDjoaVAZW7datO++JBbQDIVoz3Xd1HtXSGCMQHVOzWPkKxfgFsq
         0MMy5suO6JIXNrYlNnJH3FG8GV5/axOzvsCMJACmcYKNvSN3Ewqft3rG5U99VbrOP6Zl
         OXs4O0sjl537N1bReKNjzGT42xRJSlp5N+0Kv14/h7D/XtZI7zcD2cDtoSwciE4/j9tM
         Rx6H0Yb0p71UYbJEaSHrgUqDGSVVagQy+owI7JB3pwBHzDT0zJry0eNlybCD0onlLTQu
         F3zg==
X-Gm-Message-State: AB4q+uFqOIgXHEpd4cctXFqbK1RW4DwfnV+clLjkM9vnqJlq6e2CCv+o
	kFxI44rx958SHg75k6Z5Zg4oO6ljKiIp075vuTvsynND8VRvhHBOE8TijjXcP1wg
X-Gm-Gg: AZFdTZeS95545MlMxS6DAGL8aeKWLx4Kl3vHw5/kNEBc7cyuUJqBON1Fh3bIhCVyRHk
	5UtenCdc+1TeAKY6wryt7+q0qEeWJCdY7gtFSzLXGTQ8WgPehlr8U+d22umybwl2yhTkcHlP3nd
	Fx8dKBW2HmH1y1SY4yhWNAQMH9DfkaBIhuSCluZPpCF/U3WkB0wWdEiV7QM/T0SuP3QHGuBVIOS
	keHlKBNt/iqqWYyL+jCzkulX1DaliAm3JcwxEaUadQApVQFYYAZ0sFWw5kkzjqJAAgvNecdNWaP
	ABlTwvVlcQJ1fQfW/bfEMSdSqku89CER6/8+DcKqtolkFEkIRPbWi71FRsAWnd96KrKW/mqfE+6
	5AWtnCZZsnrP2vF/+0ZSyeuHVgNNMOFM/Kbacni0IZsWT+NEoPJfQ/0AMeyI5YqmtdjAYODg1FW
	0apSKifojL2CmgnQBg/SV3xpZNdEag/SVc+tTJJmgojwMTzb3XXiavuahM1DO295iqJuXrktFT3
	wY+3/g45VX7+9t93ajD4i3zjgQDc+M8pnOHUuqx7UgxtkA6wer7Ge+aZlRY8GV0ImbEpj0wpmyr
	raDl4ivxEZvYgOmnIuAfszk/YiiB4xuBRKMiVBl3mhnL/TQEIG2nwNxIt8xa88ESqGopMgUOoDU
	0rXpiBoppSXcjjJw2X5KwhydWHlsSLvNUiSYPK4hmHRQvPDjHeGgfZ2x4BtdU44WWklQqIy/eNn
	75ds/haSaoCT5HTDky3UXeFAuK8vTeBwFCccjqpAz63P4dABaN9b5C4li79jh5yKFaAxcn
X-Received: by 2002:a05:620a:460b:b0:94c:913a:457a with SMTP id af79cd13be357-9562cab5254mr3956626385a.55.1798492090686;
        Mon, 28 Dec 2026 13:08:10 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951df9f7de6sm2206175685a.26.2026.12.28.13.08.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 13:08:10 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 102/423] semanage: ibpkey: report that a pkey could not be looked up
Date: Mon, 28 Dec 2026 16:00:53 -0500
Message-ID: <20261228210648.3758819-102-stephen.smalley.work@gmail.com>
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

When libsemanage cannot tell whether an infiniband pkey is defined,
the error message is built with a misspelled method name, so the
command ends with

    AttributeError: 'str' object has no attribute 'formnat'

instead of "Could not check if ibpkey ... is defined".

Fixes: b945bf050aa1 ("python: improve format strings for proper localization")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/semanage/seobject.py | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/python/semanage/seobject.py b/python/semanage/seobject.py
index 989d46bf1229..c7f3b5aeed52 100644
--- a/python/semanage/seobject.py
+++ b/python/semanage/seobject.py
@@ -1433,7 +1433,7 @@ class ibpkeyRecords(semanageRecords):
 
         (rc, exists) = semanage_ibpkey_exists(self.sh, k)
         if rc < 0:
-            raise ValueError(_("Could not check if ibpkey {subnet_prefix}/{pkey} is defined").formnat(subnet_prefix=subnet_prefix, pkey=pkey))
+            raise ValueError(_("Could not check if ibpkey {subnet_prefix}/{pkey} is defined").format(subnet_prefix=subnet_prefix, pkey=pkey))
         semanage_ibpkey_key_free(k)
 
         return exists
-- 
2.56.1

