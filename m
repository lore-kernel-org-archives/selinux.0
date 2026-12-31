Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798755650;
	b=tzlK+rwbFISq1fFBQ8/UHrjEBGss6Z7Vax75/3LfFhymnV1UZ15kyBYEyKGVYqlX/9wJ
	 2nZSGS2q7VispN6b29n4YGZXPLVBD0WS2ZNJkQQXgLPQ8UP1IOIGyo1+FHF6LlBllHJHX
	 UNENIysHqZ0pfD2UOJm0JuTmA0RkJjjKiIEQLFMfSZxys6d8nIeSHA1w9l07wXkHWYJ+E
	 OjeHxhWWhqMMAiEjFzgWFmd/PLk8la19dKMOA0hLT9R+IosaJ4SHwNUcmEsQQIw+UTcDu
	 lbxrNWmBWeC9isUJmuyUoTBeruCwn1wHzh5u81SPpB/aycF5aVHCjkEkTCWDUjz7LJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798755650;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
	b=IvNf4P+HQ4XXBP/uQ6yJCZ2Lm2fuGD1GQ3FqesqDsbzoxHyZt9Cw57nfFn4iRWbCIBDg
	 DYvtIkR0zgUfLdnSX6PbkZhwzeonm/E8+p87jvWnB9fwMuojhxFBlhz1yj5Ap00BvGe9c
	 iOjwMGEdvpwr00LoWjzOdoZCmyfEbG/8vmEv5mZv0H5HkXbcAW9gKjNoD72aAvy3mvHfa
	 Llk5zfjDwdQOS67aRzXgvpwVMYRpKYjWx0l4i1DJ2/CAd7SHfktLaSKgRPC06PlHyRv7a
	 Ho7mlenFvGWGm/EGtmnEKuPDmsnsN45Rtp6Fy18PuaJPl9yDz2jBAQgvsoAsMlO26cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ozl5Wchl;
	arc=none smtp.remote-ip=209.85.161.44
