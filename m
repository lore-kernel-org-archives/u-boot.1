Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFF9E606A324
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 15:25:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=DWTg5844;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=UEK0JW2/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9557082146;
	Wed, 16 Dec 2026 15:25:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3lalmXpMzooz; Wed, 16 Dec 2026 15:25:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org CE7AD8214D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797434710;
	b=qiJi+62G2IC5N8AzT3zi63ka74y61iYSculciEsbNTkMChMpC3ppuR3sSxI8/0u0RS5J
	 uNNIRbw8KU7/WTQ6rX3uSMcu+zYWqtz63tw4EtKpMisgTj42fgUxx9DQNjG00DCmVfx6j
	 bBAaEnAQrAvLnf7zyMPoO0rzjfh8vzca4ePt+tb4qCCUeY1nXpdVnZOMVlQhwN5sROlbs
	 jVrQ1QB7sfIAzMr8jZCDJSCaqQFFZrDlXKB6PD/rJ3/XZqgjL/IKHOxKNHHVjsifOOqpB
	 kBcKzfZHTureC+tKsZb8bQS2iUTlo6ZDKC5vNCOXYEtlJqt30XQIBb7+2UzMZf1uPwg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797434710;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=3QCAl1B44EOK82xAQOWEd0pdQxKGGsjllV35J+16zzw=;
	b=C4yjqMyXxnkpyxPjm/mUexiOIdFiioNwsvGqxLzkgSmj1oEUKvhKj/6WUZQCx8dww0xK
	 vjOxwEOpXMLkduT2tG0vi6QIp5MECKnVy+UyRyRvNZ3gDV/XxJfD+a85r2MyssuPPvGfM
	 IlNj7xWmTX1F1IC6OHlY+QUJxX1+ZcOTf+qUbJFE6Mh2pXC8TEl32Pee5bJhKWOTZNC6H
	 vDTsjWekls1FEIU2XJuf8CVI5LcHueQb/ISHc0zYXnniPrz8yzlgykJ/PYzccm4T9wUxu
	 KFJ1PFa92PpjviIiRZSAaNG/rdVhVdOS+sEdS/iUHYKfDVMyxudDtWLSsQQAHRbKfXg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="UEK0JW2/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797434709;
	bh=3QCAl1B44EOK82xAQOWEd0pdQxKGGsjllV35J+16zzw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DWTg5844c041gEZ8JRTlDfn9Wy34mXmYO8HukethKgqSEdav+EquWy98Qv64ZaPgR
	 ti2yUJmDtlkULxyjMewgfBjIhHA8/zst1PbuAkrhyab2WMNbdLe+KxUF1RkIV/Qar9
	 1NCYAWOe2OYgymcB4CkYKv2vjVQ5FfiPhaqNNosRftr2MWb7Fnvt8RAOAtt+hEauLs
	 /sp1ri3dZAdKD+JcAy78nUd4v5ePwSAgW4F/xbRsqmHElnEd9b6cRUAQWWuDemf4QK
	 Wx1P5VgObnF1wEz2F6VDLf/nutiP3PAWFwYhKHxZ2r5P2Ybr1qwMN98cy8BGMa6ab9
	 hUdFd4l33zC5A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id CE7AD8214D;
	Wed, 16 Dec 2026 15:25:09 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 023114AB
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:25:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id DAC158214D
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:25:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hCOHYU9uGR6L for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 15:25:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 29AE582146
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::34; helo=mail-oa1-x34.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=UEK0JW2/
Received: from mail-oa1-x34.google.com (mail-oa1-x34.google.com
 [IPv6:2001:4860:4864:20::34])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 29AE582146
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 15:25:07 +0000 (UTC)
Received: by mail-oa1-x34.google.com with SMTP id
 586e51a60fabf-4f5baa543baso1318920fac.0
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 07:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797434707; x=1798039507;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=3QCAl1B44EOK82xAQOWEd0pdQxKGGsjllV35J+16zzw=;
 b=UEK0JW2/GcFBFmBAAA/G3q8V3M/EiXIqtPjUscX2bSMLqqiKs8KrlD8BBGDo3rNEBq
 fKYrj7Mvz4oVMkYKWtajoH7vQnoIhqZq37M1T0229TQhCJwNZYjxoOkjpu630t8vdJEg
 jMR9EMEdWx07Po38ccXJk3TPIeQY4U8XL9pxs=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797434707; x=1798039507;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3QCAl1B44EOK82xAQOWEd0pdQxKGGsjllV35J+16zzw=;
 b=kBN/+GmdLwl8dseQcfW3Z2AUIOtEKtTdpRxxr0OV6tG4omnzKeUqKBTTHUgQJis99w
 HtwH1vyVr0k46APN4diq3UP1aotPQox6MfIZi0uvIeT0pM9dHNgzgLr+KYvgLdkc3uNu
 Uq/5c+hhNs56yqlCzjl+jBV59as+51qP89gcEsWwEdeo90r3kz0fEktiZ16jTY4KA+G/
 m2Ivf2Usx99rTz+Pe7awiK18ZBkW9YS9rdQ6DGzbtEKvbBEy1sTHbn5U6/jWi4a/LY1C
 y1rKCveNEUoRKTfLzsAQMV8278qRNLOizKP80jAUqIBFHZSjRkBQY2RlQ5EHlPbUttS7
 GT/w==
