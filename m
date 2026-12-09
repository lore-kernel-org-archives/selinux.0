Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796826393;
	b=h6GcPyTuWdUtnStbGbFCQENoL1BL0TQ85aOjeWaHagRZa5+ZF+WASZF3TH0lHiek7w+R
	 CPr0altDbDLvrn6Ny4BmKx5IJz878AFmhUyVIVFLo3jx8BvHHL6rauc1XDKtmjwexRRGz
	 B/s+Ohw5bdfOlv18ypPeNXhEkkU2xm/dPMCYHrnzrz6ENqyN5lYPVtyyjOPv45TJG09WW
	 eRtHfYFaxsbAPn32HOx/MdzF4h3QcHP+ghv3RcnrQKcKRpJr0b0+WJ+IuGLiDJi6ebCGH
	 wjBkd/z0u+myWHKlzSgHFRj0IcywUhZFAnr0dZ4XveDY/+PAx38zMxCmb4QxJp3yy8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796826393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=aolWkSdfNt/OmoyruTSicIR4SghsHKQ7wIhSu7Ktnzw=;
	b=zyPZiJDg7kWhSQyXiOTvjlwKZQtABCl3a8QY92fyTsopTG7yQflV/V08hnw1xbNwbrzF
	 G8eJ2EjX6xz9iHwSLVMGjPhqD55fk6qXJ71a+7I8vqoME1MEkIBc7aJtqv7OBGyQLeitJ
	 8XyGhx9bUkNeU2/mPIuL140kmtJidSGFUY0dM9xG0dLOd+ujqcRQRewXbS7DamCqTAckH
	 Mxc2k2x+obJHyUmAn8t3tpXAX0udN1i4qKCrnYmgoJ6ibOypzsFYmO0pjJQ2Olpp5+LqV
	 grXEh63JoFSFNx8xt4SY6yfJ9KGRDRiqyVetMPNODDpYScSJGjd1pgotS4BMCszCEkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuHJkkCl;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A551606A334
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 14:26:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A551606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zuHJkkCl
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-94961b68685so96876585a.3
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 06:26:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796826392; x=1797431192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aolWkSdfNt/OmoyruTSicIR4SghsHKQ7wIhSu7Ktnzw=;
        b=zuHJkkClKmbM7H9wpszrddcBPF4eclwTo/RfmBn6a2/snCn3BexCH0J1nZFOdc6ZhA
         zkHJQ1NJhlaoVgHpADeOuMB7z7uEspKDWt2so8wkKLEjcY6cS6R2uUpA323bCrTZ9hnW
         fWvg7hSIBrPPxbRNE4tgQ0EMKhd23KbwVwdaVdb+yAxgvs+wOfh8na4/kK5u0oscihjo
         fFh1dLGBwF7AxPM77qXI9GsBoUfdyERLxStLHAa8il906WTC008FIge6siDTCgspkAQH
         zT3av0KMZQWFofD5LRa/Sxexzvkia7FIiR0KzpSTZsdLCPylhPeC6owjGLpYsjGUaC/1
         X9jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796826392; x=1797431192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aolWkSdfNt/OmoyruTSicIR4SghsHKQ7wIhSu7Ktnzw=;
        b=rtjVhFTQ+Iug0DPwfIPAN2AeeiyueefQp8QwAnC+wKniKkH5hfFtUzvL5wpjOi5lAm
         hrvmHWbZZrF5a6dV3sKuxUva0K7itj7risk+m3MjKKN0XLFOnkmujpemy9jNxmsdqaEa
         hSVQfuz1FS17xUgsWnqR6tTZufnGnspk9QzX3pUeqVMNkAI7GIHPJ2FHwgJKi+78is1T
         ZvcnXHhyCoMHDM/exdP2xvlovIq1z+v69uOkhWvaeqnzsF+QwLWUbZCJle76+hajYM/f
         oPuOOnKajGPMjaTUTmsK+Slqz2mFxNuGBmwC4uMXZIfYIwK6/43f7tpFa5l6fRZ0RcV+
         EGiA==
X-Gm-Message-State: APuU4Z8fOu3FpvxvVd5JRFYEj4AdTQgRPyzBKjwLrjPmR3yuqabOwZii
	norx6zWMef3tIDMRqJ72KGktwmCNocRIw5W98IX9OjWn+2jJ63jpyQ4UhwL3jkgK
X-Gm-Gg: AZFdTZcc1oMT/dfRTQSTqsp4BtOouFFIWChVg0Fj+yJrpnCBHYV4+qAZ0AlyLK+SJRP
	FBiTRKinuyZXkpaoXrbJCJpFbynePfPBvbgWoy1VrWIKMZgpymZDKaCUeUjz1xgDwJaNlnS8skz
	Boa3ul0YVB93Qg6LmPYJTTb8s5IWJRo+5RP7ffTz4Evm8M2MiJksyU7O2uAb/IJh0YiAXUY267u
	BLA9SU9l3Svlf9/ZtuxOUkQIUO3B4KLjb6WAf+XvXbxVRPBbIR+uz1cXUul3+JwrT0T7Hedramf
	kMccJWNEbGjn+xMNjgHzyZUbzseHNy9Iy6SNLrmO+ConhZKQETrmuAnN42x98v6gxzxxjaSWwKH
	4zF8ySXrK/Hjbbi8jYczlQ56A30ssBG2gTAkkWwSqScUqxXPvxm/bCTzMgI3k+W1KU+dnsL8vHV
	qtwYOylCUduRZRTe5XeyDPrOnVd9b1Gnc3CLDTmO2qumVTQC843oo6hp8VfyNIEhnx5XPNC2iiT
	wJ3pCcJEKk+nC2fnYBcerkGhxCfjPHfa295Z3lGUi1eC6wxTJaW7yK4aKBSL/IYpOdj8pvsTky2
	sNkth6kfo+JK6eZahThuXTc0dOgFraZbSP+V+N2nYtUOxu0C0ZrbZ2NdBJ3y3Wk+iyE+NTuyv3R
	HhKKG5sNi+paMjeJC6O7VFfgS6NWWUrw2Wco+/oXrcTv2RQJ23zsWEC/0L4Z70AK7WMLJGm/Jsb
	IvI2kfFWm8QprKWPKX4TzemRI/XyGHV2qjfCduC9/9M32OhQ==
X-Received: by 2002:a05:620a:29cf:b0:93f:2ab9:729e with SMTP id af79cd13be357-94ac2e4a083mr554900385a.21.1796826392308;
        Wed, 09 Dec 2026 06:26:32 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac44289eesm189947085a.20.2026.12.09.06.26.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:26:32 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	Joe Nall <joe@nall.com>
Subject: [PATCH 11/13] mcstrans: do not cache the upper half of a range in untrans_context() when it contains '-', so it cannot shadow that text as a whole range
Date: Wed,  9 Dec 2026 09:26:09 -0500
Message-ID: <20261209142611.127630-11-stephen.smalley.work@gmail.com>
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

