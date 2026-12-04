Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796422936;
	b=djubckcRavC05C20OSHQJyPzrfeBDXBDnOrO1lkTJugYMM3GQ6t9UeIM6638MfD1nd/V
	 iwHKcoAEHjykErblvrWa97d7b2Wimwnn7PXPCnjf3USiy6zaqHGX6mm5j3ZeLdTOVhgJZ
	 QJZg9vW6jOCdq9HGu4dEBr+k9IVNHtHrdQKydnuR9L8B8Lfe25voEbQkgrJ2eDfB5s45e
	 BmOYYacqbf/KOXSoFPykK5ovolThTB1BMES8CavYFgzRAEOFcNpJyMn6RNu16C6SqCu9j
	 C6aFPX8fEzN/epOYWVA7O0B7CurdfrPIvXlBA3udSpf0igSRBgrmXmlz57ukR2jc2Hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796422936;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Scanned-By;
	bh=+TTWN11oyDIura9o6apUSSXLmCcUL+LMdUA/ygCTPHc=;
	b=nEbNy9iiAmH0iVN9iRn5Kq/6wEiH5epXRXU8lPjNZ1Nr9Q4cxe7DY3nwg0gbZdEiqLhl
	 EeW+YvZVl/nyX/DF3SlJW76k+B6qFGPFiL69txlXSoHzIdFXjskEXP9rZJ+/qxt0CVHcd
	 bNDNlev4y2fpGvzX/DVytQA4sjs9c0LQoHM+9FPjsl32SnCFt86bH2UPPVqrUr3Udv6K1
	 Ul38YLDTWaqRdSHSTweYzftvf2dWaqTSwy+1nenvWd8vOqvy1mfsLdvTf/d9LJVbg821n
	 XdSGyTB8IRH+MgLjYnc1TtffTWJocvZPdyeL7hw/gyWN50LlyfwthvjPnNhYZv9rtog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jMdAGymg;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28162606A322
	for <selinux@vger.kernel.org>; Fri,  4 Dec 2026 22:22:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28162606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=jMdAGymg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796422936;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+TTWN11oyDIura9o6apUSSXLmCcUL+LMdUA/ygCTPHc=;
	b=jMdAGymgZxM/hlbJN4H5xgutNY/cFIh7Kvb7eEVKpMt+njteFVAqSc2dQj3WW+vXzA8IyJ
	Rtog+3bjXA+qEefPyL53t3WR4IPyLy8F3jjBt8nb6+bM9ms/JwWVoYBEf8aQazjMZD8syk
	/gZyxNxJt970Askvy3oklakbO7jpzkE=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-313-sVazAEw7O927nmf8GEIq8g-1; Fri,
 4 Dec 2026 22:22:10 +0000
X-MC-Unique: sVazAEw7O927nmf8GEIq8g-1
X-Mimecast-MFC-AGG-ID: sVazAEw7O927nmf8GEIq8g_1796422930
Received: from mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 03DC318A9C7C;
	Fri,  4 Dec 2026 22:22:10 +0000 (UTC)
Received: from vmojzis-thinkpadt14gen4.tpbc.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0E12D1955E91;
	Fri,  4 Dec 2026 22:22:08 +0000 (UTC)
From: Vit Mojzis <vmojzis@redhat.com>
To: selinux@vger.kernel.org
Cc: stephen.smalley.work@gmail.com
Subject: Re: [PATCH 1/2] libsepol: use primary type value for aliases in is_id_enabled()
Date: Fri,  4 Dec 2026 22:56:41 +0100
Message-ID: <20261204222139.1488541-1-vmojzis@redhat.com>
In-Reply-To: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
References: <CAEjxPJ7zg-CAV1Q8SDc28jqfD1EwbF7qH97BY1MH8AycL-m-KA@mail.gmail.com>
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
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.12

Thank you for the guidance! Your suggested fix also resolved the issue
you described in the addendum, but only when served as monolithic policy
directly to checkpolicy. When I tried to modify it to match the
other tests I had in place (split it into a base policy and a separate
module that are linked via semodule_link/semodule_expand), the resulting
policy contained the write rule again.

I have to admit that I'm out of my depth here. The third patch that
appears to fix the linker issue is pure AI creation, so feel free to
disregard it or fix to your liking.

Vit

