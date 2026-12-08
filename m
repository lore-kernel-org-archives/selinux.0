Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796758785;
	b=5IumXuvrYSy7inrMkHdzTrTTnvzLlJwpuroV31LYDxa/ELkFQdR9PI2qwmdhWlnSVeVz
	 h3jbiEwfOLNpXEzu41H5vxuxWtBz1nXwJTMqFo7N4bEVwvHPjqzziFgWs7H71/SPqeuhX
	 qGBuSEo0h+B02AQPl1/NFvPD8znsgXLTrPSpdGLQsBI7QZJC0RDrO67wcEojCtfWJsvIj
	 5IKHC/KBCt6QpeR3zOPbVchUU9EigKQwJUj1lhy2QgTpC5uevG8wlN/ZaHnq7F8AANj+z
	 dlig3Gn75Vi4LsBpSDnLboGADr2CWcv7qbPzjhdHjoao/1O6zyqgDzozA/SZM6BFOBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796758785;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bKtVJtLSZnA1m8rZOfnNAbqadiIDAIzVi00s00G+oUc=;
	b=AC71tmshmy22vCYjIZ4Hy7sjHF5+7TJMajxR5FziJoHrpe0lNQcAUuFiCL/MmFrQZLKS
	 szCwQteZmw8Obev0Hz2F27QdJveieAC2GOMMXJZQCHOjx2/ZAGI2uU+Wrz0ulJEZW9/65
	 Hj0sECs+Z7b/GeRvTIaNMjhrIukT0sdjH/cKHKidMxHncOkizJDZaETk0m5d6WUHhn01Q
	 zQk+bBKz9BUNpGZmOi4wPLD4LPKX5+nDhC1QylCD7DHMKAKnTHAS7MggH8dp3p5gPOnT7
	 xVy8hd0UB3C5ENUvJTESeO9rww9r2kIW+rKJA3uT1qljEZHJh2HL3+Oty5XS5ak+xZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pq+mp460;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EFDE606A31D
	for <selinux@vger.kernel.org>; Tue,  8 Dec 2026 19:39:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EFDE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pq+mp460
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-5430f70c827so1319351cf.2
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 11:39:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796758784; x=1797363584; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bKtVJtLSZnA1m8rZOfnNAbqadiIDAIzVi00s00G+oUc=;
        b=pq+mp460uPVx0gDZU8xMS6OOA9CjESzzgVoNWANS3qa9KCol92c6/63nFmz5hu9dPK
         8vBkAPvzjOLfMYEJtsliNZjcDYF1KZvnE2hGXuAJZYB1a3w00m92ppOOu/JRNsQBHOXk
         Ol1/WvbNBOqIWvpMsn/96vZS1I9QPWW4KLXh9oJfmJ4HKqGC0dDEBK0v2o8jMktFQJdX
         keqFolOqN7aY+xTgL8FCWxI+kaNac9g4gtuKekpRuIrjvF4lsls7ajDuy6dkJ4exuJHz
         lYSPwLn/c1e1Dbfsrt/wL2HtnCpfD4ex4eTMiWxfVnUZtIO2BYqzpbmd2kQNvi+wUg37
         2uIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796758784; x=1797363584;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bKtVJtLSZnA1m8rZOfnNAbqadiIDAIzVi00s00G+oUc=;
        b=HkmPsJtj1wlAecBhN5GoaQh531Tuy00Jq4YzPiW7cHbrs13/vMU7zY4ulqYuNor0y6
         lq1j57qeOjbqzpc7FAPuXUnvlKHkmNGBYe6bAU1iXpTXWo/PinzvqwpQDS0phYARnuDh
         tMeG6ebtb/IyOhrjgdWH2rijHqowB+0mo/VAfJHii1VcA/N0u4a7wWwtmVM9d/n3SQgq
         NL4Hef7Lix7lHz3MF9B5n8or8BHYJBFFiWHD/XeX6YV4URzifIpaWkeebyaKwpDxqYqv
         L7AqMAIuAKn+KwTC6X3UDMzd2uGRRwGlR9DdyJ3xtEbG1kBvhMXyUuuFVl23DBX16qId
         11Uw==
