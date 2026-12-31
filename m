Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DF7A606A31F
	for <u-boot@archiver.kernel.org>; Thu, 31 Dec 2026 15:22:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=khXrajJs;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=YSgHKDXw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 754A480BA9;
	Thu, 31 Dec 2026 15:22:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id bq-IPrpJAF6t; Thu, 31 Dec 2026 15:22:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 8FEDB80BA4
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798730547;
	b=sK7hby/QLqa1iiaNz43Oz1J562214vNj2ItR2HQYy7ZpzKIVsIMCaBgrkQJwWjWl2oSD
	 33j42UgtVLGmkIH2+OfkB3T+l+oV3Y5Um/3RPXnQpntpIBVdXfTIbqIfV+KeQku4QSk4Y
	 anxd7Vu+jeVoAuf3vS4EFtu7bUkxMyHeMEwcrWj+jApCNnAhAo+atlZMPZeQJoUuk4+Ox
	 Q5QOZDRFpjuQ1/hCSzr1+Q2ccUtaEDR8E9byoaaP7ub7SSEtv4J9YXlItTggPmxOcAuKX
	 +KQBOf5dWItR6nDQTpbvR1BRmaYjE70mblmmF0EwOpUFBfN7ZYyqih8Lyy6jrbFYScQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798730547;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=ljb3mlpRQfDaQ/6vpUDgPnYy8n8Z6GkE7Je3mo5PdTM=;
	b=VQpDN6RkmjuV2iKX8CADo/H5o78O06nZfoungHOCXB45CV52I8MeqlcATOcBNyWGTZBt
	 W5l8l5osYg6opYNVSAzWnsrZE6bRbVl+uq3gVUdUoirQCDTxhrM1s37awCVrULBEn7YzR
	 UPjBtOU9pHp/ZasYmSHm+hcWOKZ4GiTimyouCnLSkdYSusNlXbI18F+kh2IvrlRiYLvWe
	 wX8TLtCfS3BjpeLbMgvlPUIuWyPCzWR51gRCo7IuzLh3jmPG/6W20k0//GzCJqgHMOP8u
	 fEhouAsp8v607pnaqmFO6dmUUax0ao0R42+r47GfWXgTFYXQDxVvBbrosfgQxd3tJog==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798730547;
	bh=ljb3mlpRQfDaQ/6vpUDgPnYy8n8Z6GkE7Je3mo5PdTM=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=khXrajJstWAmMxwVN1tMTF8ll6hkulSt1o92q9zLX5ZV6iQuyIsp6iWvb8BPQsXBm
	 aFG0usMH8OvqclLav7aDHDZ9uTbfDW+4v8dTOe1tZxMxMt0Ek6wbVVlDp/A6VPt2R0
	 WpsGn46hp2KEDecIzvWldaCigeuF9hrQ0bNbqHK14TJxwjyw6e0HbzeFsDZI34DmbT
	 tHQO0lCNLT7nGGtJB2ki4ff3IjyN5ILQMf+z7ehd7PUo36IgTz7aPnjoMLbo1Xzlc9
	 4XuIFp6Pj8+B6i7rgqrsXaUSo7rJe3jo68LPEfHOUFc49ROfQ/YeUIDYX+cFJ/2Iqh
	 2U88hxcd9w5rw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8FEDB80BA4;
	Thu, 31 Dec 2026 15:22:27 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 401953C4
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 262B1405D0
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id r7rtUCg2uFhC for <u-boot@lists.u-boot-project.org>;
 Thu, 31 Dec 2026 15:22:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 344B7405B8
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=YSgHKDXw
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com
 [IPv6:2001:4860:4864:20::30])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 344B7405B8
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 15:22:24 +0000 (UTC)
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-48e9476e26aso3011311fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 31 Dec 2026 07:22:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1798730543; x=1799335343;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=ljb3mlpRQfDaQ/6vpUDgPnYy8n8Z6GkE7Je3mo5PdTM=;
 b=YSgHKDXwvNX1/GZfs8qtFmxeZhAedeeBC7+8aq8sV2F8YWcFl5VP61NYznV/j2m+/i
 txZP0KobtTHGISo0Mm2HuHupTVtTwzy1NY4ElBjjLLalh1xqR8kS7bi02sl/AjbstPac
 Aji01Fui+WGi5RonM4GWTxP6cl1b7zZYY9+R4=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798730543; x=1799335343;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=ljb3mlpRQfDaQ/6vpUDgPnYy8n8Z6GkE7Je3mo5PdTM=;
 b=J784+nPH5UlbwOZLD2+q57EzM0JBmILzV2ALfLd34tNwamtF78vveV/0+uGR03cP57
 JlPxmd4er3Fj3aaH2UyXqez6DssrzrfMdYgHzJYEU671unD2BKHBfCaGJpr9fLtxIPe8
 G8+/9W1isPNg5BSgdOwZqWBjpnOqGtvgJ2hstJkiNzii5abxwFth312b+sKAVOEWr6P6
 eUvCZN2wGuG8IRdjkc+OujJyorC9Y1mr4Z4BkY0c40kDBzI/OEgCFOMtNkQJhg5eh/pL
 NXX2uFC8dgK4vwxT6qAcWAJegFxI+p8k2ojrGTIAeB/uBekqw28sB7rvPbpuMB2fOfq5
 N3DQ==
