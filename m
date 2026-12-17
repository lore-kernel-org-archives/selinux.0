Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522229;
	b=GBGASuG+HsqIGyfjWD2dew2Q+P/sQf7X3w6JZK+ibtur3hWjm/oFDLZz9bhV+nh4bcWb
	 4vOQiVcDZI7K2AS5lsWJfmRPflhhkT0zG+qqXUh4sGr9Y4zJbhBmOr+k6KjmEZbZqQL3D
	 T+e417xo0DSkV3rNq9yDF1WD03koQNKCeTFT0NoIbJLtHDNyhNLcWJ0ULukPrpfh7yK24
	 MDbb44SF5F1nI/nH8EsP34U424hahdmFOKEFoXzonNcTXxufNyVUqv4KeBFiypgW1i9ib
	 WhSJqbpEea5ogJ579V/HtjmHnad380WugXzigK1E4r2Zgd7O2ZB8rgdfDL3+n3EOuGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=IVr/G1T6ldkfMW8qCE4YMa2Qdg6RmbpMqht7yxSWEME=;
	b=eirku3NThLr/tFVoZltDWc7UuD00sW2zqw2Cw94EIAyGOzFjedfguGlbxKUP26C2L30Z
	 Fyiw5OLHUNe2CX/uZkJ3S/mREVWk+whYzxPnJxcH1HslYfV8TITNkndwX3TbupwyoRIGG
	 OwPjQcj+2em9AQ9jDs8wr8k9RE9WGsToD5EU6wRKX6KXk5lxdje9I/XprjfTVHC8B54KX
	 In6X92JxbluTTkwcMmzbsATCtF8Ut9GKUfdxCcyPtqRH5eM7aNTxUOvRtQX2jkZjE9a6c
	 tiwBSOPwOLfk+ArrdSb6XD8c4K6rrZXZsnPwqmqyqspGU9uqdG/LedAchft2YM+BXag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRUL9a+i;
	arc=none smtp.remote-ip=209.85.160.177
