Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796225109;
	b=pCGWB2aZyU1t+bVFmZeZfzm3RYPjIb3O+X+HQmH8N4PSxAt32enrlWDt4200NYV3KqPz
	 dWSlafRARhsROdirfV83wEZ8NvOEFt/wdbBZAClEsZGV26u3LYuOIrp80WmtQ10Tc/HQr
	 s5EDG2X72vsFlZWjqlLMD05fKPPlTNRdj61drfBBK7pKpxsfG4x+IwZyc5a0VeWf6cSZv
	 Zaw7emOqkLc1QlaAWP4erOVkD0mz8Zrac5vxtJ/z/wAIyziOSGIDaVmIw9bd46VY6zHS6
	 gKNlCm2kpdwyiKtvym6NgFLNErhKeMzWH3JVsGGJhfkZyUX7kyl7DXGrzWut0N07Wlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796225109;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:
	 In-Reply-To:References:Date:Message-ID:MIME-Version:Content-Type:
	 X-Scanned-By;
	bh=vBM/6pkE1wY4K7BlsbOLwVas0TOZ9mHgHhsICKdJ7ng=;
	b=sqpipq84JqisEUbH0mswoucL0+sBpu/z3YKFWqtyWhOX+mAyhNrdTXEmTS3kpEkCEKlO
	 OZShxiofeGSShyh2zP0ch0UEP/yGhIGO48aL49dX7b8iu/jTe7REz8sW6BmZRsKVHezNU
	 gPXpJRDwkYXcUskm9185hadudQmWA7UOD3heUHgCLkmO4qgs+HjPWEyhsXLd4gLNHFhpz
	 CIIrnEhqSARQg773/MQYIMvXdWS2p6tYy2FSMFUwtpx8ZJ7QueFVyVb2YIjnikeJ6e7Lj
	 L+dewkKVKRE5+tVWD+AatMNJR9OPHolGn8KksQT6ZMAEy21guIyu5BmjLeyYKqFufkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ho78u2V3;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFD39606A322
	for <selinux@vger.kernel.org>; Wed,  2 Dec 2026 15:25:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFD39606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ho78u2V3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1796225107;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=vBM/6pkE1wY4K7BlsbOLwVas0TOZ9mHgHhsICKdJ7ng=;
	b=ho78u2V3jkPN2jIdvXOlqJsdzVt6H1finBvnR7bDWnR382lHrfIQbocxPBB8H+VWBnbCPF
	MTe5ggEYtY0W+SUrS4SszTzx2+3n1hNBJQrHMbacvCexiY67eG5rr0z14nz7i/t2luDHPr
	BZZvxpUq8CSRUuZe/F+K2ZPj1bQbig8=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-654-ycr-4OaBPGSiHNZB3bQvMA-1; Wed,
 2 Dec 2026 15:25:03 +0000
X-MC-Unique: ycr-4OaBPGSiHNZB3bQvMA-1
X-Mimecast-MFC-AGG-ID: ycr-4OaBPGSiHNZB3bQvMA_1796225101
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 88A74191AF14;
	Wed,  2 Dec 2026 15:25:01 +0000 (UTC)
Received: from plautrba-thinkpadp16vgen1.rmtcz.csb (headnet04.pony-001.prod.iad2.dc.redhat.com [10.2.32.116])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id D0B59180183C;
	Wed,  2 Dec 2026 15:24:58 +0000 (UTC)
From: Petr Lautrbach <plautrba@redhat.com>
To: Stephen Smalley <stephen.smalley.work@gmail.com>, selinux@vger.kernel.org
Cc: omosnacek@gmail.com, jason@perfinion.com, jwcart2@gmail.com,
 cahu@suse.de, jsegitz@suse.de, tweek@google.com, Stephen Smalley
 <stephen.smalley.work@gmail.com>
Subject: Re: [PATCH 19/19] python/semanage: keep import records in the
 selected policy store
In-Reply-To: <20261202132549.117317-19-stephen.smalley.work@gmail.com>
References: <20261202132549.117317-1-stephen.smalley.work@gmail.com>
 <20261202132549.117317-19-stephen.smalley.work@gmail.com>
Date: Wed, 02 Dec 2026 16:24:56 +0100
Message-ID: <pjdecbzogc7.fsf@plautrba-thinkpadp16vgen1.rmtcz.csb>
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
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Stephen Smalley <stephen.smalley.work@gmail.com> writes:

> Keep all import records in the policy store selected by the import
> command; do not allow specification of other stores within a single
> import.
>
> Reference: ANT-2026-B1FWTCW2
> Signed-off-by: Stephen Smalley <stephen.smalley.work@gmail.com>

This series has been merged.



> ---
>  python/semanage/semanage | 4 +++-
>  1 file changed, 3 insertions(+), 1 deletion(-)
>
> diff --git a/python/semanage/semanage b/python/semanage/semanage
> index 2188ec5a..4c1b65db 100644
> --- a/python/semanage/semanage
> +++ b/python/semanage/semanage
> @@ -206,7 +206,7 @@ def handleLogin(args):
>  
>  
>  def parser_add_store(parser, name):
> -    parser.add_argument('-S', '--store', default='', help=_("Select an alternate SELinux Policy Store to manage"))
> +    parser.add_argument('-S', '--store', default=argparse.SUPPRESS, help=_("Select an alternate SELinux Policy Store to manage"))
>  
>  
>  def parser_add_priority(parser, name):
> @@ -871,6 +871,8 @@ def importHelper(commands):
>          try:
>              commandParser = createCommandParser(importing=True)
>              args = commandParser.parse_args(mkargv(l))
> +            if hasattr(args, "store"):
> +                commandParser.error(_("Select the policy store on the import command, not in an import record"))
>              args.func(args)
>          except ValueError as e:
>              sys.stderr.write("%s: %s\n" % (e.__class__.__name__, str(e)))
> -- 
> 2.56.1