X-Gm-Message-State: AB4q+uG/LBMmRwr6rhCj8rs26/Dykn6mtpricUSRpoikKn1AjgkXNyKE
 /UFUnFgkEQx9d5lfia2MOUiGmI3PpabLGa4A/TUl6HFUAW0dPy+p0Fw6aYIbIUfjFEES76hVKSD
 w3Ohc759t5A==
X-Gm-Gg: AZFdTZcOy3DEgxktXjAkgk5VUmi20E6vqBR5HNDsRmMp/m4/9MOdW75JVYmsUdajjom
 UjhHlQ1dL3gUH6YLJpwzanm58/C9dgpUgD50hm3XQZNvDizhKfBpVCmxfBadrZk8E2hjJHvI5s0
 dkk+nYhIBw7cQYtFpHBFNNGzEJztTjDtmVhtXKJAfEvXfkIrT6QmAlRu+eXGcyu4fa6klMVy5/4
 WRg6oMMpwPMqpWYvN0Jk0soYDdnOcQeXAV1MJdNYKxrlC3oxYcuAxi9yqOISvIxtR2BSRrTHuDc
 AuDxcx5Lgt9JgfThL1bxMIpe27/7IxvDMcarJJuo6VROl/WZ2cR2ZYOtApAYi5rg5jYDM9VVRvY
 y+LbmzcNoAGvtg8Vu0kPvnEq6kJAEvjunnnNB62kfnrsKC4iSg5JXL60WeiqsVETzG89dmVQluG
 t5GwKYXRPDG3RYYuFefRysQxgMPblXh+wbu8wO9GVp7IVE+rBsgCQY7BZYEg1OElvOiFyOj26tC
 x+EDIRMvqIYwKXRIie35dm5CHBTNnrRIoL9r53HjGjL9+lEYrLomnyZcvfRdfuhzMRwYVKBgtpD
 KMi3e8LMVnk9l7l32h7d+UKLygkTTk9yPCFqhSQrIDwQC4gyFQomML+6anuf/ubPt2iNaKMarDO
 3wWCB1Hi0RP4cmNZaCeanRgyws4QXeAXW9TzFiYy6Zk7Oy8QxlNp3YZveWYLmWD1lWwyd0K1Tdz
 WnchunfnkdAeQf+iKm+ICF35EuLS5wwOrG/7NfbL1b88s6ELcttAsZ
X-Received: by 2002:a05:6808:538d:b0:580:3d1e:f6d1 with SMTP id
 5614622812f47-5899dccf405mr25172128b6e.31.1798730542835; 
 Thu, 31 Dec 2026 07:22:22 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585669ea5d0sm27579715b6e.11.2026.12.31.07.22.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 07:22:22 -0800 (PST)
Date: Thu, 31 Dec 2026 09:22:19 -0600
From: Tom Rini <trini@konsulko.com>
To: Christian Marangi <ansuelsmth@gmail.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: [PATCH] sandbox: fix compilation error with SDL2 build
Message-ID: <20261231152219.GA353916@bill-the-cat>
References: <20261221083415.78568-1-ansuelsmth@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="QpHAH0sMDkV5kXUz"
Content-Disposition: inline
In-Reply-To: <20261221083415.78568-1-ansuelsmth@gmail.com>
X-Clacks-Overhead: GNU Terry Pratchett
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--QpHAH0sMDkV5kXUz
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 21, 2026 at 09:34:13AM +0100, Christian Marangi wrote:
> When SDL2 is included in the compilation, -D_GNU_SOURCE=3D1 is passed as a
> command line arg. This conflicts with the define present in cpu/os.c and
> the compiler complain for redefining a define.
>=20
> To address this, guard the _GNU_SOURCE with #ifdef to account for every
> possible value configured to _GNU_SOURCE.
>=20
> Signed-off-by: Christian Marangi <ansuelsmth@gmail.com>
> ---
>  arch/sandbox/cpu/os.c | 2 ++
>  1 file changed, 2 insertions(+)

Another patch was just posted:
https://patchwork.ozlabs.org/project/uboot/patch/20261231-gnu_source_fix-v1=
-1-3a3b580b11fe@vominov.com/
which covers a second case, so I'm going to look at that one.

--=20
Tom

--QpHAH0sMDkV5kXUz
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCazZzKAAKCRAr4qD1Cr/k
CqshAQD6qgiPBvDwezHnBMgn/GgiJuRFPeLssGcx0yWgiBn16AD9EltnNadHS0wS
GH4HwpQLiSAR9YsQ2b5V6QkmjuIHfg0=
=ewPQ
-----END PGP SIGNATURE-----

--QpHAH0sMDkV5kXUz--