Received: from mail-qt1-f177.google.com (mail-qt1-f177.google.com [209.85.160.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C1A606A334
	for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 15:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 58C1A606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SRUL9a+i
Received: by mail-qt1-f177.google.com with SMTP id d75a77b69052e-53664b4860bso9163641cf.1
        for <selinux@vger.kernel.org>; Thu, 17 Dec 2026 07:43:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522228; x=1798127028; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IVr/G1T6ldkfMW8qCE4YMa2Qdg6RmbpMqht7yxSWEME=;
        b=SRUL9a+ihcZuhYpp9KsVsafkLipChpglknZkA8dqciavzMDnY1ajC5ljEWEhr7GGAk
         LxXcTjkqg7D+OF0m80+ToKFmXPyWMB1woYxGCK0aLTZ2tHwGdNfTS0IcK/kveHofNuJt
         B5qPl/1MdEbE9tKmdML4+PU3kGP+wyjq5q5E3LWXfm1yWeX6JeMFBBiwgRuEfqhkuOtZ
         bvKqr8n4vRAWwICVIJ6sgiA9yMujQuNXcYDeEHepIfr7vSWFJI6SvTDAMEO8Ys/QHwA9
         IdGAC7Q0xL/0I8VpsDGgfOIb0WqtR8M399Vt4FdEwSHyZlJkcOZYQq6fzloEGo0lfP27
         qkhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522228; x=1798127028;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IVr/G1T6ldkfMW8qCE4YMa2Qdg6RmbpMqht7yxSWEME=;
        b=UO27XBXqkdp8DSiR/StnLRwc0aErH2N70Uk9/1/803+kHpBOJD/G1Sy6DUcCgHOXM7
         w+xlD49W9vJQT8c0MLCAxzd6smDgA9QpKMZde/4d/XUgc45nRqqkAERiPRgUFypsHpQx
         wLkPH4/A3sNs5tw7xVS1QjBjI3a43EUMVXzro4yBkldUSQypETalz+sDQz4AX2MWJPaP
         6sX24tV73JPUfPpV+OvLVN0n53Qnw7nAjZnUG0fRt9xG/VgiT3FSxuWTjWsiws8GO2B3
         SXy1MwZ+nkqshMrF8YuYqms/m5M8w61LQMP5idu5O3Mj4GDk99lhgYf0bL5DV/1CnOkP
         T/Xw==
X-Gm-Message-State: AB4q+uFzPRAMh9WvQX3l3/u+TqAyLjnMKPpnU+qpXyy38eV5x3mlwm2O
	CmomFBSsjHOTZ0z25isCTaXh0R0Ksk5LRzcPLSd7R2Ap0qq0XfTxDwtE6CCzxSmC
X-Gm-Gg: AZFdTZdZ7xa7LyvYklicouaXoqL/PezkRYgCSdsGU7cZGKVNtImttsQ6DggrOSOy6L9
	RJbmnTUbjEoX+az8bgo7ohJMH0BosgV1i50VSrvYYf8ZftFCyU40/ml2+x1Ry7QEvXfS8istBi9
	vra2Whwt4C19M9gPx59t9e84rS4IeUODwd+ceXQlQRzrM1qC3yJLZNwfewAs7ILqp/o4fP3vD1M
	y8AkpFyJfxHu8oNC0SfUYJVDRL6u3e3usExechYNiH3tCWNqB7ipA3o0RBf3z+oOossI4fSrlym
	XBLxlS63SI/9nus1U/tAXFEn+vA3hMV6Uhi4R2D8k2FRIA6d5RSV/P4gO9neh9v2EIohXTQko7o
	N/jswXc8p2hPYWhtab8wmgEuSYqwEuqUOvxh4ajGRCJConT7l8ugzubT8o8DF282emkST4POot7
	yli/Q4z92/OOg0Gz8q3+XXIRXLaC44Ve3IufVj4l5p4VlfDuG/HbMRG5H9whg6N7hN89bXI5+C0
	qr2+F1KAMllSIIlMPEjepn0ZAau1IcnxmlxbkVPaBBXliehAs1qEs5uSj4R5ECQijSnBFHxF28I
	4Gd5C0P8rWgoBN2UVgnjry+rR7W59by1j33E8wQyB48NIy3D9xyFH6GKgD66LGfc6o8bTcs32Un
	LcZRXX9t5jaxHY4QsyQla6CEgBJwLDxV07RNVjOdgfx6hPRYoe04sdg831wkxB6z9spBYnmyLbf
	iQHYWwd3tJu4KAhBfQDucprwTRuIP2m4wIexrbBblanuuO8Nuok7dvZnTVO3USC7cjmsXa
X-Received: by 2002:ac8:5dce:0:b0:560:2391:3da2 with SMTP id d75a77b69052e-56050ab28famr32512441cf.20.1797522227942;
        Thu, 17 Dec 2026 07:43:47 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603dfd83f4sm47877451cf.1.2026.12.17.07.43.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:43:47 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v3 1/5] libsemanage: genhomedircon: set the uid and gid of the default fallback
Date: Thu, 17 Dec 2026 10:43:10 -0500
Message-ID: <20261217154314.1621921-1-stephen.smalley.work@gmail.com>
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

semanage_genhomedircon() sets up a fallback user, which
setup_fallback_user() replaces if there is a __default__ login mapping.
The first one has no uid and gid. Without a __default__ mapping,
write_username_context() therefore passes NULL as the replacement for
%{USERID} to semanage_str_replace(), which calls strlen() on it. If the
policy has file contexts with %{USERNAME} or %{USERID}, the commit
crashes, depending on the compiler: gcc -O2 drops the strlen() if
%{USERID} is not in the string, gcc -O0 and clang -O2 do not.

Set them to the same pattern as setup_fallback_user() does.

The test added by the next commit has such a policy.

Reference: ANT-2026-GHS7QPO1
Fixes: 3b23f12eb9aa ("genhomedircon: Add uid and gid to struct user_entry")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libsemanage/src/genhomedircon.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/libsemanage/src/genhomedircon.c b/libsemanage/src/genhomedircon.c
index 30c4a277103b..bc729f71a547 100644
--- a/libsemanage/src/genhomedircon.c
+++ b/libsemanage/src/genhomedircon.c
@@ -1850,10 +1850,13 @@ int semanage_genhomedircon(semanage_handle_t *sh, sepol_policydb_t *policydb,
 
 	s.fallback->name = strdup(FALLBACK_NAME);
 	s.fallback->name_re = strdup(FALLBACK_NAME);
+	s.fallback->uid = strdup(FALLBACK_UIDGID);
+	s.fallback->gid = strdup(FALLBACK_UIDGID);
 	s.fallback->sename = strdup(FALLBACK_SENAME);
 	s.fallback->prefix = strdup(FALLBACK_PREFIX);
 	s.fallback->level = strdup(FALLBACK_LEVEL);
 	if (s.fallback->name == NULL || s.fallback->name_re == NULL ||
+	    s.fallback->uid == NULL || s.fallback->gid == NULL ||
 	    s.fallback->sename == NULL || s.fallback->prefix == NULL ||
 	    s.fallback->level == NULL) {
 		retval = STATUS_ERR;
-- 
2.56.1