X-Gm-Message-State: APuU4Z86cdU6TAVdISgq+a1MvJvmMy80iJFVb3Z7o9lufZw7LnakgL9w
	BaF4iKHcHXdNiBl1rQej7pIw8IhK+8J4TXIk1j3xrxzVujJ8eecnns5OsP9ScFT2
X-Gm-Gg: AZFdTZco6P9/lHesDCXz9RP7QVMSgIOniSciW1fLLaNkdGEoS2WQMNRNOXSqIVqnT+w
	WXxK1NxRwH9Xe3LwWQabSm70VPrK8Ca7M2fWxWW4o4g+jWqnSaI38A5/Y8ux70+kPeTx1/0WBk9
	h8d1YR47tbSpkcyLivnlQlyw7MVGA72zlwyt+Qa5xAmodVuCLShsPP31VFEqGw0+034/f36hGVi
	6iQztM2H3MZ4grOS3kvwSMPwtfoLdFXcLMB9ECr6gP5VMoEZJ/Povn8rhv32juXRWQiGjZb8bS4
	n59vD+OU/NWgtgdb5zx2ofxWJzfDGXrc5l2cEKWf/KlXTq4zKSr3iEEkZqk69ORAAi8++99LCVk
	bqRUmfCx7NLaOY4b1jeAhHEk4lhlVC15yaJ5iJiUHu0bfcpUyynIUal1MAMdTewiX4DfoCYYpgj
	wS1d5RLnMFUrwB5LX1Wc8M9opbPkuvUrTLWCm665bHUCQs48c1TsPGmOS92ACyQHkl+QRf2ksb1
	5BXeI4g1ZAbPt8xkxDHo6usIB59NeeVUy22WdjYgrHZByw0cK/epFZK7YkLyAoJtT3y/P9BrtJR
	avlnsGxZcnr/SsASY8613GwugO/ApL7XBRDEjgP4PMUY4/vTghY9Fw7ZCTTxZeLt9Id26FuFlcR
	9cOQs+dUEFWNhGWtXigPVDyGXfHBkiOt+vX3KpbEfs7I6vd1mMymkWENUnWRfbOZevKKBgqnDjX
	QI+mHyM3xMIEOKqP7Cd6o+hFiMJ9XOkye988Wvuk3Py00KKw==
X-Received: by 2002:ac8:5c89:0:b0:535:a5fb:6459 with SMTP id d75a77b69052e-55e7da6ce37mr1332531cf.68.1796758784204;
        Tue, 08 Dec 2026 11:39:44 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c230ea4sm4013931cf.2.2026.12.08.11.39.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:39:43 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 1/4] sepolicy: print audit records to audit2allow without expansion
Date: Tue,  8 Dec 2026 14:39:26 -0500
Message-ID: <20261208193930.31603-1-stephen.smalley.work@gmail.com>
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

Use printf to preserve audit records in generated update scripts.

Reference: ANT-2026-22DGMGV5
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/sepolicy/sepolicy/templates/script.py | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/python/sepolicy/sepolicy/templates/script.py b/python/sepolicy/sepolicy/templates/script.py
index 564a6b38..b84b487a 100644
--- a/python/sepolicy/sepolicy/templates/script.py
+++ b/python/sepolicy/sepolicy/templates/script.py
@@ -38,12 +38,12 @@ if [ $# -eq 1 ]; then
 		rules=`ausearch --start $time -m avc --raw -se TEMPLATETYPE`
 		if [ x"$rules" != "x" ] ; then
 			echo "Found avc's to update policy with"
-			echo -e "$rules" | audit2allow -R
+			printf '%s\\n' "$rules" | audit2allow -R
 			echo "Do you want these changes added to policy [y/n]?"
 			read ANS
 			if [ "$ANS" = "y" -o "$ANS" = "Y" ] ; then
 				echo "Updating policy"
-				echo -e "$rules" | audit2allow -R >> TEMPLATEFILE.te
+				printf '%s\\n' "$rules" | audit2allow -R >> TEMPLATEFILE.te
 				# Fall though and rebuild policy
 			else
 				exit 0
-- 
2.56.1

