Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830162;
	b=YwhNjo2/OMb7wXRaQ8EXN+RZJS9zywjFyRouxOQQqsQelCoEIb+0+7gI7bUCY2mM/3Hp
	 4QLueD9cB2+VzLrS9+HnxpA8i7nSD68nmwgcaxpS7ob7taUAt4ArxHZN3fAYpaFJfDa5T
	 wcZxB+xAzW1eE5K+sOEVCfiLewdx4bPenzgrh91AsFKlGCPVHqu2TPMGFvQBQTeltKpTO
	 idNE+hP/iVq5hZcIdGrwoC8jl1Ja+w4yPOnrUZRqwuMFA2UX6ThJJJRZfeteGFu/aseQx
	 cItXLqWag2/NbApR/cUoL8BR7IDKNI1Xhir8Reyz03ripXbqCPEhI57BNNHJtUwLmdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830162;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aolWkSdfNt/OmoyruTSicIR4SghsHKQ7wIhSu7Ktnzw=;
	b=yPXsftiiy9zU6bSQobiToYF4qAqUC58P9Ae2u6nvjyMZD6jf0Ku0+AOcqy7V+bMwd0VD
	 VmHvoWxdP2kR4x++NZejZQ5RB9UuaElAF1NSQI6TpzV3ctjy/kiZKTEklw2NaiXnfZFeT
	 4SHsprHcleZAoly8bOqfBlRA4vsafstCqCic4HTRW7CrsM+VkbuWwYnxeWQbN8WsPrYh7
	 z0YPgjWs4N4SNUwI69U4kGwJavxEUswLD/Go4DYfa1TBGWSueIfZRETaADrhc8o6zc/oK
	 Q6isvWkHBs//PT4eAin+hb/x/due/X+oUBSi75Upju0ieES6q/NSDWiGGSSlQ/6SFpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2vxuRd;
	arc=none smtp.remote-ip=209.85.160.178
