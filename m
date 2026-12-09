Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796778341;
	b=gf4e50Wy2O4NjalCzCo+4s8FiUuXNNWIDqVrKbjjnf1kHoWXgNnQ7/K6L36MKE8veKF5
	 /+PbpdZH5IF/oACHJJNce5Vg26/F3R6cuIlypYQvBGiQvH7X8fUrfUJAU00ghsiajZLY9
	 fMGdOKhx0KlyJaTfCzzPotVwrDbPAllJ5Zm9KkqWN730Crj4f9C6xHJn0a+ldEJ8DtgXF
	 /OQlX6vy0zhIKWV5Z7xmNpXFetfwHH2mvhBQCrWekITtZNqHPqjr4TAOJxPeDrl0yUSUj
	 TvLC9FSHlNjQthLNI495Fv/xekcpYGSSvCA4qsYnEb5AcRNNmG884LdSwxS10JFs2Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796778341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:From:To:Cc:Subject:References:In-Reply-To;
	bh=4+7CUcHmQ34so+xrLj2o2CFfdXEXDeru0TAHOY893AE=;
	b=jUEusCnnLn4GIisDdJoi8Wywq9FRdzZXzivOhzfygzdcPny5A8jVNfEVDSuqslzOIBvc
	 Hz4wcQF8F1kexhACgnCwQj3kosfzjDw6xN6s7QJ7+1rFELGAuqH6HtLof+O+N1oP288qM
	 E5Tc+suGVf67IupAq3/tIj+wmVgN/rVvcRMQxFgh3vGw7Zd31OdJjYNOmWQXMeYJToQVv
	 PTkRftvw4y+XvcxiHPnkQoJqE/H+diReHKqLESo/HW0EzfeIGCAc0usquZJnUx6cLfZkj
	 Clnm3M096/4HGRl0TboEigT5JhwpTIycdADmuGGuvH+OmpzSwiBLonItKiU6c2ghG9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=paul-moore.com;
	spf=pass smtp.mailfrom=paul-moore.com;
	dkim=pass header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b="O/jnANUF";
	arc=none smtp.remote-ip=209.85.222.170
