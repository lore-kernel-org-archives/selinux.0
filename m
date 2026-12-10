Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796920778;
	b=K0mX9l1ru5AAgHVE1UUsrYwifng/RTiOH2S+vl8Mq+Mtdcr6aFMHzAg2qLwSTJA4nGpR
	 Tl164x2p0i/XoO2N+/xS+eddiuawcGuD4y9Vd0BbLFwnfwFMOJ/RvzBHAvzayavwti3Y8
	 PN5896/1D9chnE+V6ZccYpRniMGB/giwk1D0wxbP/a3B9+jgRVJ7P7WW+hEWV8o5HptTX
	 De4r/lBLWMVaRly5qcsMrVGpgmjB+YPtdHw0ZAcovE+sAbMIzQ8YLs7bFe55PWYdGb4oX
	 T+wS81aM13WWHKdXarJvF2Bn4Db8qR6yXnw+dq27d0YwAhXPOca8qtwNT7sgNRKUkog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796920778;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=wBW/81cuzxfqnPLFCFDhERl+vJE62bqnI8D9ug0nUms=;
	b=P+alT0+hjyQiKI9jQE5NoyUn1ZJh3Jaa/YWpTAaWwHKGSS1Nsib+W1Yt1hB/54+Fthrx
	 csmPCzGLzAVF5ghiNTYfE/awW2xCm5DMnfZnwepBh5DrMjE9nusAjY+DqfSDlRiRvi3Yn
	 0JV581BUyKGGH7cC4ej8rnURoioV9rKWe7X41Td9diTgT/yhp9iI3xzTlVCgqBo90o/i2
	 ALq4yxS2fRZaOSnV5OjktkUD7UJbCRdI72JB2GUJDY5z11bgShmAYT/U5qxO833CzUTMk
	 gLxs01b1CCXyp0TabXSIMROPsEmCjPKXj9I+pM5Ygi5XKrNjm0SFRe5Bb7jea4ZdMhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qq7z61Tr;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05FC9606A339
	for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 16:39:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05FC9606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Qq7z61Tr
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-55e717f7c9fso20801081cf.1
        for <selinux@vger.kernel.org>; Thu, 10 Dec 2026 08:39:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796920777; x=1797525577; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wBW/81cuzxfqnPLFCFDhERl+vJE62bqnI8D9ug0nUms=;
        b=Qq7z61TrA3Mr1qyj22XMKLaxGY2HqpWY39CoTjJZkyI/3grBagd7sbuVHZqIPRJeWV
         nEskxq8GXLyUiOiDJWJ8H5RaACxT3sJKaJeSKi6MIzHHW5I2RY/Jh9D7kfqJxVgiFRxy
         WiBQU169tChFfqHrYHHOJaNKdYVoalMzE9tvIxlK7DI015XrJ1KRu5QeTVUp5OtWEA9b
         GQj/bijKrC2ZMpop1sdZfqgi5gyiQ76Mk92mxA/NR0NCURvboosRUEnBkuMWscWGCnWi
         w/1AORam3++qIMNojMHSgODOizegca/9TILBfmsQysc5JwYiENokqy+q4kj+2VoJ/Qya
         lpQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796920777; x=1797525577;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wBW/81cuzxfqnPLFCFDhERl+vJE62bqnI8D9ug0nUms=;
        b=R5L6xtFLqKS5nL+p5bd7fb6O0mmWpb9czGPRiFMBOqz1q7EYwkDJC9acEsEyQCbaPH
         iipdHUAkTQffphnIUaBUPkqOYe9x38SPq2jY9DPsfaWKIn3xYfOivrePQeDV4AuH0r0T
         KkEuVQX3GbxrUN2+AvdjgiD0qUwYZ09gQafVt9wSUphdYM4ZVyKrRKTtKiq5R3urTN+i
         vxZcQTmGxXi+wfckA8GC2Zp4QHOg3BVKVE1RKHqwS/OEMokvao1dHz8hc4+oeWN/BavP
         U98dbGnGMrnH7cGZSjxUztvPmDHfbJwCrwDq5DDKWmWCl45uVCThiwwqDr9r6qBHBBxV
         U0PA==
X-Gm-Message-State: APuU4Z8yTJDfkHHSqdtBAtrwR7BQyberX/P3O9IfRazeKOfva7bsMO4r
	UqOddk6JEaydTcUT5euRcwHY3DQXxfxXsVeIhlBP5XpV2boNBfvfFQfdmsjU826N
