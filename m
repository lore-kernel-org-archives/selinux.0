Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826394;
	b=3XC+1K4LakdoZ9XSvmJgWEfDhNplkqCV+gJOV1l0tATm47aUnQGPpVQombtE1CQsii3H
	 iEPI6YgbUZpV9WZu9qy64Qoe5QRKVtkeEAfEPINsX07CF5jDqV2wipTc55TG6ymrbH95/
	 iaB1pCuyOXlMBvZh742G2ArURqmvrqXtQ61UZTBNTMGAVgylRsEEsNv/+L65DfHIElx/8
	 btmmeynzDAgSHuxq53DFw1VQvCLt2dw3fLJ/fa5k9BEbxT7vb8LC2DYTYvkuvYgr5WIbQ
	 QHyOh/nay2ZAlgM2dH7KFzlwLT90b6/1IqzEULoApkWGSrvKfb0NviNi6dHJFBcBgRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3yqowTwI9ddMBGRXnKgRd31b5/baqPNFdb2I8z5Jou8=;
	b=KAxp27UxTcXWSK32klLHlmDZgu2wE6o24ZjK7SeyBcaijq9go2I+o+ODHp8gUqbElYLN
	 ZkT2ev9+IbcdoGvYC6t6S2PjFgaO4XouPuic3EGf7l7Nyx72h+USbPCp7Irrs5wbFWCsl
	 rs7bun9gRosORfXAWggPDGaKJU92VGuCWXBCjqH+LMf9EQIu43Q+ZIDFtlBjsnIhYr1/K
	 Cdiu19m67MS3dLGxm3E9NvvTXpzDs7NtTBAcoKQ9Fnx4M2amNhON7ilpdzXhk9mpqEzZL
	 Gw0XVL21T1BkGxdAVDx5LaD7qILA3TMMWaUcorJ6e9mjf5bwYjV40TXFjRxmXk1nWqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFwLbiPL;
	arc=none smtp.remote-ip=209.85.222.171