X-Gm-Message-State: AB4q+uGOOljaiC24s5iKSEQ1M85IPIz0S2cweUaIuj0zrtGwUP5FBsXf
 oiTOnAg5ScXmgGuR4kJ3ndZ2IbVqgQv12DEC8dOcVOUw8wocGDyuyNEIFmyfXOaPBOI=
X-Gm-Gg: AZFdTZdnMYT1a0oJzUhpSaIskTzzZjNYhhq8QcVzk5dpbcR6TfZ6ci+Dfj55qcKVw5x
 Gmk1vzN2WypT3yAlp2Dq0DA2GxdDR8p2XS6XlIf6RupgtIAzvlk/rhgn0ZIcfmKqER3jvKIh/gm
 b/s+kPMnEEQliHnC93C3MohE19HMf1HNShjoOlfK7aZhrppTOkZ7oHd2KmMYDbL22V2bOfppd9A
 GcI6uX5qQMLPZghhrT5cO3t9stL2AjSrhqqCRGUBX3yDQdOEhqciq22nk1uv84cxBl3YuBcCLfH
 dl7vTsIZVbGiyttdk5elvAIs3iWs9LUAOy08FmvSGb36ssphHJzV+YeCazKYIVxPTJOV2kKNnEt
 RaQyH77Xhn9cBkw0MTzYb1ySC3nhTR5Au8WdHY+1HePpaHlwi4mhQX7nC3EArWnE8A1rFlPQ+NE
 cXHqdEqVYvx80DjCW8tDWgARerHGxXjAM8gEX+slsAGG4OFxGpx8xlffHYnijWCjNV7DK1V0TsE
 AQVrsKMjnB9Pc4W8GuLfxVa4nO6cC7MJvR3wty7NnwzdgyMKrjbMlkMn+LC8a6bRyKXwwbH9uv4
 GL1QxKnK1C3JDuRFDDHxmBQe7fi28UhJdWpbu/VWXhlxE3jRjFLWZaO6S7rClf/iD0f7NiOIWLg
 I0fTj90tHR4tQsn072DmAAtXRr4GuLBxdYTq5cF0LxlLT64wzaP9jcQoo93Knr/RflD2+MT+6ED
 wgtq41Z2L34f4cg7ShqVObkLOFUWJj+nzRuvwRgggA1EtHZTwe5HR+gA==
X-Received: by 2002:a05:6870:2051:b0:49e:5d89:be9a with SMTP id
 586e51a60fabf-508c6635c17mr3040180fac.58.1797434706537; 
 Wed, 16 Dec 2026 07:25:06 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506b00782f0sm5111264fac.0.2026.12.16.07.25.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 07:25:06 -0800 (PST)
Date: Wed, 16 Dec 2026 09:25:04 -0600
From: Tom Rini <trini@konsulko.com>
To: Shiji Yang <yangshiji66@outlook.com>
Cc: u-boot@lists.u-boot-project.org,
 Suraj Kakade <suraj.hanumantkakade@amd.com>
Subject: Re: [PATCH] Makefile: tune LZMA compression parameters for smaller
 binary
Message-ID: <20261216152504.GV3263933@bill-the-cat>
References: <OSCPR01MB15019421E37D18660B75AE6F1BC5E2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="XI4D04nI38d3a48C"
Content-Disposition: inline
In-Reply-To: <OSCPR01MB15019421E37D18660B75AE6F1BC5E2@OSCPR01MB15019.jpnprd01.prod.outlook.com>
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--XI4D04nI38d3a48C
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 16, 2026 at 10:01:00PM +0800, Shiji Yang wrote:

> When xz-utils exists, use xz --format=3Dlzma with lc=3D1,lp=3D2,pb=3D2. T=
his
> reduces the image size by ~3 KiB for gardena-smart-gateway-mt7688
> (274128 --> 271138 bytes). Legacy LZMA utils lack support for these
> options, keep the original lzma as fallback.
>=20
> Signed-off-by: Shiji Yang <yangshiji66@outlook.com>
> ---
>  Makefile | 4 ++++
>  1 file changed, 4 insertions(+)
>=20
> diff --git a/Makefile b/Makefile
> index b7e0cf5dc12..2ba1a6cc719 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1359,7 +1359,11 @@ quiet_cmd_pad_cat =3D CAT     $@
>  cmd_pad_cat =3D $(cmd_objcopy) && $(append) || { rm -f $@; false; }
> =20
>  quiet_cmd_lzma =3D LZMA    $@
> +ifeq ($(shell xz --version >/dev/null 2>&1 && echo yes || echo no),yes)
> +cmd_lzma =3D xz --format=3Dlzma -c -z -9 --lzma1=3Dlc=3D1,lp=3D2,pb=3D2 =
$< > $@
> +else
>  cmd_lzma =3D lzma -c -z -k -9 $< > $@
> +endif
> =20
>  cfg: u-boot.cfg
> =20

This is interesting, and I can see similar results too. How did you come
up with the lc/lp/pb parameters?

--=20
Tom

--XI4D04nI38d3a48C
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayKtSwAKCRAr4qD1Cr/k
CutMAQD3es24KKkcCpwQpWmEnZC4MrwtG9sPOAdnHJvNfHFcRwEA+DBGXkk5klnF
qGRF3COh6j5zRdg+3v62HjoPghlQIAg=
=BTpU
-----END PGP SIGNATURE-----

--XI4D04nI38d3a48C--
