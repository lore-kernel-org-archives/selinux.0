Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797955377;
	b=PaTwfQoj1XFLbPCVIGk0i87DQyaYM9DfZkoqiqRHHTeaA9Gs5XEKEJB1FJIcwmKZvVRC
	 lggPwngEekhzbb0VNhq5IiygTF8vOguoVuqS4BObKCFqLE/aDWC1YIRijQey3j/V1IH0n
	 wEIlH+aiqIjuwnTFd7mwGbHQIyV+UsqyI6WR/6BpZkjWm7oyaf918PZjSf0fZOa0o/Ryy
	 TASokErbHyYwU7KKuKq8njgmX/15uhsGhgNSfSYHp5V3Zn9s2LdVsPN0VFkE7XKGhMVlY
	 x3mitLaLIfQk1sAjltCRBmGhLRt10pwEsdFvrCMSZ3CD0RlcoH37KncYfvUhyYWvWjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797955377;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:X-Rspamd-Queue-Id:X-Rspamd-Action:
	 X-Spam-Flag:X-Rspamd-Server:X-Spamd-Result:X-Spam-Level:X-Spam-Score;
	bh=uJwZ4ta5Y5ieDxrem6Bv1bXz27c6G2Vi7Ci5YBuE19Q=;
	b=s6GQHz4rjiCzO/8xuaDHtmmUxWmJW4bqUN4bZZAfPxYer385aDGI9auRXtzuDK1N5m9L
	 XvN8oRWOd5ijQzHLDlnOIg0OHt2qPfBu1e7itSahnf9RJxKwRItE9fpGpftWwLoQQ9/gM
	 W7p0spdM9tjncF/XicdcjGlKodl/gZi4GYrmLRCXzZS8QV1w8flrEdn23q4JOQXWw5nYR
	 GVebl/NfcWgZW8kPvBHawZ9RazEJSpxl+xIZxJvCEABi688Wi9aGYa/lpuM8sOAyI+IVW
	 TUPNH674GysL55+08EMCL+bkmOAYHB1fFOcKxIo5RRjnIDZJ8yzEhIEt1jJctvfRDpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NoYt9BRn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=09w7bwfu;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qKLpr9LU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kBpECNmU;
	arc=none smtp.remote-ip=195.135.223.131
