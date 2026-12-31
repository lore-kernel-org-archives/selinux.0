Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798756004;
	b=xjOfnSJM8xDh+8c+F9x97G+T6OV4b0iN5uBGATvTLVJqoQnzAZO3gx33DmBX5DyU1YDy
	 xCQksgyOfU3TbGaH44xRapX5MMWUxg9+dDLS59jaqDpbFMaCnyNuoRXtCW+HZx1Q5Md8z
	 yV/D+CC9PrIdZyvTfs+LsrARLytOwDhekvOzikTTle0gdXhQODDJpUrCd7IgiFM6n5KpM
	 mileb9Nco8lTaYgPEeozN0antsE/SPATQkRFECQSnKRIYV9i3WHoexNnfI5ZY75xXqbVG
	 UOKnJoY6SrCRM2XOVZURbVpEggSMX+/gWk3ZTiP7qSsb4B/HtbzMxxtwP6PZ8xpWvpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798756004;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
	b=mlYTDYjtDBOFmKHy+aO9JbsP6d0bNlVc/n5jx/JW4JI04t0OUAyFazGjSDlGEIeTe8i8
	 h/D3MEllKEA8KNAH3DBPkJhTXZqEIEbQqgaYG/r2o349ZNXPkQa7cx0zY2xNTodomz1EG
	 KBXgQ4a8RRQJ7ndsaYVUPljmzeUCnjEkMXikrxzSutKLWDE94obaHJfqp8i1xLVQahDSJ
	 GK9WhYMd1BWRchNksHOINMbBspDsnTejsCAixs6oqHkhzipape6cAbXcEW5Bkiv5kqr8T
	 9wUbycSgkDEf/f9M031f040BrL65h9VcYYqprchMaL/lkksDQejKGoR6+xrqETuLCBA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD7o2Yh4;
	arc=none smtp.remote-ip=209.85.161.41
Received: from mail-oo1-f41.google.com (mail-oo1-f41.google.com [209.85.161.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DDD4606A31F
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 22:26:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DDD4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aD7o2Yh4
Received: by mail-oo1-f41.google.com with SMTP id 006d021491bc7-71ec031ae62so4524855eaf.0
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 14:26:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798756003; x=1799360803; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=aD7o2Yh49FeGy2bSG9znSNAtz7z20pURqmYBBxcoLzFqxaORpCChn/4SNDFAIm/zSM
         /mTFY818xBnJrzL11OHNGtRXcFZ3zPnNBtdHU1tY6pDosxY7HIVeH56FCmev+bpl9DU+
         jmXwHjtFbEYH3SlqDjV+OSxqv0RsSEutBHbF048MfzOdTeHr5ijOC4hv3DfqBHBr1wQx
         PV41flhcWDfIdXSPgGLSGMTAzlJUzLTPaq4G2E/FPlR70ocMvmPuS5PjUySkE/YfCR8s
         F5XuqH3t2FJ0nYXLxDl8igl9/8j5jN6O7AHiNxu+k8dx7KMPySCopzOYuZwdo9UiYvov
         n1Fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798756003; x=1799360803;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4qNBO9iWfymn2aHnk6s6KKZaBV+47dFxVtZVg677Rfs=;
        b=G9zwNpbPVpErYWmlCBio2U/Emz4aljP2jhzUknNLO2e9g0aNVJMNKyM+P8iR11tSxg
         T9Izea+CgJA/llSVNC5DJkF6UWnAv0w0rfMN4b6pouSMFNtTcYv74YAJI82IgpXaLZ21
         Vpx/EH1jb+Um61xfiPqNLumlHKbRKdL6aEpLFHOa8ocmVOpe0vBhDuTSW8Mr0tUO2iUM
         jzHD+j8RhYJEKgo3ctTV/SkJ/POdsFzrnb55XAufqb2LnkFymi7XpBCReDldhISoxAOn
         Ct2Y2GD7whZ/A45DDPwy0L8f0J6oQImOQn6k8X1bvBbLla+PwFe/WJGZT77rJSW4M7nG
         j9Og==
X-Forwarded-Encrypted: i=1; AL+hErGaZDgyE74dlT+9fpMV/EujHYoqdtQkXdq3hNSco6BP5Wshxc69VarSVbL1VwxMpQEujUE083jm@vger.kernel.org
X-Gm-Message-State: AB4q+uEnESzYN3yOwmezoe/e0TfOzlI0K/TQ+0SaSbcEIW4CvyDV9TVG
	d4gaRSI22u1YIWsDE/+lvNDcm8tjNK+j+79CaBduQQ3AFSDNA5+EXM+s
X-Gm-Gg: AZFdTZdn2bv3z9KQs45YKDDLhrO5eJKNaBophkHgcuqfNVpCwlffaKJAVpkPvOxTMQf
	ZPA5t8zfpxxs5kpOtpCG612Hr1LeEckzciR575D3UFftp7Fa9eJBE+Gv99faBiE6cTj8+bb8gMj
	3DLjNwID+TrsAwp2yiGsEr/3l2RE8iOISlUqqT7pj1WXAoazvmX5VXlljkTejsS9sfQ3qqvIq08
	J7HTQQ6pbgtido1NkGQWMBXNUzPPRVqLJGHiDdg57SFgENxiMePRNU+aE/vif+cw7jzlGXlz54W
	apJlt1qEf/Vap/yHQiECsvomDkcA2+WE0BCxR/7Wqb1BmBQzqymNjtAmBCGoZq/I0uHUpc5Aixs
	pBh2bpSWHsoYiN/rSdr1S4s4NE1nfP8NxeDZU81yLhaMCbvwor2mlfNKPnNUxOmMoEh9Sd0QKaM
	x9CDtXtpyJPsts6+/Stm4ufox8ZCHGKluNY17RvF7PnaIJ/lXrJbQ4JLElC+BzI87G2x50laBlI
	bFO7cUxEmB5uAulZBUr/04nJZ4k/PSLqctgAl1DSTb8fiZrUS752BJr4y2JbJMkcAtupBqMwCgm
	C6VjRHOCxd1zfTe964f90HTtZe9DUoVYu+y8849SMP00+u9gWctkXDmsrH9KqwQpLH6AiGmqRFD
	6XFwSdl5o2wjMQmHnWQ==
X-Received: by 2002:a05:6820:201a:b0:725:897d:d877 with SMTP id 006d021491bc7-73ac7113273mr21671544eaf.71.1798756003538;
        Thu, 31 Dec 2026 14:26:43 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-732d3ee8ac4sm26027079eaf.8.2026.12.31.14.26.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:26:42 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Bradley Morgan <bradley.morgan@linux.dev>
Cc: Christian Brauner <brauner@kernel.org>,
	Paul Moore <paul@paul-moore.com>,
	Serge Hallyn <serge@hallyn.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	James Morris <jmorris@namei.org>,
	"Dr. David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	linux-security-module@vger.kernel.org,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-fsdevel@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/2] Revert "userns: security: Inform LSMs of capability check during userns creation"
Date: Thu, 31 Dec 2026 16:26:39 -0600
Message-ID: <20261231222639.161011-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
References: <EE1D338B-6727-40C1-AD95-4ADDC4967C20@linux.dev>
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

On Thu, Dec 31, 2026 at 07:11:17PM +0000, Bradley Morgan wrote:
> Huh?? What does this have to do with the bug??????

Nothing, the fix is 2/2. I only reverted this because nothing uses the flag
after that.

> NAK. This will have a user later

I can drop this patch and keep the flag if preferred.

Thanks,
Danish