Received: from mail-qt1-f178.google.com (mail-qt1-f178.google.com [209.85.160.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A58B9606A684
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A58B9606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aM2vxuRd
Received: by mail-qt1-f178.google.com with SMTP id d75a77b69052e-55c38cdd5b7so10097491cf.2
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830160; x=1797434960; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aolWkSdfNt/OmoyruTSicIR4SghsHKQ7wIhSu7Ktnzw=;
        b=aM2vxuRdIAsRjirl1LXiom6zM4NpHDp7s3i7Pjm4nQAksuGUCUr4mEz8XqN1KAvHE0
         tx/HHUHCJpy9uLANnVGo872EqT5WCp4BuHUehAZC9H/DrkN1/y087xDWGV5iFh7VInTL
         Rjp0BDqzs/2ifYrq8KM06vUXkCbUMCC7D0AbwspoS3pZNHfFgKemblex9wQDJ/kV9MCr
         wvqNeIgX1VLVS9VBDz0Mvq3UupqLz1P99f/5YI7Dq3XiywwKpTtH6SWCNVS9IZtpQRj4
         RCuJHPhlJ9d3RKpId63ZFjgpvIQtlajJGhcMyV8EW0e8hZw//bAYb0Tq/6myXI9SY2K/
         tR0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830160; x=1797434960;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aolWkSdfNt/OmoyruTSicIR4SghsHKQ7wIhSu7Ktnzw=;
        b=paiqg/B/3uZfHsnTneBE0fEsxYlucyz8wcdlvMJqtPQe5TBd9wHBvv6oi1HNTxshnC
         mqG1YWITzdnsKzKAV4dcUM/WgTmfKhk/T+dWWAt2g7RjApO8FG+BgPeosiPvVwKSJG+S
         gbAUmoSFhYbA3ZmlxykaSUbwUuzRjBrGNZZMUv3r8kuYkmgJ+pmPU80k0eK2j8MY2xtH
         zQSWRy4vKssQgE9Osf1brYpiZggg/7Z8EgW11KmCq7n26g9YfCfw/KGstXE97Kq2ZhAR
         F2SzUVmIau+u2/JByZwOcsT5zwAqZEd17DMiMeu4ldYXZ1qsCGSYmS4y3FMSCK4OsR8r
         8LMw==
X-Gm-Message-State: AB4q+uEBFcgOWtJSrtlZDiF/pKcJdWjVmI5XrVI5cNLaiYUJkzkyY/p5
	9ya2keKzjnDQZrO9ULzrd6RYavEl3KYJ7KcvwrzKtKKF8SvZH51CDuJ531EEf8oL
X-Gm-Gg: AZFdTZes2L7Ja/6RS5zjsNQQOatJhxWqQtWE3BqTZzHt0N3F4CX8vHfNhC/Ztu7gYYN
	ji6JotYajFagmYiw5ld5bB6NBFng8ibFRn2fuZV886dKdTAYPP3U2Ii4C4Syv740M7iLjchZj8z
	paQ54e5suyj0+KZ6g+31JrktiMGucJwKXlCLcoetKOPIGJet69FLWQrn6tYLJygPTjgZF0B3Ot5
	VaMnxk4c5veTnxNS3699ZZcuhyAwrULn/gXx6RPYhG9OOxkCAhvhOvzbI+epqxBO7O+ydCrfMKf
	z5nUthsoSh0L0Ra7ZezgZyAtNqI+ICw2DGd7gDR7tJgmb4ky+CueiRl6OC+KgJldgVe+CuvQsXq
	bL2914Reu8CUCmaU8WX+o4UykjV4M3P1U7vATyCFesNaC7oQE2CCG93boA0en7f4X8GvbjXqOmy
	mjCmPEhMRhfuLGC36m9D8912I9fJu7FsWyu95BBvFU2eNq9jYypsYuhho5t53DXaDrb7GU2mkpn
	SluBpv78MKMxUWoGecBQEhaeB3sdN5ttHo1pMmZaVfvXWwXksyja2S4MmVzJFrZSYd1q7MaS+fD
	8MR4i4Qib9SA8Xp90kSrF0Z5stnYsvDPxf7422Q47ipm6lLnxy6mGjs2nAzjlftDlq5BV56MLCT
	ttTLG0EjjT0JDf6xRJ6apITmcMPwK/W1XvHVvR532ifCuTwROrXsZR0E2kC3NcMyWzmpeU7oUGy
	JGwQcURMySFqVCSBaD0KZFSq+W6vNxRDMHqF8S4I4zvSG8xA==
X-Received: by 2002:a05:622a:4ccf:b0:55c:a7a8:c648 with SMTP id d75a77b69052e-55e7d957a23mr45558141cf.11.1796830159716;
        Wed, 09 Dec 2026 07:29:19 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:19 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Joe Nall <joe@nall.com>
Subject: [PATCH v2 09/11] mcstrans: do not cache the upper half of a range in untrans_context() when it contains '-', so it cannot shadow that text as a whole range
Date: Wed,  9 Dec 2026 10:28:47 -0500
Message-ID: <20261209152850.17653-9-stephen.smalley.work@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
References: <20261209152850.17653-1-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-SC4ZWN2V
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
cc: Joe Nall <joe@nall.com>
---
 mcstrans/src/mcstrans.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/mcstrans/src/mcstrans.c b/mcstrans/src/mcstrans.c
index 891780f2..723aadca 100644
--- a/mcstrans/src/mcstrans.c
+++ b/mcstrans/src/mcstrans.c
@@ -2126,7 +2126,14 @@ int untrans_context(const char *incon, char **rcon)
 			if (!uraw) {
 				uraw = compute_raw_from_trans(urange, domain);
 				if (uraw) {
-					if (add_cache(domain, uraw, urange,
+					/*
+					 * The upper half may contain '-'.
+					 * Text that is split when looked up
+					 * as a whole range must not be
+					 * cached as a single level.
+					 */
+					if (!strchr(urange, '-') &&
+					    add_cache(domain, uraw, urange,
 						      TRANS_TO_RAW) < 0) {
 						free(uraw);
 						free(lraw);
-- 
2.56.1