Received: from smtp-out2.suse.de (smtp-out2.suse.de [195.135.223.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBCB4606A31A
	for <selinux@vger.kernel.org>; Tue, 22 Dec 2026 16:02:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBCB4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=NoYt9BRn;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=09w7bwfu;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=qKLpr9LU;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=kBpECNmU
Received: from imap1.dmz-prg2.suse.org (imap1.dmz-prg2.suse.org [IPv6:2a07:de40:b281:104:10:150:64:97])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out2.suse.de (Postfix) with ESMTPS id 935181F395;
	Tue, 22 Dec 2026 16:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797955374; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uJwZ4ta5Y5ieDxrem6Bv1bXz27c6G2Vi7Ci5YBuE19Q=;
	b=NoYt9BRnj+VYMrFx/UXoctDOUL/bzf3qqG5YucB5Y/gnEkaMuo29PzKH/S6nTUWvdkI+Eu
	yX7xfjJ0nkL6cPqw1xXOP/vYp9DRRR8Jx9upzXsSYbSV6V8dauYIGaflAO9S/blkYuakkH
	w9SOLDdXQcW3suxHUxCmBPe4sgeNUl8=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797955374;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uJwZ4ta5Y5ieDxrem6Bv1bXz27c6G2Vi7Ci5YBuE19Q=;
	b=09w7bwful8eXM0oXrLbffUCtrzOUKpebpFkXjHPdirwHe9Z5/PwA16lx6DDGeIxSVwaVgN
	vKcRPwQqP48LpZBw==
Authentication-Results: smtp-out2.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=qKLpr9LU;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=kBpECNmU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1797955373; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uJwZ4ta5Y5ieDxrem6Bv1bXz27c6G2Vi7Ci5YBuE19Q=;
	b=qKLpr9LUPCh5GGwGSN/sVU17N8hVM8aKZmwTBgBIDpYS3nu1B/xxw1fWdBdWpsBYTu9lWL
	6D3IDEUb8h9OFpG+kdmOLAyCJgRxt6XL91NJ2caXJViwEutYDWLQgvfXUeDfDiNswDJj4K
	X+LvGRIag/M3Qp50ag/wLqrWTEvqMwo=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1797955373;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
	bh=uJwZ4ta5Y5ieDxrem6Bv1bXz27c6G2Vi7Ci5YBuE19Q=;
	b=kBpECNmUY4Rl0Jztyxb0J8zTdt1mJIpPS6cdOVzK/uGo2iBYPPpVo1vFjxgkbWH+obksUv
	8oTiu/zd/1Jp9SCQ==
Received: from imap1.dmz-prg2.suse.org (localhost [127.0.0.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by imap1.dmz-prg2.suse.org (Postfix) with ESMTPS id 650CC13637;
	Tue, 22 Dec 2026 16:02:53 +0000 (UTC)
Received: from dovecot-director2.suse.de ([2a07:de40:b281:106:10:150:64:167])
	by imap1.dmz-prg2.suse.org with ESMTPSA
	id uPy+Ei2fKms/RgAAD6G6ig
	(envelope-from <cahu@suse.de>); Tue, 22 Dec 2026 16:02:53 +0000
Message-ID: <dc4dd1e8-aa6d-4343-a862-e268040eef23@suse.de>
Date: Tue, 22 Dec 2026 17:02:51 +0100
X-Mailing-List: selinux@vger.kernel.org
List-Id: <selinux.vger.kernel.org>
List-Post: <mailto:selinux@vger.kernel.org>
List-Help: <mailto:selinux+help@vger.kernel.org>
List-Subscribe: <mailto:selinux+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:selinux+unsubscribe@vger.kernel.org>
List-Owner: <mailto:selinux+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] python/semanage: reject an equivalence with a '*' that is
 not a whole component (bsc#1297098)
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org, selinux@suse.de
References: <20261222131357.1749274-1-cahu@suse.de>
 <CAEjxPJ5T9QA836MR+rPUY2_rqd+oib-i2m5v+==rbGHNZix=xA@mail.gmail.com>
Content-Language: en-US
From: Cathy Hu <cahu@suse.de>
Autocrypt: addr=cahu@suse.de; keydata=
 xsFNBF90UHUBEADUtdHBsvZam/KLgeriGeft36rqthD8ijzTSoKxai7x1e7SzcYGtOQT9bun
 eVyWp9raec7awo3z8UUBXDuIAnTM0a+pzYheSeTtDovoHNbb3cIB/NcRnqUrlVLI/ZhdK3x8
 0EXWZ9Hc8fiD7EyreTtNVBzmN40rOkHdQ9Kc+xJphV8/rinelEAachvw6c3bPzLs88Pv/IJ+
 Fjx7on1dS0I6ADEp8G/l3fU8f4Hxy/kLfJ28N1wNb1aLvWG/uztNrO8ed3KVs/NhzmL9WpTO
 mEpnpUDr9SH7flYAvKBquwXG/KWLBCB6T9+3I0LehRC14Z96CWWtofhOB3t3hlOZmstwSyfd
 zeYAhOXwm/yULb/MqHlWxE55rU7eSRYPCvtYfqZ8NfvrdeDIcz1en5Q76aaZNsPv/IvoWWhx
 jkQeT7sTSBWtk171sHp2nKKuqb2aHidSE6xFPLj8ZkyyN6SL0HxjJy+nYLeFAFnVyti/mLfz
 UVa6NBmFoAHDzp5PxAN7Ey9lALIWvlDFLYzeIRXVKvloCv1P8NwBgmVP3uETgcYQM1RNrICe
 yO46gBs3HUnLDRt11f2c1GK+STpLQmQffVNv3qx3dBNUWluO3KEyBvvoBvqKjiRYQnbQL2Qm
 xLBAB7+NxN97acczrdpknOS9FbsBvORU7B+/+h2w7gNTn02v+QARAQABzQxjYWh1QHN1c2Uu
 ZGXCwZEEEwEIADsCGwMFCwkIBwIGFQoJCAsCBBYCAwECHgECF4AWIQRYc8/RjA6m1Jy79sQG
 KhAWFQWgigUCYxXl/AIZAQAKCRAGKhAWFQWgir3rD/0TwrxmIDneIz25Reigzj0DNwDycflF
 RdQlnQRia8S5+NrZmbO8PM6Twss0FYCZS7LPKjesxBgbFdVBdHqS8RkPglK1+f1itDVxBRKN
 8nJDklsP2X7m5NGNs7fVmhnEwrTa4DPjGQgyHj+yoRuS76VSIU1IcuizAhsAAgcPBEotwFEj
 vsh3jLgauLDGYfFGyUzl+wKI1MieeKZoVc+r6cb8GXxhy1dOGSRxCsBoSRx+6wSSbHnBS45t
 2XhybCEhbV6sH8QauUtDyKp6ZaDTV+A50v5HsMoOTgZjYfiCW3AgOuNhXiQNTLFTvE7Tk442
 QssvoM5LVUWdJZzSNMuD/UxQUk7S+/y6AKkpKHejpJiWsgp9jiH9Qc7kg3/HKgzhPrR/zbGc
 2C3lY9yyJqG+6bX7lcgVQrg9UcQ8kX1PaXPuroO9O6Dm3Li2Ej7VX13ciraQpX7aOdDx+qDW
 sTlw8t96H3JzHpcBFSyTEbkPcESVyR5mLs1GRGIVjkKrMpF6tStGVkhgC4MRUsZT0k0dpG1A
 HxPrLIVUxZZz9q6+8Ss0J5C7pM58lW0fcjtw1HVHTTqyj98WI7YDwGegMayx+jW4KlAcygPk
 ZUoagrlU4SrfEXjcy+8tbbBPGzBI8Un24sxk2xubpQ9LZARBy7rNAxADzihD/RS6h+4S4r9T
 1BzAzM7BTQRfdFB1ARAAtXRfAKngaOB5ZbVK/sIqCscQftG6PBaJOpBLXsNSDvj2zH03We7r
 yzHuH7hhbcDtz8VtIn/ybNnB7QIMyx5MUieOEqr3FI2o9mRrYD/2XkXBITPJyFuZfVa3Ebdo
 5Huv+NyXbzu+nsEkrNdSZKlTTVJY1vF3ukFAvEs/MvBtAlGhSJWtEmVLotqUAlN3KnSyrg/C
 M5PNqrD3ZKs1dDW0LH/AwkzLlGoMJ9fUyKLHojujm+rY8nFnBqZu6kHM36YKiy/d3lbc0SJn
 z7d2kbtbW3yP10lDzAoi+gTXqpjeLxGDcNLBt79BobJLfGJ6cng91zbOxXfFI9giUZHR80jB
 foA19D4f2LJVD7Ofm0/HPSws2j1Bhnhp4L6anGk6Q0Uj0G9owycvwdOUIfMmAxaQ3ELJTQFr
 l9WwYFzkdS6z9BOR42HIVmxkLd0kzAJzTH/S0Ms5uRtXgDk8Fc8sspGvuque5sFcGM9dfWU3
 VZNy0o0KpS/xy048ZEbY/30YiyGnBZNIps8s+YwxU7nlEnmBGWK+sLZvvSd/kbyVtWIEXUGF
 6tWbaIs9/j4yLJuAvnxadiPoqZ8MfdrsIaQPGOsRt3Z4igEzh9HyDGr9vPGRA3tZOY1C63jL
 mPk/aVFIaV9qCv0lXl4BcE7cYDRcAmZ+q7ns3eLnSG6egglhRlyzGtkAEQEAAcLBdgQYAQgA
 IBYhBFhzz9GMDqbUnLv2xAYqEBYVBaCKBQJfdFB1AhsMAAoJEAYqEBYVBaCK9ogQAKFLRK90
 o/PlhRlUxMZ3ImSX5Oi0no16C1SoROPBOTsrYPYImgdlMJFqDTWdsrFNIS86NBcRWitEEp9v
 vzOIJd3Hf0XKAZpAMufRpK/zdMgjEMT5rMU2mqoPGaDoJpPjr2ldlY+JivXo9dPl2k+HQ+N6
 7UEU7c8Be1E+hIBYotjKsAQXusC+HQp2vZwy2kl9TdSkE7joWO2y419UquSCwGwAgA46JCrf
 grLxgL5UeZ9tO7KxBUmBzPCLbEj4d9u/Y1+r24AEQ8niCm5HyYg5YdPFuLYxD215Eb8dRvJt
 GDL2JH9WZUE45RYgPnSoPVGEHL67iTl7ltQdHtg1ncxMcf+xebQPvtkbRuLVQPDrUxf8jfcr
 dG12bsUqN/Vw+moB4IrAys/lZzVgyhrulbyKOVC23pPL5BiFLUiYw2dzfWa98qhhCx/JRUrm
 /ZNwam+MORvIcR4eW7+9PBC6iPboumcP4Xtj3ENfOKDlTZQuya1FT6rm7hY//enYFVhjqtjd
 q0GH2SgHbzjG1HhMHIT/LqzHB0JxJtBYyFSnHSns8XEIyVZc3WCQYKNhyPkzX2tIBOwZjadg
 GVgkG+LQb2a3WUQmCM4mH+WGMxWrdbOJOywtlguCZxcipt7Gk48cCtgrnbs5Gy6DfbrdqekD
 iPe2E2Yib2ud+um1SRsY/41PP+0e
In-Reply-To: <CAEjxPJ5T9QA836MR+rPUY2_rqd+oib-i2m5v+==rbGHNZix=xA@mail.gmail.com>
Content-Type: multipart/signed; micalg=pgp-sha256;
 protocol="application/pgp-signature";
 boundary="------------TD50JJqvs0KW6ch1YtAHbKNM"
X-Rspamd-Queue-Id: 935181F395
X-Rspamd-Action: no action
X-Spam-Flag: NO
X-Rspamd-Server: rspamd1.dmz-prg2.suse.org
X-Spamd-Result: default: False [-13.15 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	SIGNED_PGP(-2.00)[];
	NEURAL_SPAM_LONG(1.35)[0.387];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	MIME_GOOD(-0.20)[multipart/signed,multipart/mixed,text/plain];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_BASE64_TEXT(0.10)[];
	MX_GOOD(-0.01)[];
	XM_UA_NO_VERSION(0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmail.com];
	TO_DN_SOME(0.00)[];
	MIME_TRACE(0.00)[0:+,1:+,2:+,3:~];
	FREEMAIL_ENVRCPT(0.00)[gmail.com];
	HAS_ATTACHMENT(0.00)[];
	SPAMHAUS_XBL(0.00)[2a07:de40:b281:104:10:150:64:97:from];
	RCVD_COUNT_TWO(0.00)[2];
	DNSWL_BLOCKED(0.00)[2a07:de40:b281:106:10:150:64:167:received,2a07:de40:b281:104:10:150:64:97:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	RCVD_TLS_ALL(0.00)[];
	MID_RHS_MATCH_FROM(0.00)[];
	RCVD_VIA_SMTP_AUTH(0.00)[];
	TAGGED_RCPT(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCPT_COUNT_THREE(0.00)[3];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:email,suse.de:dkim,anthropic.com:email,imap1.dmz-prg2.suse.org:helo,imap1.dmz-prg2.suse.org:rdns,suse.com:url]
X-Spam-Level: 
X-Spam-Score: -13.15

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------------TD50JJqvs0KW6ch1YtAHbKNM
Content-Type: multipart/mixed; boundary="------------w5FPVpa6AD0PpsI8iWCPZVD2";
 protected-headers="v1"; hp="clear"
Message-ID: <dc4dd1e8-aa6d-4343-a862-e268040eef23@suse.de>
Date: Tue, 22 Dec 2026 17:02:51 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] python/semanage: reject an equivalence with a '*' that is
 not a whole component (bsc#1297098)
To: Stephen Smalley <stephen.smalley.work@gmail.com>
Cc: selinux@vger.kernel.org, selinux@suse.de
References: <20261222131357.1749274-1-cahu@suse.de>
 <CAEjxPJ5T9QA836MR+rPUY2_rqd+oib-i2m5v+==rbGHNZix=xA@mail.gmail.com>
Content-Language: en-US
From: Cathy Hu <cahu@suse.de>
Autocrypt: addr=cahu@suse.de; keydata=
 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
 iPe2E2Yib2ud+um1SRsY/41PP+0e
In-Reply-To: <CAEjxPJ5T9QA836MR+rPUY2_rqd+oib-i2m5v+==rbGHNZix=xA@mail.gmail.com>

--------------w5FPVpa6AD0PpsI8iWCPZVD2
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: base64

T24gMTIvMjIvMjYgMzozNSBQTSwgU3RlcGhlbiBTbWFsbGV5IHdyb3RlOg0KPiBPbiBUdWUs
IERlYyAyMiwgMjAyNiBhdCA4OjE04oCvQU0gQ2F0aHkgSHUgPGNhaHVAc3VzZS5kZT4gd3Jv
dGU6DQo+Pg0KPj4gc2VtYW5hZ2UgZmNvbnRleHQgLWEgLWUgYWNjZXB0cyBhIHJlZ3VsYXIg
ZXhwcmVzc2lvbiBhcyB0aGUgc291cmNlLA0KPj4gZS5nLg0KPj4NCj4+ICAgICAgc2VtYW5h
Z2UgZmNvbnRleHQgLWEgLWUgL3Nydi94ICcvb3B0L3NlbGludXgoLy4qKT8nDQo+Pg0KPj4g
YW5kIHdyaXRlcyBpdCB0byBmaWxlX2NvbnRleHRzLnN1YnMuIFNpbmNlIGxpYnNlbGludXgg
YW5kIGxpYnNlbWFuYWdlDQo+PiBzdXBwb3J0ICcqJyBhcyBhIHdob2xlLWNvbXBvbmVudCB3
aWxkY2FyZCBpbiBzdWJzdGl0dXRpb24gc291cmNlcywgdGhleQ0KPj4gcmVqZWN0IHN1Y2gg
YW4gZW50cnkgYW5kIGZhaWwgdG8gbG9hZCB0aGUgZmlsZTogdGhlIGNvbW1pdCBmYWlscyBp
bg0KPj4gZ2VuaG9tZWRpcmNvbiwgYnV0IHRoZSBlbnRyeSBzdGF5cyBpbiBmaWxlX2NvbnRl
eHRzLnN1YnMsIGFuZCBmcm9tIHRoZW4NCj4+IG9uIHNlbGFiZWxfb3BlbigpIGZhaWxzIGZv
ciBldmVyeSBjYWxsZXIsIHNvIHJwbSBhYm9ydHMgZXZlcnkNCj4+IHRyYW5zYWN0aW9uIGFu
ZCByZXN0b3JlY29uIGFuZCBtYXRjaHBhdGhjb24gZmFpbCBhcyB3ZWxsLg0KPiANCj4gVGhh
bmtzLiBJIHJlcHJvZHVjZWQgdGhpcyB3aXRoIG1haW4gaW4gYSBwcml2YXRlIHJvb3QgKGEg
c21hbGwgcG9saWN5DQo+IGFuZCBzdG9yZSBpbiBhIHVzZXIgYW5kIG1vdW50IG5hbWVzcGFj
ZSk6IHRoZSBjb21tYW5kIGZhaWxzIGluDQo+IGdlbmhvbWVkaXJjb24gYW5kIGxlYXZlcyB0
aGUgZW50cnkgYmVoaW5kLCBhbmQgbWF0Y2hwYXRoY29uLA0KPiByZXN0b3JlY29uIGFuZCBz
ZWxhYmVsX2xvb2t1cCB0aGVuIGZhaWwgaW4gc2VsYWJlbF9vcGVuKCkuIFdpdGggdGhlDQo+
IHBhdGNoIHRoZSBjb21tYW5kIGlzIHJlZnVzZWQgYW5kIG5vdGhpbmcgaXMgd3JpdHRlbi4N
Cj4gDQo+IE9uZSBhZGRpdGlvbiBmb3IgdGhlIG1lc3NhZ2U6IHRoZSBjb21taXQgb25seSBm
YWlscyBpZiBnZW5ob21lZGlyY29uDQo+IHJ1bnMuIFdpdGggImRpc2FibGUtZ2VuaG9tZWRp
cmNvbiA9IHRydWUiIGluIHNlbWFuYWdlLmNvbmYgbm90aGluZyBpbg0KPiB0aGUgY29tbWl0
IHJlYWRzIHRoZSBmaWxlLCBzbyBzZW1hbmFnZSBleGl0cyB3aXRoIHN0YXR1cyAwIGFuZA0K
PiBzZWxhYmVsX29wZW4oKSBmYWlscyBhZnRlcndhcmRzIGFsbCB0aGUgc2FtZS4gVGhhdCBp
cyB0aGUgd29yc2UgY2FzZSwNCj4gYW5kIGl0IHNob3dzIHRoYXQgdGhlIGNoZWNrIGlzIG5l
ZWRlZCBpbiBzZW1hbmFnZSBpdHNlbGYuDQoNCmFkZGVkIHRvIHRoZSBjb21taXQgbWVzc2Fn
ZQ0KDQo+IA0KPj4gRXF1aXZhbGVuY2VzIHRha2UgcGF0aHMsIGFzIHNlbWFuYWdlLWZjb250
ZXh0KDgpIHNheXMuIFJlamVjdCBhICcqJw0KPj4gdGhhdCBpcyBub3QgYSB3aG9sZSBwYXRo
IGNvbXBvbmVudCwgdGhlIG9ubHkgZm9ybSBvZiB3aWxkY2FyZA0KPj4gbGlic2VsaW51eCBz
dXBwb3J0cywgYmVmb3JlIGFueXRoaW5nIGlzIHdyaXR0ZW4uDQo+IA0KPiBUaGlzIHN0b3Bz
IG5ldyBlbnRyaWVzLiBBbiBlbnRyeSB0aGF0IGlzIGFscmVhZHkgaW4gZmlsZV9jb250ZXh0
cy5zdWJzDQo+IGlzIG5vdCBjb3ZlcmVkOiBzZW1hbmFnZSBoYXMgYWx3YXlzIGFjY2VwdGVk
IHRoZXNlLCBhbmQgYmVmb3JlDQo+IDMzNDBkYTIxYTc4OSBsaWJzZWxpbnV4IGxvYWRlZCBz
dWNoIGEgbGluZSBhbmQgY29tcGFyZWQgaXQgYXMgYQ0KPiBsaXRlcmFsIHByZWZpeCwgc28g
aXQgbmV2ZXIgbWF0Y2hlZCBhbnl0aGluZyBhbmQgbm9ib2R5IG5vdGljZWQuIEkNCj4gY2hl
Y2tlZCB3aXRoIGxpYnNlbGludXggYnVpbHQgZnJvbSB0aGUgY29tbWl0IGJlZm9yZSB0aGF0
IG9uZTogdGhlDQo+IGZpbGUgYWJvdmUgbG9hZHMsIGFuZCAvb3B0L3NlbGludXgvYSBpcyBs
b29rZWQgdXAgd2l0aG91dCBhDQo+IHN1YnN0aXR1dGlvbi4gU28gYSBzeXN0ZW0gdGhhdCBn
b3Qgc3VjaCBhbiBlbnRyeSBhdCBhbnkgdGltZSBpbiB0aGUNCj4gcGFzdCBsb3NlcyBmaWxl
IGxhYmVsaW5nIHdoZW4gaXQgaXMgdXBkYXRlZCB0byAzLjEyLCB3aXRob3V0IGFueWJvZHkN
Cj4gcnVubmluZyBzZW1hbmFnZS4NCj4gDQo+IERvIHlvdSBrbm93IHdoZXRoZXIgdGhlIGVu
dHJ5IGluIHRoZSBidWcgcmVwb3J0IHdhcyBhZGRlZCBiZWZvcmUgb3INCj4gYWZ0ZXIgdGhl
IHVwZGF0ZT8gT24gYW4gYWZmZWN0ZWQgc3lzdGVtDQo+IA0KPiAgICAgIHNlbWFuYWdlIGZj
b250ZXh0IC1kICcvb3B0L3NlbGludXgoLy4qKT8nDQo+IA0KPiByZW1vdmVzIHRoZSBlbnRy
eSBhbmQgdGhpbmdzIHdvcmsgYWdhaW4sIHdpdGggYW5kIHdpdGhvdXQgdGhpcyBwYXRjaA0K
PiAoaXQgcmV3cml0ZXMgdGhlIGZpbGUgYmVmb3JlIGxpYnNlbWFuYWdlIHJlYWRzIGl0KS4N
Cg0KSSBhc3N1bWUgdGhlIGVudHJ5IHdhcyBhZGRlZCBiZWZvcmUgdGhlIHVwZGF0ZSwgYnV0
IEkgZG9uJ3QgcmVhbGx5IGtub3cgYXRtLg0KDQpTdGlsbCB3YWl0aW5nIGZvciB0aGUgcmVw
b3J0ZXIgdG8gcmVwbHkgdG8gd2hlcmUgdGhpcyBjb21lcyBmcm9tIHNpbmNlIHdlDQpkaWQg
bm90IGFkZCBpdCBpbiB0aGUgbWFpbiBwb2xpY3kgYW5kIEkgZGlkIG5vdCBmaW5kIGFub3Ro
ZXIgcGFja2FnZSBhZGRpbmcgaXQuDQoNCkkgd2FzIHRoaW5raW5nIHRvIGFkZCBhIHNraXAs
IGxvZyBhbmQgY29udGludWUgaW5zdGVhZCBvZiBmYWlsaW5nLA0KYnV0IHdhcyBub3Qgc3Vy
ZSBpZiB0aGF0IGlzIHJlYWxseSBuZWNlc3NhcnkgYXMgd2Ugb25seSBoYXZlIG9uZSBidWcg
bGlrZSB0aGlzIGF0bS4NCg0KPiANCj4+DQo+PiBTZWUgYnVncmVwb3J0OiBodHRwczovL2J1
Z3ppbGxhLnN1c2UuY29tL3Nob3dfYnVnLmNnaT9pZD0xMjk3MDk4DQo+Pg0KPj4gRml4ZXM6
IDMzNDBkYTIgKCJsaWJzZWxpbnV4OiBhbGxvdyBhICcqJyB3aWxkY2FyZCBpbiBmaWxlX2Nv
bnRleHRzLnN1YnNfZGlzdC8uc3VicyIpDQo+IA0KPiBQbGVhc2UgZ2l2ZSAxMiBkaWdpdHMg
aGVyZTogMzM0MGRhMjFhNzg5Lg0KPiANCj4+IENvLWF1dGhvcmVkLWJ5OiBDbGF1ZGUgT3B1
cyA1LjUgPG5vcmVwbHlAYW50aHJvcGljLmNvbT4NCj4+IFNpZ25lZC1vZmYtYnk6IENhdGh5
IEh1IDxjYWh1QHN1c2UuZGU+DQo+PiAtLS0NCj4+ICAgcHl0aG9uL3NlbWFuYWdlL3Nlb2Jq
ZWN0LnB5IHwgNSArKysrKw0KPj4gICAxIGZpbGUgY2hhbmdlZCwgNSBpbnNlcnRpb25zKCsp
DQo+Pg0KPj4gZGlmZiAtLWdpdCBhL3B5dGhvbi9zZW1hbmFnZS9zZW9iamVjdC5weSBiL3B5
dGhvbi9zZW1hbmFnZS9zZW9iamVjdC5weQ0KPj4gaW5kZXggZTU2YWMzOTAuLmUwMjQwZDIz
IDEwMDY0NA0KPj4gLS0tIGEvcHl0aG9uL3NlbWFuYWdlL3Nlb2JqZWN0LnB5DQo+PiArKysg
Yi9weXRob24vc2VtYW5hZ2Uvc2VvYmplY3QucHkNCj4+IEBAIC0yMzg1LDYgKzIzODUsMTEg
QEAgY2xhc3MgZmNvbnRleHRSZWNvcmRzKHNlbWFuYWdlUmVjb3Jkcyk6DQo+PiAgICAgICAg
ICAgaWYgc3Vic3RpdHV0ZSAhPSAiLyIgYW5kIHN1YnN0aXR1dGVbLTFdID09ICIvIjoNCj4+
ICAgICAgICAgICAgICAgcmFpc2UgVmFsdWVFcnJvcihfKCJTdWJzdGl0dXRlICVzIGlzIG5v
dCB2YWxpZC4gU3Vic3RpdHV0ZSBpcyBub3QgYWxsb3dlZCB0byBlbmQgd2l0aCAnLyciKSAl
IHN1YnN0aXR1dGUpDQo+Pg0KPj4gKyAgICAgICAgIyBsaWJzZWxpbnV4IG9ubHkgc3VwcG9y
dHMgJyonIGFzIGEgd2hvbGUgcGF0aCBjb21wb25lbnQgYW5kDQo+PiArICAgICAgICAjIHJl
amVjdHMgZmlsZV9jb250ZXh0cy5zdWJzIG90aGVyd2lzZSwgZS5nLiBmb3IgYSByZWd1bGFy
IGV4cHJlc3Npb24NCj4+ICsgICAgICAgIGlmIGFueSgiKiIgaW4gYyBhbmQgYyAhPSAiKiIg
Zm9yIGMgaW4gdGFyZ2V0LnNwbGl0KCIvIikpOg0KPj4gKyAgICAgICAgICAgIHJhaXNlIFZh
bHVlRXJyb3IoXygiVGFyZ2V0ICVzIGlzIG5vdCB2YWxpZC4gJyonIG11c3QgYmUgYSB3aG9s
ZSBwYXRoIGNvbXBvbmVudCwgcmVndWxhciBleHByZXNzaW9ucyBhcmUgbm90IHN1cHBvcnRl
ZCIpICUgdGFyZ2V0KQ0KPj4gKw0KPiANCj4gVGhlIGNvbmRpdGlvbiBpcyB0aGUgc2FtZSBh
cyB0aGUgb25lIGluIGxpYnNlbGludXguIEkgcmFuIGJvdGggb24NCj4gZXZlcnkgc291cmNl
IG9mIHVwIHRvIGVpZ2h0IGNoYXJhY3RlcnMgb3V0IG9mICcvJywgJyonIGFuZCAnYScgKDk4
NDANCj4gc3RyaW5ncyk6IHRoZXkgYWdyZWUgb24gYWxsIG9mIHRoZW0uIEEgc291cmNlIGxp
a2UgJy9vcHQvZXh0LyonIGlzDQo+IHN0aWxsIGFjY2VwdGVkLCBhbmQgbG9va3VwcyBiZWxv
dyAvb3B0L2V4dC9OQU1FIGFyZSB0aGVuIHN1YnN0aXR1dGVkDQo+IGFzIHNlbGFiZWxfZmls
ZSg1KSBkZXNjcmliZXMuDQo+IA0KPiBDb21pbmcgYmVmb3JlIHRoZSAiYWxyZWFkeSBleGlz
dHMsIG1vZGlmeWluZyBpbnN0ZWFkIiBicmFuY2gsIHRoZQ0KPiBjaGVjayBhbHNvIHJlZnVz
ZXMgLWEgZm9yIGEgYmFkIGVudHJ5IHRoYXQgaXMgYWxyZWFkeSBpbiB0aGUgZmlsZSwNCj4g
d2hpY2ggaXMgcmlnaHQuIG1vZGlmeV9lcXVhbCgpIG5lZWRzIG5vIGNoZWNrIG9mIGl0cyBv
d24sIHNpbmNlIGl0DQo+IG9ubHkgdGFrZXMgc291cmNlcyB0aGF0IGFyZSBpbiB0aGUgZmls
ZSBhbHJlYWR5LCBhbmQgc2VtYW5hZ2UgaW1wb3J0DQo+IGdvZXMgdGhyb3VnaCBhZGRfZXF1
YWwoKS4NCj4gDQo+IEEgcmVndWxhciBleHByZXNzaW9uIHdpdGhvdXQgYSAnKicsIGUuZy4g
Jy9vcHQvc2VsKC8uKyk/JywgaXMgc3RpbGwNCj4gYWNjZXB0ZWQgYW5kIHdyaXR0ZW4uIEl0
IGxvYWRzIGFuZCBuZXZlciBtYXRjaGVzLCBhcyBiZWZvcmUsIGFuZCBlYWNoDQo+IG9mIHRo
b3NlIGNoYXJhY3RlcnMgY2FuIGJlIHBhcnQgb2YgYSByZWFsIHBhdGhuYW1lLCBzbyBJIHdv
dWxkIGxlYXZlDQo+IHRoYXQgYXMgaXQgaXMuDQo+IA0KPiBXaXRoIHRoZSBGaXhlcyBsaW5l
IGNoYW5nZWQ6DQo+IFJldmlld2VkLWJ5OiBTdGVwaGVuIFNtYWxsZXkgPHN0ZXBoZW4uc21h
bGxleS53b3JrQGdtYWlsLmNvbT4NCg0KdGhhbmtzLCBzZW50IHYyDQo=

--------------w5FPVpa6AD0PpsI8iWCPZVD2--

--------------TD50JJqvs0KW6ch1YtAHbKNM
Content-Type: application/pgp-signature; name="OpenPGP_signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="OpenPGP_signature.asc"

-----BEGIN PGP SIGNATURE-----

iQJPBAEBCAA5FiEEWHPP0YwOptScu/bEBioQFhUFoIoFAmsqnysbFIAAAAAABAAO
bWFudTIsMi41KzEuMTIsMiwyAAoJEAYqEBYVBaCKhU8P/RgW56m9FiD7wi/LbPfL
J4j2ZB5/gTQXbLZssrMcTU/8eTd9fkvaI4YNIuQQfcT9n0U0/YnPPF7oPFVkE5GI
CD8Qk8YromlvmUYYNKoKQV43z2HgjhYKUmTqp6skIWARGyN9M3FWKTPKPl49SdCV
umih9qBRPGIr4l3gmNBL+1Zc1Y/EitKzs5V96AL7ayMKUZ3IpB6+Bgnk2SkCBxoB
gj3AJa4u9AQvhENCzI0MAvLjhcJyd3LQRO6C10UJrO42gQSTNw/vp3eAT9hlCt7r
oH4WKYZkPdu/8CUuhSAUjk2YohpBoYLaWgPwGe1i2NnrELsdwj+boXMZxA1OfYtk
GinQ2R+cKszSYD9oZ5EOaN2Tng8H6uDRGPjE+i+cXYuPliznNWXUpkp+Juy9pg+f
TL81lZEvHyTbXutxVMC+FyT1cvUEPDfvgGzKFbLZKjPZxHhM0pc9FK43jK6gjKhy
0OAoNpxIkcHsCodLSv+zMp7STsmJfLRiV4uF9dmTo5zgHwDn+Yk64kSDFSUS07gU
pwxRXMYHb26PaXqDWnpJGKim6R8jI/FC3vNFVD4GHA45s0w4oMd73d+P2R9/0K5U
ZDnxhbp27Q68JumZhIArsgwSMjDfi1epRgTYlaCEC34urQMMekNC+YvEeJMP62fM
zTyb66kPWiHkloQK3JNrGRdx
=13UW
-----END PGP SIGNATURE-----

--------------TD50JJqvs0KW6ch1YtAHbKNM--
