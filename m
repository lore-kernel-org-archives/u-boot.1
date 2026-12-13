Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A1C4606A6AC
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 17:17:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=yPXWWs4R;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=tSYYKnlL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 337D780CDE;
	Sun, 13 Dec 2026 17:17:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8Rzj91Z1fJeV; Sun, 13 Dec 2026 17:17:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8035680CB6
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797182230;
	b=RUJFUkFmaTK7wVBK3D5obTKEvtlANPEFXo+988MYkxQkS1rH93Ztko2Z+eHu9GCPyBku
	 C6WlRaLlPiQxrEc87GfPj2yb/xPkK+sXMGQ8RnPKqmGVjWe/mLE6oWwsxWoKtb7wCXJqA
	 uX/OP2SQ6ALD7aSECZ/por0OcS/jNlDsri3Wb0POWbD2xVMrcxZfmSMPWmzS6fXQUVVqa
	 qYm7vnqzdI1yBepUNNrtdsvb4jShweNVjJS5DuGesOlUNHy0Eqp3RhxH0MMaZgX5Wn++M
	 D+TLNYV87Gt2aolJKbgnE1uDmCQ1Abu4vs5ZtYoYb4NJ6UGYZgPEDgFTeZICddIl6sQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797182230;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=taVA4+PfyqSUgTopBtPtGuWiWlHW0cigFKZjei903bE=;
	b=Bx9n2nBHvRbPjvJQ/arRUql3X2ynZ50jcmTqLrAjfpV5M79Hg9Q5qJ9frF+uJ/t3Cqzb
	 AhZ9D3kD4bU549RoDZ8mD01F1215JOBPgEpAZGZBpvVhYaDudL+rZZPaAYKL9xDtAXeR1
	 K17wgsrfOL3y79xTqMr/wb+SMICNOqClN6X2IqRY0Bd2vE8GdQs9la59yJX7kY0Tg1DKh
	 87cq5mJhjzThK2RLK2MkXZvgrs4eXXwZH6NvSDvTm2iiLrjtoUV6IeyBf5h25ZnzYIx5j
	 fag1K6+RqYhFFBu5i8ku/H8BmZZf5vs2oaQ6vPMghG/GjckB85sPxp1YWywVQITPX3w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=tSYYKnlL;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797182230;
	bh=taVA4+PfyqSUgTopBtPtGuWiWlHW0cigFKZjei903bE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=yPXWWs4RgBLfcOkeCF4eTkXck4wOnuQz1Y4NBm6IXefEGRJbmEW5aWA6A+R9tahkr
	 N0tgc6+9ywV8vwIcpNn9eB6kTYHpgAVyqK62fGTU+J/Jc9OE1mldtyuWgP/2RomQd3
	 N2/SwgUBzqYZ9frZuJWDMpO4QTObro2pWcRPy+DX1y06gxExsBdzdgMKnPM0j9kkdZ
	 xXdPqsW2HyP4oBaAVpAs2F4033M/KD8qGSZpbqCbBO0YizZg0OlAr3krZ5ANtRTgrv
	 sHRiK8FV9lmxDwmrCsuNm/Zbi+zyp+CzYV1x1U+bT6G29t0Nh8Y+UapcNMm/l07+x5
	 FVr8m0idS6oVw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8035680CB6;
	Sun, 13 Dec 2026 17:17:10 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id D332F25E
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:17:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B9C6F80CA9
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:17:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8XXUnLAJP4xC for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 17:17:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7CCC680C95
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c31"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c31; helo=mail-oo1-xc31.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=tSYYKnlL
Received: from mail-oo1-xc31.google.com (mail-oo1-xc31.google.com
 [IPv6:2607:f8b0:4864:20::c31])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 7CCC680C95
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 17:17:07 +0000 (UTC)
Received: by mail-oo1-xc31.google.com with SMTP id
 006d021491bc7-71ad099391dso993730eaf.3
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 09:17:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797182226; x=1797787026;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=taVA4+PfyqSUgTopBtPtGuWiWlHW0cigFKZjei903bE=;
 b=tSYYKnlL4J9EfSOwd1qk/JO+CanUbhqSAuh1b1EDgqta6zGkATrbxyRRJSYlhHNCJp
 j2htzNpt17xbXHUseUaDXaUwXnfKo55ljUEtATOZKLEcUas0pDDUUNYVDmJ/yP5k4kov
 jE2M/a7FgMzL5WDE29DZhIcJ254DT986ygUkc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797182226; x=1797787026;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=taVA4+PfyqSUgTopBtPtGuWiWlHW0cigFKZjei903bE=;
 b=zpJqiA5ws0kQ98Hi059czYfs+twnNE1DmrwkBtQAyxyfnlKF2TQ2eFWpPwr6sBYm5Q
 RsrzC0d5L3nRqGvrmJFPLbIIQDIBzZdJuzhAxwtxcp4nKsIflFEzWtSiZ1EaZoW1PpWW
 bVWP0tUPu/UlCw3fdMG9NaBRglmsbh1x2Yg2p6NXM7PkJ1xj0z544mcOaNFhQ769/ylB
 uli7EbWI3mG5q0MxZzVzaYXXrAuijFLJ51O1CeBYwghFxVuIw/1RX5V1TOKNhchd/r60
 FKhqPNBs7yJosTG27N+WJC4kDVJbKUmSvDk4Yre+kwelieweWy59hWeZaxI5PYkvRh2D
 JtEw==
