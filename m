Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796232650;
	b=rqVpiDS0nsPqMeR4qb8QK+ey1xSOimrEol7/Szr2kMAjmyGSK5OQ4Woo1enm9CNloUHe
	 ohbQuPbLscG5xmio6iGAWpXFPQjtt3LeoBqS9eoPH/RYByYkAvllaMzti/t6a/DAdVNcv
	 BJEhwUlKdVm12lASw+68d/YOclEF++Pg2l7jMGjoh6l1Uen1PX4cIiylGhSgi1dIDtEcD
	 sm3LO3S2xk1e0bWGL2zqmMjOiP1oDSx/aIoJy8xaeuFa3M3QqHLkBd2iW+/xMg7sh6dtm
	 pDR8d9vJ/O/jwiBlHK1XZKUOc5Po/8WES7HnleCeMz13eLU+5VWFTx7iztiP+V9RxoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796232650;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 X-Scanned-By;
	bh=tpbCX9yM+h5ekQ235v11CxPFCqQXExLagQZQMOyl444=;
	b=KNsvwSfwF/kqjo8w6Z6N7wSXbwmvWb5RNSiebpRydmFdo5TFsLNReFNNy1BlQQl6YdrW
	 la53vDhdkdFf217NalPFswCW0VHIIpZ0hxOwA/8inVqfetvKQbPW584kojSzMh560lFLM
	 woJL50OGcg8nvJRtGt5drND1GqvlIzf84GlQgUe1xHUpHVf+zhO60pJfD4hHRuR9GyGuJ
	 7Z5OI4CRthqnYazFPvuTWUN8li+erfs9B/KqNc0p0S7qBiC1XEKbPAg8Vzo1nuM2DbtaL
	 Sm+Nj1Dq+GOxCbsbmFSoaH0HJoZRLVvn66YABBOlvlJxI7veq4ITKlytQVDT1K9eVZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hpB9yzdP;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CC24606A31A
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 17:30:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CC24606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hpB9yzdP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796232648;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=tpbCX9yM+h5ekQ235v11CxPFCqQXExLagQZQMOyl444=;
	b=hpB9yzdPAmc+gEl3FlIQhFhb9AYJZ2IfymVbxu5cj+WKRtUCjxscmv7r4wzNHSZCnTKRD9
	2KtBkDkOEBzko+oh86VShg7y/vhDDjpYtJoMoaYEy4fFIG2zCnRY8MDFvj0ZVOKMRJWik7
	857XQ8cP53b5IGFY8lROuoaE0qswIyg=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-350-KFstp8u8Npu3zkGA2RGXbA-1; Wed,
 2 Dec 2026 17:30:41 +0000
X-MC-Unique: KFstp8u8Npu3zkGA2RGXbA-1
X-Mimecast-MFC-AGG-ID: KFstp8u8Npu3zkGA2RGXbA_1796232640
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id C50021865541;
	Wed,  2 Dec 2026 17:30:39 +0000 (UTC)
Received: from plautrba-thinkpadp16vgen1.rmtcz.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 671B0300039A;
	Wed,  2 Dec 2026 17:30:37 +0000 (UTC)
From: Petr Lautrbach <plautrba@redhat.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, selinux@vger.kernel.org
Cc: omosnacek@gmail.com, jason@perfinion.com, jwcart2@gmail.com,
 cahu@suse.de, jsegitz@suse.de, tweek@google.com, Stephen Smalley
 <stephen.smalley.work@gmail.com>
Subject: Re: [PATCH] sandbox: fix flake8 warnings
In-Reply-To: <20261202154114.2237-1-stephen.smalley.work@gmail.com>
References: <20261202154114.2237-1-stephen.smalley.work@gmail.com>
Date: Wed, 02 Dec 2026 18:30:35 +0100
Message-ID: <pjd8q27oais.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4

Stephen Smalley <stephen.smalley.work@gmail.com> writes:

> No need for trailing semicolons in Python; it's the C programmer in
> me.
>
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

Merged.

> ---
>  sandbox/sandbox | 6 +++---
>  1 file changed, 3 insertions(+), 3 deletions(-)
>
> diff --git a/sandbox/sandbox b/sandbox/sandbox
> index 94fa91fa..680c3dc8 100644
> --- a/sandbox/sandbox
> +++ b/sandbox/sandbox
> @@ -632,11 +632,11 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
>                  except FileNotFoundError as e:
>                      # the program removed its copy: nothing to save
>                      sys.stderr.write(_("Could not save changes to '%s': %s\n") % (i, e))
> -                    continue;
> +                    continue
>                  except OSError as e:
>                      sys.stderr.write(_("Could not save changes to '%s': %s; the edited copy is kept at '%s'\n") % (i, e, dest))
>                      save_failed = True
> -                    continue;
> +                    continue
>                  try:
>                      try:
>                          st = os.fstat(fd)
> @@ -646,7 +646,7 @@ sandbox [-h] [-l level ] [-[X|M] [-H homedir] [-T tempdir]] [-I includefile ] [-
>                          os.close(fd)
>                  except OSError as e:
>                      sys.stderr.write(_("Could not save changes to '%s': %s; the edited copy is kept at '%s'\n") % (i, e, dest))
> -                    save_failed = True;
> +                    save_failed = True
>  
>              if save_failed:
>                  # Keep the directories: they hold the only edited copy.
> -- 
> 2.56.1

