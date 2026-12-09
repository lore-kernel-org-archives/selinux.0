Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830166;
	b=rw3+wDQWU2RvX4KojXkV59KcT67vy4WNq7o5mbpkgHMZzjjYCbKmVOZda+Vn0lRo782x
	 SWaG+xQsbbhNMIwypO8DFUOK2cFWeXTRYiY2mSnSfLIdSBb9RlY1n+XbjgJajWjG1Z46I
	 ByWF/WMLl5xRjGrHocxZpV8hYS8Iu8EVNK7bM4MQI7OmIHMMGBecL7nhY5KIYpcAbqCMX
	 1pLVEYpGFUvm7DJkqVMm5HzR90wz6Ek6elTMWid9HuwVabZURh8a21nVgzmOVKpMUScmE
	 qPrP9J4MW2T5NdnqQzxwd0Vn6/mWYp0klhj5Xha1RjHb5TxcSv6G9luc1jphNy8hyAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JeYWkoy0O6zdu3R0UB4meVZAwxp+WjrjEGdxk4cAZeU=;
	b=14mRWV/tTo186ZvOZvyNpKlfCx0jicCtK6DxfRfuJMiUTT4ynPTsgdX290vnZ9ychy5V
	 abWB+WTg/BSbfMo60wYhvRUQEm/ivvb9flDsDbQZZMCZeKggrmRKawtD/un2FBbgftznV
	 H3HSqZs5olPvJBZhBJTzUzfyKZBpA4Msgw8EmdSEmdqDF09SHWklhcdLulW8AqrKEyzqU
	 Tskx+DHnRcFGZm8QV3ayu4gEjfN4DA5PUR+DWiBt+r07wGKqX21uvGCB9/aijWZAOhUue
	 x4QCCL4uabxYCFlMput/SJDOWOAwDul2rekmduA3qClxomG2Q6rLbuxjuZnG9U+Q9pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOsYfDjs;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85B86606A688
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 15:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85B86606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cOsYfDjs
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-921e822b7f1so13909526d6.3
        for <selinux@vger.kernel.org>; Wed, 09 Dec 2026 07:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796830156; x=1797434956; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JeYWkoy0O6zdu3R0UB4meVZAwxp+WjrjEGdxk4cAZeU=;
        b=cOsYfDjsCnfVJCNRlQz2yFo2XGBwq/pKtSUtE4DeFgOno8pBjiXJ0IC8UMwtvUe2Wm
         Ra5Zv4EPYaDlfmWDI5vQZdgZx7ociMCBs40btRwEQaprRXROBmdyTQa71UL5CfFqkdCr
         1lShe6j3ppt8cYI9GGFE3YmuZiibd8vLnWEzhKf4MerSezXE6xJ4dyu0Or7RdJ+HJiGf
         MvPY2wGVqBn7pzlWSrRwTELo8Ykt6tO80w2hMOuVmZjdPk369k1bkGHHl44D8OSyehSu
         QvpUxDdV9nGrpeGzW07JeVSmqk0785u1o//hMDACrUf6ONhqlkSCj4pUsEyFqe7721tW
         XBTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796830156; x=1797434956;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JeYWkoy0O6zdu3R0UB4meVZAwxp+WjrjEGdxk4cAZeU=;
        b=17o3/ujR5/iRuM3Mp+RGNk6F+9WkUV9mKvxjHW133XumLY0oRle1e9wFMmgrK0D6AH
         dxf04W7SoLXLxO1fK1nK50fN6AiHRBt83ll0SacHrD0XbFDTT5H8eRNLLMUUBmObpT5i
         V8whD2c7DtfgReZ4GQET7gqK7UqhjGBvibbSd56FGA3WexDpr7dIP/WAkSY5NBi59FNH
         3qnoDXssaQZAOXdVP69EJlghuO6ob/Sp6/Wt5o87xNIF58y074ZGBsJmLoV8+K+qU7bR
         G7ZzFk2UDBDHxJyPm21D5br+J5G+Kg7qoI1TZH6R4fphdDW6X7UeWMsDlh1blGx4ekC1
         6l0A==
