Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826390;
	b=VpZj6azBhK2hjS0Wsh/2P5R54RGW7QeYkQqjFA4Dk3RYJyxZIRHxLjtfo9DhOieArMW9
	 dLa58d5eHb5QfOiUO/PxhBILHA5vLT1mrsilxxyBFxO0TlhiX04OB1UpWLVtBJK6s54Q+
	 JRDWG0aNtVCrNIYOeh5Ny49eB55m5Q1Gz3oVA4+A4sgLs/b90J50/BC45L/yRFeH9mywC
	 uCVD3akfiy3h3SBw4ylCGH9ph3jcmFPo8DItZ/rOuAX2fspjJZ5og3S3kM5Oj0H0yK0NK
	 CYJUGqFN8WcGGwkH4uLyjSw/amMdf9ySMps1xOEbz0c9Q9MgzR9IKtIFVdlxeRBICmw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=t5X3XLkMO80v/tdFHYBFv81dm+FjP5gR/8QjEewRJnk=;
	b=M/DnaGqSI2+mVl3kzbGa50b127IHfdy9qIp7ABRH0Af2UnEsERds2CJ2+UV2ntLScD12
	 J9mO8lO3H+qF3qHugP+kXvXneCr8OgchYsED7QqPYpUhL5CSSd8yJ5R8FZwfTSNFrLtXV
	 4juIZSjpxftFns6YdyYMPMOFyLBqDB8DXHM8is9pi3BJT3DjYP0MBfEe3cxzXX0We8zDe
	 7/hFit+5GIvLUluHGZY0UGyiB6wlHCvPu0MMduXNY5BHLLtaolbKtKZegd/8NSm/lO6sB
	 wdOUu+COlZNJv8bnWu/bGgB1wUXTbUYyG5j9+gsAgPyBibpBYyhbb0Jzmx4o6jAvEIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLuopO60;
	arc=none smtp.remote-ip=209.85.222.173