X-Gm-Message-State: APuU4Z8Rl+6UW5QLUUV1vkxqZYcgwoCygnKA7rO2CChZTQkMCiTYjRIg
 CWd8vcrIaIfLbtYDy2e99A22SK/DuC/68I0nJD1TqzLarljSqoMJoust9jeid3qn0Cg=
X-Gm-Gg: AZFdTZcGIX/6YsOdm/pJLtz87hcVq1b5OcQCF2b1VaB9wtNfHAHX/V1wcQxE8HFoL66
 PgRbZurDax7SIeLeEHmsoYwSYvuR21joUXs4ulk2tz3vNrE2u3boO7ul1AQb1UHko6Vm61JNVQu
 p9uNNiPfFKR0tbbt3oTbLCRifVfGKyZqUb3geGQlYVhsTzKbybL9Meoow+6+chmnzlA5mI102bI
 T88EX7kpvIyzUcED8wZG83TwPEhghzVnpGstkLiNHpk0Z73dXpwoczw8CVaAGmO9yc+gMIdhIoZ
 0Qqm4GZ9lETzKuNM1cbFsmJRCgD3SZVryJFtiDnFVCQNQK8l2ouaLjtd++lUXGxxBVg+TzpSQZM
 IIHaznQIaeFfGEcSOO+myeXaXVpcFJXiwups0n3DWOgIy20L1AycZ/sT38ob/AF/nZUZUtUW8lu
 vGqMVoqYreunGCthNEll2zrA+1aO9Wdh3dI5HmvTsdoCHOLP8xOGofI8sLYlsNh71Xh1WhWUcpj
 N9O8uoGgJC6mOU6AKGUVHM055CVrwIUrRfW+h0TngTj9VwUuhoZfMhKPwBLVjiKOa9x0rzjyGPe
 vFIN128eomG4l+sdPztfX+VlBk4N5I7PleAjGuhuSRJVoHx2VvBgtuQNRiqxZJG/kUUDehYBpYI
 8VwUnqled5/P1N6tD7VVUp/PZkCSKNzOoYyv83hh4bWYMD5+qK9UkgQNoLIh+lcHaUyfW5dOWww
 T0vt3A+t+jRt9dl57h2x8nGRSflaTu8TE=
X-Received: by 2002:a05:6820:1c87:b0:716:dba8:a185 with SMTP id
 006d021491bc7-71c5fc326a5mr5063645eaf.56.1797182226339; 
 Sun, 13 Dec 2026 09:17:06 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-8646fd10208sm3773354a34.8.2026.12.13.09.17.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 09:17:05 -0800 (PST)
Date: Sun, 13 Dec 2026 11:17:03 -0600
From: Tom Rini <trini@konsulko.com>
To: Marek Vasut <marek.vasut+renesas@mailbox.org>
Cc: u-boot@lists.u-boot-project.org, Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
Subject: Re: [PATCH] arm64: renesas: Disable DM_SPI_FLASH on Renesas R-Car
 Gen3 Salvator-X(S) and ULCB
Message-ID: <20261213171703.GG3263933@bill-the-cat>
References: <20261213135841.152517-1-marek.vasut+renesas@mailbox.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="cwmZmK1Sjah70mZ7"
Content-Disposition: inline
In-Reply-To: <20261213135841.152517-1-marek.vasut+renesas@mailbox.org>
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


--cwmZmK1Sjah70mZ7
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Sun, Dec 13, 2026 at 02:58:10PM +0100, Marek Vasut wrote:

> The SPI NOR support is not used on either device, since neither device
> enables SPI NOR connected to RPC in their board DTs. Disable remaining
> CONFIG_DM_SPI_FLASH to free up about 20 kiB in the resulting binary.
>=20
> Signed-off-by: Marek Vasut <marek.vasut+renesas@mailbox.org>
> ---
> Cc: Nobuhiro Iwamatsu <iwamatsu@nigauri.org>
> Cc: Tom Rini <trini@konsulko.com>
> Cc: u-boot@lists.u-boot-project.org
> ---
>  configs/rcar3_salvator-x_defconfig | 1 +
>  configs/rcar3_ulcb_defconfig       | 1 +
>  2 files changed, 2 insertions(+)

Thanks. This will certainly keep the problem from recurring :)

--=20
Tom

--cwmZmK1Sjah70mZ7
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCax7TDwAKCRAr4qD1Cr/k
CmzLAPsHR4cjfOQPEW85qB41PX3qKQyticeWwl3jcJ32R0FXyAEA53GQYfZvy+RF
0ppUEIzLZtHv4V2Y9KJUiI6si/5USgI=
=+Yvm
-----END PGP SIGNATURE-----

--cwmZmK1Sjah70mZ7--