Received: from mail-qk1-f170.google.com (mail-qk1-f170.google.com [209.85.222.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE7D2606A6A2
	for <selinux@vger.kernel.org>; Wed,  9 Dec 2026 01:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE7D2606A6A2
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=paul-moore.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=paul-moore.com header.i=@paul-moore.com header.a=rsa-sha256 header.s=google header.b=O/jnANUF
Received: by mail-qk1-f170.google.com with SMTP id af79cd13be357-94960131b30so12852785a.0
        for <selinux@vger.kernel.org>; Tue, 08 Dec 2026 17:05:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=paul-moore.com; s=google; t=1796778340; x=1797383140; darn=vger.kernel.org;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4+7CUcHmQ34so+xrLj2o2CFfdXEXDeru0TAHOY893AE=;
        b=O/jnANUFfgVCwMelwBZ6HlFsjAuswIG7uNChPZjiDKKa8gPbtwBmhIr7a4lZOLcRNS
         3bpmAJ1EuJ6VBMXUj36DYNRRtH9Nc3jx6tub6DnalLcFd4EWHSLKvGsd7CMXgGhc8O1p
         2h5NqtMF34DRRUwDwqMt/NUgM5IK1+2SLfeEavKqGI4Hn9PYR5O+r2p9fTXAN3CKg4SF
         0SJ2Ipb3rG7zcM+M4nv8L+lfKmvgMDH6TmKtPjftvAqDfDe2sd1YS6Q7yf9U56fgjFn6
         Q2f6UTXphDPfkVS+gI5+hulWswAUs/IYfig0ANz+R3BI6JLLV3HX/enSBE6Giq6NX6zf
         KciA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796778340; x=1797383140;
        h=in-reply-to:references:subject:cc:to:from:content-transfer-encoding
         :content-type:mime-version:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4+7CUcHmQ34so+xrLj2o2CFfdXEXDeru0TAHOY893AE=;
        b=tY/6XjTEPCiMnHbJi5qNHrVx1dCJkx5FuB2HRdvaeW1ZILpbInKu+EKvcUk7w/BtPO
         uFm2O6xwC3CAGdjJMR3FZFPF3Vzy7Wd4RMBh25ng/wQwhaAKx8/G4yl1mOGy3OpIbZ5y
         X0CYkf34K7JTEGmaeqqGB57p/5SFqpvQpRcMrLSU7DPyuub1iEZu4O9xa3rBpcxcYCeq
         L7flikDryaG3muLLRk3OfxcINxtYaJsebeepczyEQwhbgV0Ju/dsoO2AvrFfYgbVkLE/
         nAxR3zGOsVJ7w8h6WkER113O8z6YP+7Mg+dWJAmp3wcFRTS6ow7n4Cs3gRvnCOYMrxtG
         oOaw==
X-Forwarded-Encrypted: i=1; AL+hErG3nC9HS9u3QkoKwCQVzG27CAW84r7+Srvq5/TFxuvbhklYA0ZSmNhEriU6ouOYDxr/b0t5stmS@vger.kernel.org
X-Gm-Message-State: APuU4Z/uag26Z6psftFBtWdCA+Hu5/FwFn4jK6sEfcTf2X4FEKNHRgWT
	rzXf5plOiwWeMT9a/HQm7QSnuRIAujGTl8iQ+fxeHSXT2qtmaQxVNPf8aa6lnctGnA==
X-Gm-Gg: AZFdTZeUa42BWTdWRv6wWSUSJpL11IQoQXu5sVARzv0nJbIFWZsQJ/CJz/g109E7esi
	2sgJ38pHPUc3p+ivbnBvbavKJAbkH+XFzY07Umr4hCbkss7TBNFKG3XWlaXcRGiHZLPS8+dnHgu
	Zy4y1OGcwWI4Owe5o4SvbPJc3f5aiIjbJ5QEsFhUHrvHmSqAubSPEcJwQ2enEGFxuKGfSDqGBi/
	H/zXo21/UV2yn8zU9gYjWWCw0fuEFKxLZHzhVpIN1ZBk+/ETpyGBoGyz8wgE90vC6+tx7vZW2Il
	T7XGP9UlRLish9/Dfvtr1woDgf1j6jenwyX9S1xXhsY7kOLshPy8IkzVlFMJxlc91UxEbxBiZE2
	UWzf81WXhucIejkYn/ISkgns2QtuvN6hz8GHu9N9eeEirhyzTMr5v7xq2o9XgIT6qA3mit7V74k
	/zEhg4a/MGaL/DASb4CoGxHhAJm5Uue/3W4Q3DKt440gxYvgkibJP++NRhxaOFPqWcsb6LOsI0A
	2k5S8+mCb5AOUYlDHPkD+Tv/Mj0oFQU+AzgCE2Gw3O2jQ8YW3tI1OvaEL7UBZ9V66RfNYkl/TF5
	m6NnXp0AOncN8glCUKVwraI0VLKk9oAA9Wq1Zr6YggE+bCsmPFDnpvo9jNRTQ2nRF9s5S6Erpe+
	VqQllwdLoO3d+BE1UUTY6mdifIZuXnA==
X-Received: by 2002:a05:620a:4155:b0:93e:c12c:f128 with SMTP id af79cd13be357-94ac2ea260emr247045385a.67.1796778339771;
        Tue, 08 Dec 2026 17:05:39 -0800 (PST)
Received: from localhost (pool-71-126-255-178.bstnma.fios.verizon.net. [71.126.255.178])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94ac441f01bsm55391385a.16.2026.12.08.17.05.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 17:05:39 -0800 (PST)
Date: Tue, 08 Dec 2026 20:05:38 -0500
Message-ID: <bb350e7128e4da4509747c592efcad65@paul-moore.com>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0 
Content-Type: text/plain; charset=UTF-8 
Content-Transfer-Encoding: 8bit 
X-Mailer: pstg-pwork:20261208_1847/pstg-lib:20261208_1629/pstg-pwork:20261208_1847
From: Paul Moore <paul@paul-moore.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, selinux@vger.kernel.org
Cc: omosnacek@gmail.com, Stephen Smalley <stephen.smalley.work@gmail.com>
Subject: Re: [PATCH v2] selinux: do not include the creator sid as part of the  superblock context comparison
References: <20261208203307.32374-2-stephen.smalley.work@gmail.com>
In-Reply-To: <20261208203307.32374-2-stephen.smalley.work@gmail.com>

On Dec  8, 2026 Stephen Smalley <stephen.smalley.work@gmail.com> wrote:
> 
> commit 5473a722f782 ("selinux: add support for BPF token access control")
> introduced a superblock creator_sid field for use in BPF token access
> controls based on the mounter of bpffs. This change added a comparison
> of the creator_sid to selinux_cmp_sb_context() when comparing the
> security options for two superblocks. However, this breaks mount(2)
> with EBUSY when mounters in differing security contexts mount the same
> superblock, as is the case for NFS submounts and exercised in the
> selinux-testsuite. Remove this comparison; the superblocks need not be
> identical in creator_sid, only in their security options.
> 
> Fixes: 5473a722f782 ("selinux: add support for BPF token access control")
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>
> ---
> v2 drops the RFC and fixes the description to avoid a spurious
> checkpatch.pl warning.
> 
>  security/selinux/hooks.c | 2 --
>  1 file changed, 2 deletions(-)

Merged into selinux/stable-7.4, thanks!

--
paul-moore.com