Received: from mail-qk1-f171.google.com (mail-qk1-f171.google.com [209.85.222.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E49606A330
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E49606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFwLbiPL
Received: by mail-qk1-f171.google.com with SMTP id af79cd13be357-949664ee41cso124411785a.3
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826393; x=1797431193; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3yqowTwI9ddMBGRXnKgRd31b5/baqPNFdb2I8z5Jou8=;
        b=hFwLbiPL7spthBIAW4SRGZ3DC1tnyNxYxtqGVbxtuWUvYR3GCjMQfqaxMunXVHDvUt
         hz0YHMfgR0RkKObNbZQTZBAQV+vKtEYZOMZjTQ9SPYjl2s93rK5zzAHDlCLR5jfkSMo/
         k6i6TDo+zCfM1Nyb9RD/4KYyF0jfZ5wFhCy3fOfInPwBoxOOaL60SfMshbf3tkvekvKY
         q1iOYrdPp/ckOJXd32Gguj1RupFBlcfTM7WsfakCFUQdWjMTTO8739XHub+5nI3VoYJd
         Wemc5UCdygKVYyLH8EPKd1WokbD6UMKOgGi90jDJDHeF2M5p0Oy7Atdht9QOEHZe6g58
         nYtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826393; x=1797431193;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3yqowTwI9ddMBGRXnKgRd31b5/baqPNFdb2I8z5Jou8=;
        b=M/WSl9eJVMSSQ9ypprlq9QLPzcEz/OLpxF5mVku/UnLsJAfV40OZHaRITqtHOes+8M
         Dm27zHPRw9LsosO3S5msQqMcKmf2UORpRL2TasfMdCPNRQ4Yy18oYQBmNE+Hg/oIP642
         nBcV4nh8o1//RnXiSYehxv48rd37lwLajkU5NK9BBMeUVGrfaziocxiFhqfqU+BXuDLh
         +D3RhcX8rMFP5QCP81U7073KzbP4RrG5FWb9yRN44n6YhJW3CqUzYIVdt+sHvpDOqO0s
         BwWcBX+bZC1ccJwcz42oiqBmF2RPx9/jWXigUYgSH58rVufc9JmpNMQ6v2HsdSOPN4ex
         /rjA==
X-Gm-Message-State: APuU4Z+canWPS+BI/IQ4uoFNUByOE6uZrkAdNaHfrBQNaQaFqKBd6MOJ
	DBNpTNye6fnxwZdz250rawcnI7ToTVeHu4LkczjwiTV0iaJHLNXwsGzfKFFhDbmj
X-Gm-Gg: AZFdTZft/cqAfbIOP8VFTOUgwzP55aBJCpe1QIJlo2w8EqvaJ6QcyFC8hhmMWXtPiPl
	eU/PL1u9r+M1xnn1U0J/MMmDukREamT1LcoacETShz9aC7EVwCQFiTvTqEbIYDTnaDJtTtL0uEZ
	zvXRASyQ271l3oVv2Ks8dwKMmE5mLJBqgvQNfpJrpjfgH2AbkPAquVJZidGpWsZaaqfRaw8wlYZ
	zRaZitpy7uVNOfvoLqwb9ARQ5ghTP88RSEw5Psea2IJHMDv8Q7RIET/km849Ec1N/jzDZ7T4JFd
	WSpCklJh8yc1KV+JJrMH4DrzpfSyPFv2+nWxyJg9IcCHGN8kZXEABgoZ+qhWd0T1jvE+tpioELm
	nR9D3COJXiIj2/C09/ZYO4NZIao2DtyV90aF9TmAmiYbOuKMpUWOZ4iqeHWuX0eoY8z+NNLV67m
	0Sc51xJ9rFAbaFmaY8GJFAQcbez8B/7DTc2l5+Qd9E5ClOXTQqThVre95BZcGGuXesC7nEHjkT7
	teFxJRRflcQQC9MO1g/0BabI9vdbTPpQG0MsT8hrDOzMqyaO3sR02tQuMwCPeXKoYbDIoR2/Xwh
	pgkSaFsXH4KFybKZP3EOc3412Yu9tZP4kpXYptYisX/8nx+Z94bbQIU3c3vUIiSZ48BE0s/65R/
	CG+JHn6tr5U2vZDnd28C5jKyNjs4zlFnTkI+ILIDfjIhjhwK8GehR2Po1KLBW1OIjRZsKhnL9jR
	3bwlLXkPoW1TFkDYjUN/C/aWHYFb8yHNCwipjQt9t1TT3MCQ==
X-Received: by 2002:a05:620a:4895:b0:93f:23ef:d6ad with SMTP id af79cd13be357-94ac2c07bdamr543334185a.0.1796826392881;
        Wed, 09 Dec 2026 06:26:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH 12/13] python/chcat: pass "--" to chcon before the file names so a name starting with '-' is labelled as a file, not parsed as a chcon option
Date: Wed,  9 Dec 2026 09:26:10 -0500
Message-ID: <20261209142611.127630-12-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-IYEBOVSY
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 python/chcat/chcat | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/python/chcat/chcat b/python/chcat/chcat
index 5a9e94fb..27d8e63e 100755
--- a/python/chcat/chcat
+++ b/python/chcat/chcat
@@ -136,7 +136,7 @@ def chcat_add(orig, newcat, objects, login_ind):
         else:
             cat_string = cat
 
-        cmd = ["chcon", "-l", "%s:%s" % (sensitivity, cat_string), f]
+        cmd = ["chcon", "-l", "%s:%s" % (sensitivity, cat_string), "--", f]
         try:
             subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
         except subprocess.CalledProcessError:
@@ -225,7 +225,7 @@ def chcat_remove(orig, newcat, objects, login_ind):
         else:
             new_serange = '%s:%s' % (sensitivity, cat)
 
-        cmd = ["chcon", "-l", new_serange, f]
+        cmd = ["chcon", "-l", new_serange, "--", f]
         try:
             subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
         except subprocess.CalledProcessError:
@@ -273,7 +273,7 @@ def chcat_replace(newcat, objects, login_ind):
         for cat in newcat[2:]:
             new_serange = '%s,%s' % (new_serange, cat)
 
-    cmd = ["chcon", "-l", new_serange] + objects
+    cmd = ["chcon", "-l", new_serange, "--"] + objects
     try:
         subprocess.check_call(cmd, stderr=subprocess.STDOUT, shell=False)
     except subprocess.CalledProcessError:
-- 
2.56.1