Received: from mail-oo1-f44.google.com (mail-oo1-f44.google.com [209.85.161.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 030AB606A684
	for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 22:20:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 030AB606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ozl5Wchl
Received: by mail-oo1-f44.google.com with SMTP id 006d021491bc7-6e560e00a86so5092715eaf.1
        for <selinux@vger.kernel.org>; Thu, 31 Dec 2026 14:20:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798755649; x=1799360449; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
        b=Ozl5WchldCR3F50Q65qzMQA+jc9EBlKOymM1ovlmFEJTLc3+ilHP26VDZsoXT+EFem
         xAYs1365SoZSaAj0RHXtZpgnPLSE0O9yKlVPuDZr9ugz/IEsNoE+ASGuyrG3x0jHH5In
         PCX2RAMak22Y2UYR/HmYTgkTq93ZOWCxo4VGW1k4hbQYe3vtk4r9V9gRaUhvGyYBOTGu
         g87X/bqNQ1vI6FjwwYNxGd7/oR9grNZ6G9Lb27GxLBY2elzYlQ+MVs7kHQmMiYxSS1Qm
         j8EhOkTBHVLz1saC7J3fRVEUQYfDWwA8qHlYRJHX7z3XHL9C8GIDAIpJtUkc+RsI4KeE
         DIqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798755649; x=1799360449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=BxOMqfQPoh6dhAwlwLP9/HHnJB6B1F18GAXe4n0nCew=;
        b=k8qb6Uwc6f2R5wqpYfI41RopAUwWbGrT/JXDxWr5cwPSHQds+CoYWR0Zh1Xk9PEuLS
         eHss1A6wKTiVDbkdllBC1QzxtZEefwNrT9hPQk6rn5W+FQcxNqKJXMoDZGH3KHkj0XNW
         d0qNzXDG6raLCn1ivq+z8Akp+qsZKMsVfC0eD6XCan4dygLmSd1OLk3r08KnanE0tWXj
         1RpeH1fnjWHa5TnForLFFTxPsCAA8Q4fyjBzE8JN2vLxva2mx+YX+zU/2MgXEZmZSQIw
         A8AlTlFSJIb3YZtxw7sGFlmIDP6yYwfApBd5P1qYTrTICm6LrlGrV+2x5JZpemK5uHZR
         weqg==
X-Forwarded-Encrypted: i=1; AL+hErHboGhwxv3o9u8xN++UzaARico6gzxps9bUThaT9PbywYvAi6s+f2/pmmXy7ypSwtNSaEy7nhWz@vger.kernel.org
X-Gm-Message-State: AB4q+uHqTROl0eex4gG2i3nPjnA0tvKEDc/hv+VUQ9zqgxP9oJALw4VI
	xn3A40bHnMlZ7frSBhJiIJj3tuXTYZ4AiXgUjVZ7wyZlq5gny3qIRVFb
X-Gm-Gg: AZFdTZcyK0n9eiG96Nvmc1yF6m5g86lxpeKiXJlo6QvY6r621qIh6lkl1bRR2559r1w
	8IHF62FTCg3NsJWY72gLQdw8VlQ/5h/JV4T8xKll6au94/fo0WjQn7E7R2mJ+ZMJjEate8scs9B
	7S5yyIswzJd1vVyyhXZ1153RpomReKFEo7phv5oKSvCPhWe5FF+CcN3OdS7vUuEuT2nSXtPE4Ro
	fAZLmWsz2tdvZPaS7O1MyKJG6RECofaKNeovglBcldR/botQqx1a1W/GoUqeBBwd/QmXMd8HdmK
	uKauueWfZSVb0c3RrPA921mp9a16s+O6+QRUQsCmD7Rn5R/pGgOEUXCUnvtKfsMoQOoY1vJsOvD
	EzD1NQrCn/a+NsoPo5ld7ruyQ9yqC8cU6Ajymsyo7O3LFO6uhzsOlgSo/t0kE42TvanGGDSavmc
	6CPWAhIlrhzZ7SCywzzLyw3VS9vospE3NoxQ3sn4nTsbcr6ZdKh60aLZy0I5FGlmmo6QQBvpUfK
	2/6FfqAC5H1cuDG8yejY2+K7rlBUmqpvWkBOBIBSCMOD6yd6geEihUFmgC3RXiQ66GTM5V1KoBO
	fRYnXJEX/FaQjLXj5WOczH1DUSwOWnMBf9HEvtMhvNu0IpwOPCfnIbFc7Oc0KKCWRu1h6gTOc48
	3YN85oMfxo554QuVMsQ==
X-Received: by 2002:a05:6820:61d:b0:726:f21d:d2fd with SMTP id 006d021491bc7-73ac49a2620mr23786890eaf.19.1798755648935;
        Thu, 31 Dec 2026 14:20:48 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm37097685a34.17.2026.12.31.14.20.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 14:20:48 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: "Serge E . Hallyn" <serge@hallyn.com>
Cc: Paul Moore <paul@paul-moore.com>,
	Stephen Smalley <stephen.smalley.work@gmail.com>,
	John Johansen <john.johansen@canonical.com>,
	Georgia Garcia <georgia.garcia@canonical.com>,
	=?UTF-8?q?Ondrej=20Mosn=C3=A1=C4=8Dek?= <omosnacek@gmail.com>,
	=?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>,
	Christian Brauner <brauner@kernel.org>,
	Bradley Morgan <bradley.morgan@linux.dev>,
	"Dr . David Alan Gilbert" <linux@treblig.org>,
	Adam Williamson <adamwill@fedoraproject.org>,
	selinux@vger.kernel.org,
	apparmor@lists.ubuntu.com,
	linux-security-module@vger.kernel.org,
	regressions@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH 1/2] selinux: don't check setfcap when creating a user namespace
Date: Thu, 31 Dec 2026 16:20:45 -0600
Message-ID: <20261231222045.157917-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <azbI4ydIgHV3WwhX@hallyn.com>
References: <azbI4ydIgHV3WwhX@hallyn.com>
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

On Thu, Dec 31, 2026 at 03:28:03PM -0600, Serge E. Hallyn wrote:
> I'm curious, what is the goal of this mapping?  Is there a reason why it
> can't use a different uid than 0 for the nested mapping out uid?

It's only there to mount devpts, which needed uid 0 mapped before v4.9.
bwrap --dev still works here without it, so no new API is needed. That uid 0
is just the user's own uid on the host, not host root.

Existing bwrap versions still do this, so the revert is needed either way.

Thanks,
Danish