X-Gm-Message-State: AB4q+uFoA8WNZGU2p7I7zy7Rab33mvow5I8C8AlDTEufExS//rYHkotp
	7yqIMpEB+dV4IkCV+hdeRrn4apUOSxebjb4E79vjebt+MqSF8eqdflYp/PP8VM/y
X-Gm-Gg: AZFdTZdJbZ96zEIFgoi9eLstn3ln/Jkw0lb+yl1c/r1FMpeEZoOD4cvjD5Win8A00Ql
	BuPMmELnApp90kVFx4tstM72umPHVJ53esgDAJRmKkq0nuFO0RWObEVaWYu1AO3BgW0LxJx8EL6
	G0z38FU8HX9VIT/1ZLTEKxxXYvpdBB0TghXtQZiAysFMyMc1zUhfnp+ji/HjW6A0q5a2zRCXB7M
	JoctTjOzYEYrsZ+qHOJBYYiHlW/4xhzOH/xZMZb0nRVVgPgLoGlkmk1O0+s2WD4tVSOaM/GFo/G
	1EKdRO3MwZKdVZ8SBUbiwBoLCvAaQ2JKQzCp6+e/6nz75qaPMO/+0fTIdUi9i6ZAoJYWF+JeioR
	fqfUnJO2c0Mqkhl0rWm4LVniETvojXDl5ROhNZGvmuMfCgy6RfxVtcv5YXXc5nchP6IRd93o6Og
	r07hsZknLyCA8gDjGwcEGqwGhhtXx9GfEjVXQVuJFrugKykQR/grliTTmqIVwMopuyGPeu6UWOR
	T0i1hAgMDfOsypiP0j7MEldtzvTAWzduTck+FmHGHp8T0lhiYRCZymchMInn1AMQ4qYOxqkQFAx
	Ulq/iqA7aQIEnq0+pNdG7QfWHrKGcQe3MkzZmDl1cgHxkv3ixhH1fHy7+A7tr+FgmDaXDEV8kyc
	S3pCwgq0tECfy8tN1TZxzR7abnoLKqrfzAyWnk8mn/0ID3NFM0d5rQP0fVHGMCEwTc+qrwH+3rZ
	PrlJdf2vxrN0Nrh12nSCx+eQ6GPEjIDvnKARsXxP0mO8yekA==
X-Received: by 2002:a05:622a:5c15:b0:530:430d:87f7 with SMTP id d75a77b69052e-55e7d9f87c5mr40358371cf.47.1796830156574;
        Wed, 09 Dec 2026 07:29:16 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55e7c45bee0sm23557121cf.15.2026.12.09.07.29.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 07:29:16 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cahu@suse.de,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v2 04/11] libselinux: keep later exclusions when one exclude path is missing in selinux_restorecon_set_exclude_list()
Date: Wed,  9 Dec 2026 10:28:42 -0500
Message-ID: <20261209152850.17653-4-stephen.smalley.work@gmail.com>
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

Reference: ANT-2026-IXRZK83R
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/src/selinux_restorecon.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/libselinux/src/selinux_restorecon.c b/libselinux/src/selinux_restorecon.c
index 0cb4c878..19184b88 100644
--- a/libselinux/src/selinux_restorecon.c
+++ b/libselinux/src/selinux_restorecon.c
@@ -2002,7 +2002,7 @@ void selinux_restorecon_set_exclude_list(const char **exclude_list)
 				SELINUX_ERROR,
 				"lstat error on exclude path \"%s\", %m - ignoring.\n",
 				exclude_list[i]);
-			break;
+			continue;
 		}
 		if (add_exclude(exclude_list[i], CALLER_EXCLUDED) &&
 		    errno == ENOMEM)
-- 
2.56.1