Received: from mail-qk1-f173.google.com (mail-qk1-f173.google.com [209.85.222.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E39B0606A32D
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E39B0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bLuopO60
Received: by mail-qk1-f173.google.com with SMTP id af79cd13be357-9497a167a6aso235704385a.1
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826389; x=1797431189; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t5X3XLkMO80v/tdFHYBFv81dm+FjP5gR/8QjEewRJnk=;
        b=bLuopO60AGLsPhxPbLg8ZHTVvtpjU8SNNz2fmpHzATg3FNKl3wL0rREsfwlRwxTpsl
         Nz7SMdUK+3YQ8wSL2WDbFgu9aPpdxtyYD/jxOZoM9t58AERY1qNIKd0BVaxNih/zGfFJ
         DRKhUeaBTOrlxwuWNOiJqipWitkLRAlq7DVq4ER8XBmWh7O6uNbXkBfTcDz3wmiTfKY0
         cBfc+fiQ7PywP16jcnh89XXZCs/DViX/2UtMYHMKhjdvyKG7+oTs3FRD2Wu8ZI3YJkyx
         kssYytUG5thXwqLaflOacR1oL3A8BFMXBJEUyrtAXkALQ3UPewwH7uFqBfC7GAzekuLL
         1CTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826389; x=1797431189;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=t5X3XLkMO80v/tdFHYBFv81dm+FjP5gR/8QjEewRJnk=;
        b=ybtyc6Yeitny2k6aAfujfZl/7DE5cqpN0seAigckQ/+TNFnHXS2xpkc70LEYqZVnBE
         cqp2RsU7V1kDdTFjHxmKLpnRsZ6CQQcenx5Y8lr45Akn/KUT9hXZrEF8Tj2dbdyEX8zv
         gHwEneGcpJuFlHLBEcjRkjMs2SpQEsp5pWTeczkd1WPEKKmlD3CCGlPMGYQXvJK3eYTe
         LQKbtfNlmnyoR4QyINR/PNkVp/OU88kfwuSRK8KojAyaTPuo1/hPMleetlC1mxbnCYcf
         OHW8AWlzxZcupu4f18rL5wlwWqULIPjpX2l3Sgqnp6osHQN3pLVYczVvx2F6MCZiM+6I
         fYDA==
X-Gm-Message-State: APuU4Z+mM1FPNht7ZPj7u/W3d977cDVEYi53Xk4MOA7pnHLpBxgndx/f
	5LboT5ob9ibsYraslkDX2RK/Ws4ZWHLFGBB2TYgmoBFKmrkQXx4JuGgSgODrG+Ns
X-Gm-Gg: AZFdTZe8/yT3yICvsmMHjdCU/tfkI5gm4g2ZcLgIpgScSLpBTuglbharoS+jlCe+RCf
	dhMbd7C1pOUtIQlAla4OEcgtoRQ1NUUxpZtUulK+3COZU8LCCUsrKA8KE6jv7TfO/TPRfRlkGT/
	DZFdLbCcG2a8lMSsTWWwSOkcLo0PoNedLqHAL+GEE+Wv9+ZbjefrSISuwZtz5gXKwEtwA4+WEiv
	I3En0I7cuctMUAryz0qz7FCc2WYPVyY3F1E0YoeGzEvjbYHHeTskO4HI8+5PzsbUumSS10cVHpG
	5XD9czLbaa58Z8eTGQTyxXhxB6qz8DpyQdJOHFWKBb0oeZZ2PJnAfJbCItW/Ds0qfiojL9snIRr
	lkkTTJeQKpci9gi/smrh26X9nQ//om6bPllgYGOC+NV0Nul5AJD0o4nb3nVciXljmEyvpAGkmC9
	I7SrM5iNOyQeDAf24Ei6gWiebYG6ieNFxrj9pxYI+fRYDaVw1ZQXL2IwHjpkzAVB+KDvxVXHB/z
	zOolylW3lsK16fwN35c0NHxfM876y54O4rvvNE+icqGo8SgfnyOqnRb75mgcnXLeQyLNf+tJx7D
	9bhStlTA9t6ylsZAoxknWbyQTDObNLjowqbZVlml9MWUxZi7CkgKqjDGu7JACscRDHCzOe9h1xi
	o2tQcqsN41Zcj5YhPQuqs2S96dLkw2uc4XDk5g8GZDH+no6mACOsaX8r3GB2xPjjcIrhwDv+gkX
	C49E27uRNhSoiwJm4UGcsFz+KgcKSk4eTK/CdUObcfW+XqPw==
X-Received: by 2002:a05:620a:a197:10b0:949:6c43:5381 with SMTP id af79cd13be357-94ac2cc9009mr358356685a.1.1796826388826;
        Wed, 09 Dec 2026 06:26:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 05/13] libselinux: skip a subtree if its stale digest cannot be removed
Date: Wed,  9 Dec 2026 09:26:03 -0500
Message-ID: <20261209142611.127630-5-stephen.smalley.work@gmail.com>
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

Handle digest removal failures as traversal errors before relabeling the
directory or descending into it. Preserve the removal errno and honor
the existing count and abort modes.

Reference: ANT-2026-H5JTK74F
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index d7799fe9..b3725132 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -1521,10 +1521,17 @@ static void *selinux_restorecon_thread(void *arg)
 			    fremovexattr(rd_fd,
 					 RESTORECON_PARTIAL_MATCH_DIGEST) < 0 &&
 			    errno != ENODATA) {
+				int saved_errno = errno;
 				selinux_log(
 					SELINUX_ERROR,
 					"Could not remove digest on %s: %m\n",
 					ent_path);
+				close(ent_fd);
+				close(rd_fd);
+				prune_pathbuf(state);
+				if (note_walk_error(state, saved_errno))
+					goto unlock;
+				continue;
 			}
 
 			if (descend) {
-- 
2.56.1

