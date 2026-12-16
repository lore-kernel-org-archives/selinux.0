Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797437730;
	b=zwL6lBWCS5hC/l2TakUHlr6cS388qqJjnCb+RbqxDeegY2Q7OATmWZSilXv6A6OiPzDX
	 zy4akAaU8WVOU8SoGCrwJjIhdFhFKFSi6AYKqD9m+NPZJpgVDq4OlUme5xIRUhzbffwkx
	 YgodXGQED1E7/T3ZYH9Wf2Hkd5f2a7istfGGF+5rQ7dPKEc6uxXKvPUIpxxp1CQNOGyZQ
	 DFAioUcQRx3ybfKXe61NIsiL/qpAcLVoZi1/1f1zJdu0nr0v86a3CGIZqpUHgcKwWB5Ox
	 +4hIbd29BQOOxakppyHb8oociJo39nW6IXGFzjYcUsSdc2xcKd8B70+2BteVC6xHZWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797437730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=pM4XCjOMVYdFA1mXIgESM43+dq83PJohv059eXsdnbg=;
	b=mxPeSZNY/PCk54hmiPgh32Inaxg48WnwBu+5F3n1o3t68NP+8DR9Qsi5cTeyho9uYJDd
	 obnzQuBCWRw9DWmN/KK0wOWtegEykJP5WlShVZaMEJDsInEEYein5tMdATIaFlsLJ2+O9
	 Bpr3AlqWAb+T6PhGz3LXMFngHGwDYgE8LVLwo13zt8WIbDAsmIZGZYKUqozyemgx83t/K
	 rGGw7VrmEYBx7ZnSxF+R6sVfgGws/O2ZO9xQmk5XvYyLNteIret4FWKzIM2T1mo+hLCqy
	 xMxm3blHc3xc38Mrv0oL2LLX/LJbPdXEqm19IPVyFWdDRX+yHeFEeTGQiYBtmZwKOmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=InJNwdzy;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF237606A327
	for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 16:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CF237606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=InJNwdzy
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94caa6bc4d1so289439085a.1
        for <selinux@vger.kernel.org>; Wed, 16 Dec 2026 08:15:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797437729; x=1798042529; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=pM4XCjOMVYdFA1mXIgESM43+dq83PJohv059eXsdnbg=;
        b=InJNwdzy7PmBCxnyL1aV9JDoZCrLFaYujmVYRVu/jtL/0e7UGPMfSjNaZxAzM5qGgu
         SeLKV3Nb+zXrvdw3Y6Zhy3f1ONYi3eYwq7aiMgRq+0/Sw4io0e0ZCygSUJxCjSbICNHO
         o+MCyEmZgNffH57fiwbOezXUVMcGOJb3hFYn1r1rgkJvTWbZ0jctat2UPhLCCFrjkv9F
         2fngaZ539pycjLhAtQu/nvbdw4JD8Au+ceNhcITGx5C9+i0shd5wCb5K0bQhSepGlVBc
         9cnIdu9AgPfJH9LioY56Tierde+9gr00TbDBe2ZUNxIf8YXZLpdT+dQqefdSaDEavEyG
         xFnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797437729; x=1798042529;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pM4XCjOMVYdFA1mXIgESM43+dq83PJohv059eXsdnbg=;
        b=aoQdlMnflCoTRiuEy/7IyxfVO4rI2N3lePqXRYGAyO5X8/ytAVUbCLbFyyd1edyusW
         dbqUYk3hiHRzlYWneFa1rmihQmMR3JNWwGl2QK5YN1CIDl+z8r+g/zj7kcHB2YQvy3Wu
         gWJXiK4S6c5qD6wOJfOtQZESE9SmowEqxmQnKq/rIfWG3ev1+vrKisMrpmOjxCTCgJFx
         yk4ynPm4x5AHSw02CT2hQIQK6S2eHtdrdCxHzpCnpDiAuY3IVVlV2shIzVeEcLJDwQGU
         /xjOhwtk/Obxs4JisRP3FZ+r1POgO/6wO9VqepSpKwkpyHLxlAEtHHma1KTt5sNHNuS+
         s3HA==
X-Gm-Message-State: AB4q+uHgYYhoCcyvCS0dVmcyFu0M73+IdhV0bh8qe66E5cqok2KcXeAh
	ESzy1aF98HoZLV29v5XysNmLRWatH1ow95elYWBTouXTGcYgRQyXxQocmc0VMkTb