X-Gm-Gg: AZFdTZfIKCQx7jEHip/L0qLgJ1N/z0xeY8xMjyxT7h80MusiP00rxDn5Qjvrb8Q8Wq/
	REnSn+rsMBsL8EWg2y60tHd8+/nVNo959dxvxP456R6euxRm7x/ZqDM5uBUkAnuEgves+C6HJJg
	uihxoac5dpKODdATYlM4qVGHKSRnJuMkAoPA5l2E7MuTN5e1TeEScwhsEOHbA+YXm1czcpWSLDT
	lMNb+m+nVtHoIvWEo1RI3Exa7MvR89cEivk5hOvrD0xIP5mAfBOe0juTREAbcDrRFct4+MUbmyH
	fP9DfyebaCpC0ZyAYsI4F/UD4AtKsVixNbTwp9K79KznsTr/WJ+MyL4wSxG56m5yTjSZjCXhkEo
	Hh6CYZZ2JV60yiU/VY6WwrMQKoPBWE58EYjZMMWoaZCl8DUKVs5gVDJ8cnEf1NKMsWO81s3XQMj
	CWuvbM/ajQ0Z4+WoaFRlVXlOiIFzOEyphuTDtXZnEJLdJjiOZulxQbJJ/aCJC39jKuJU4zM5ucR
	4a3IrAPom5yrkLOQ2JSASln1ek2zJmjY2+ERjrTrMY+6j/LiMpiWUigKHlKZeZE1W+uam3tjAAh
	wQ8RZnzHgcCy14L7R3euKgr467uY/wOm6JJQdRDro2oXYiCDlohKHWiITfq3AFDu+a4qrH3w4vx
	8xWL12thjWUnilpBEvJizqv9N79uBqC74a6f5obTZGjxCAvP2GPNxM+iwcUyYytKAyFFuUJOKkx
	derZ0yBbSwixnyrNJVETH25ACFnoVg55t1tdX9PHoIkUAPuJY=
X-Received: by 2002:a05:622a:1ba3:b0:537:f05d:81e3 with SMTP id d75a77b69052e-55e991dd52dmr2622711cf.31.1796920776589;
        Thu, 10 Dec 2026 08:39:36 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-923c318a79dsm45013926d6.39.2026.12.10.08.39.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 08:39:36 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [RFC PATCH 01/35] python/chcat: start chcat -l from the login mapping in effect (getseuserbyname) instead of __default__, so %group mappings are not ignored
Date: Thu, 10 Dec 2026 11:38:45 -0500
Message-ID: <20261210163920.26034-1-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Reference: ANT-2026-OUN3AQNP
---
 python/chcat/chcat | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/python/chcat/chcat b/python/chcat/chcat
index 27d8e63e7846..d901f0967840 100755
--- a/python/chcat/chcat
+++ b/python/chcat/chcat
@@ -76,7 +76,9 @@ def chcat_user_add(newcat, users):
             user = seusers[u]
         else:
             add_ind = 1
-            user = seusers["__default__"]
+            # No mapping of its own: start from the mapping in effect,
+            # which may be that of a %group rather than __default__.
+            user = selinux.getseuserbyname(u)[1:]
         serange = user[1].split("-")
         cats = []
         top = ["s0"]
@@ -155,7 +157,9 @@ def chcat_user_remove(newcat, users):
             user = seusers[u]
         else:
             add_ind = 1
-            user = seusers["__default__"]
+            # No mapping of its own: start from the mapping in effect,
+            # which may be that of a %group rather than __default__.
+            user = selinux.getseuserbyname(u)[1:]
         serange = user[1].split("-")
         cats = []
         top = ["s0"]
@@ -244,7 +248,9 @@ def chcat_user_replace(newcat, users):
             user = seusers[u]
         else:
             add_ind = 1
-            user = seusers["__default__"]
+            # No mapping of its own: start from the mapping in effect,
+            # which may be that of a %group rather than __default__.
+            user = selinux.getseuserbyname(u)[1:]
         serange = user[1].split("-")
         new_serange = "%s-%s:%s" % (serange[0], newcat[0], ",".join(newcat[1:]))
         if new_serange[-1:] == ":":
-- 
2.56.1