X-Gm-Gg: AZFdTZfy2Esyrdc8lSBMsWCDUZ+z9tk47ETQsYRoAK3J7c74MNwHzmAj6oE9SOKyc2Z
	oc1NsLybXaQqb4OyrxeAPCOiN7ymLCNTkhHhnxrgj1L13YgT6YdGYXD4mdis5tOVxcIGbCApHQc
	wfDBR1E/saatPNnnP41yxIhed/VGOVJeFsPKW4+kyZHPX1FiDBoKMFfA6m3It5bARiXPvTUpP6D
	OdEfxaymmP/4/xqsspOxeFPtB9uIvqJPOhqBhum7OKf6LrCgHn2i+LYi0a/j/Pjxi8LOBGJrPFL
	rvMk1K/KvltkLgz4Mml3xI9MWSEa66/PGOe9vH7cvi4d+QNw7yAYHr6+trXTJcAZiaTP5j+E6OK
	AQ2CWbF2xCTCzFhRd4KJZ7Mh8z7CoYZue54IVp9D3S7V0IUwTas8uWyFq1xWMC7aom8/Sh8AheO
	3gXWtNmkFUY1L5GEzWg6ZllNul24l8VoseUT3O1fkG3ayvnTOKvkNId4T1DZfz9TnWqq9BCDkXR
	JfUFyBpJuaxbouwzNHv6hJOxHerrjmhMEFYDCuiWQbv7/BGPyL/D43vscYn3SS4moRv73XKt4/y
	HR1YezQucZerOxp4t2oPeyWBFvQaXcj77iZLYPFQseDKX6Qih2Pnxtmx76knJ9Xr02AyGUavBrL
	eMO2jhbtkyri36X0Xk9iXoJVeuvqlxSDiWtO11K8gfVQA8eMOuXNk9ElnrA60UGsrbKwZsCiMUX
	0yw/RbUA/AMUYPjlxIqalkfqB6sB4Urtc1lvfQU2QsZM9x58s9K7kYgbYvu1s4mYb2B25T
X-Received: by 2002:a05:620a:7008:b0:94c:9233:ed53 with SMTP id af79cd13be357-94d7c8acf41mr437491285a.3.1797437728724;
        Wed, 16 Dec 2026 08:15:28 -0800 (PST)
Received: from fedora (ec2-52-70-167-183.compute-1.amazonaws.com. [52.70.167.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924358474acsm21417566d6.35.2026.12.16.08.15.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:15:28 -0800 (PST)
From: Stephen Smalley <stephen.smalley.work@gmail.com>
To: selinux@vger.kernel.org
Cc: plautrba@redhat.com,
	omosnacek@gmail.com,
	jason@perfinion.com,
	jwcart2@gmail.com,
	cathy.hu@suse.com,
	Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: [PATCH v4 01/34] libselinux: tests: pass CPPFLAGS only once to test-load-policy-version
Date: Wed, 16 Dec 2026 11:14:36 -0500
Message-ID: <20261216161510.920406-1-stephen.smalley.work@gmail.com>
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

The rule already had $(CPPFLAGS) when it was added to every test build.

Fixes: 2ada796dfeab ("libselinux: tests: pass CPPFLAGS to every test build")
Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
---
 libselinux/tests/Makefile | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/libselinux/tests/Makefile b/libselinux/tests/Makefile
index 73651118bc84..96fbae27c416 100644
--- a/libselinux/tests/Makefile
+++ b/libselinux/tests/Makefile
@@ -86,7 +86,7 @@ test-digest-inputs: test_digest_inputs.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=realloc,--wrap=strdup $(PCRE_LDLIBS) -pthread
 
 test-load-policy-version: test_load_policy_version.c ../src/libselinux.a ../../libsepol/src/libsepol.a
-	$(CC) $(CPPFLAGS) $(CFLAGS) $(CPPFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_policyvers,--wrap=write,--wrap=sepol_policydb_to_image,--wrap=selinux_policy_roots,--wrap=selinux_binary_policy_path $(PCRE_LDLIBS) -ldl -pthread
+	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ -Wl,--wrap=security_policyvers,--wrap=write,--wrap=sepol_policydb_to_image,--wrap=selinux_policy_roots,--wrap=selinux_binary_policy_path $(PCRE_LDLIBS) -ldl -pthread
 
 test-auxiliary-duplicates: test_auxiliary_duplicates.c ../src/libselinux.a
 	$(CC) $(CPPFLAGS) $(CFLAGS) $(LDFLAGS) -o $@ $^ $(PCRE_LDLIBS) -ldl -pthread
-- 
2.56.1

