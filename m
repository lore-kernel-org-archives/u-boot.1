Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF4F9606A31C
	for <u-boot@archiver.kernel.org>; Mon, 30 Nov 2026 17:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=kctd2Rtu;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=OXE1dBSR
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8229F808C0;
	Mon, 30 Nov 2026 17:38:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Rk9oOcqvCYCX; Mon, 30 Nov 2026 17:38:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AAF5E80879
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796060290;
	b=Z8iSg3ZCTHLGfOjqcYRWldZjDbB3ivLphV2FEcSOSELbHWVOUi0qQd8ASM+5D6sgmmES
	 ICIzTgMQEwQl4b0uzqGYXehfw1tx83gEAFfZUWA9rwuBNVa6oyj/Awz1PI22RsmU1xA53
	 nXwxaMH2NKba2Rh2IqDDw2eZyc+XIcXfY6wUlzyGU7piB5cN+jX+wF4HZcLqTPr3gDtHu
	 aY5PyV+Njqzjoz6W6v1azBBwQaoU2SD/WsbBSZ9FVA7jlzTCO93kVnbdms51PgEnZpHT9
	 G+SoCeY6ia3kaKXXJ+mviNdm+7jqzFFqJ9cP910zGjqM29JTpFUK94tW3JyQp6N+5oQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796060290;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Clacks-Overhead:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=RT0xtcpgI3nRFtGvfrbWj4VqKJMfSYkIMDC+Mh7useU=;
	b=ohrpkXdtNGQWpuy2ryhWJibReEMvqOk+G9s+aXF9DutGvJWXfawSyy8rR4alJvzeVVv1
	 inwRbSQuL9klsW4Si3xgNwgIE7xCgWIxvfYITFXKuUnu1FAVVsMyhhiZO4U/faNAVPEUZ
	 EYm9SfLioFlM26oyvlfnDCYoINQcgVQTusi6A2Wgks2+sruMLTdU3AKT/HyK9s+lHP5s8
	 jr/69vtYDYl9fPc49aW1LrzBt4Dbz0DykDJszRLS+p+43Q8knsMfjBxTH3opXK++yKE10
	 dvKztQj6AXGC/vj62a0xkFnDaOSNKBVNOe3qRvb5zvPF66Pe+PSIdTc91mDoM+Yo6QQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796060290;
	bh=RT0xtcpgI3nRFtGvfrbWj4VqKJMfSYkIMDC+Mh7useU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=kctd2RtuWN/1AtQuE0T6XY/MF2AmzkD/ZM1Pqg32ZrgfOt/LxTo5zZgweEWICwO7W
	 M1VS0xFcP7pLk2gkGxCh/43FrihZ8Ye0r++1UFJ7en/pKlHvFlEib6U7XgGP4/Yr6t
	 Xtmuyj/3j2wSREgvG4s6JVrNGmC89rLd2xJzHdgE0p3DlzKpSmWukMv465Yk4m7y1E
	 YjYb+A2MiFpJfiVG6tKJp/U+V+dNNf5qs5xzwKN4bX3OZFFVudStcI1JeAlDXq4nyj
	 o5X5KLs5pkq3euPpkrxtJKuDRWKHyW/6w2LxJ9RX6Tv9/4uOy+I6hfgAM0gGCRmp62
	 cILtc+7ixdM3g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id AAF5E80879;
	Mon, 30 Nov 2026 17:38:10 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 79EDF49D
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:38:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6BB5C60766
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:38:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 45Nd-1fadfXc for <u-boot@lists.u-boot-project.org>;
 Mon, 30 Nov 2026 17:38:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6D53A60743
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2e; helo=mail-oa1-x2e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=OXE1dBSR
Received: from mail-oa1-x2e.google.com (mail-oa1-x2e.google.com
 [IPv6:2001:4860:4864:20::2e])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 6D53A60743
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 17:38:03 +0000 (UTC)
Received: by mail-oa1-x2e.google.com with SMTP id
 586e51a60fabf-4cde21f3efcso2802904fac.3
 for <u-boot@lists.u-boot-project.org>; Mon, 30 Nov 2026 09:38:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1796060283; x=1796665083;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=RT0xtcpgI3nRFtGvfrbWj4VqKJMfSYkIMDC+Mh7useU=;
 b=OXE1dBSRuyt5S6QLs9nbYDAsnQXy2SaGlA3O9tlvVxCYRnYvTZppEp1BFbqx9rPcl4
 WWLgP3+6AZh0EI1/ViPhxlTfQsYuiyp/5g5FarVX9YcvXAhb+gxx+dIy2NEOjFF9Cpoh
 UZMPSaWmuWiWhy0pfRGe7WqLSmErTDMxu4Tsw=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796060283; x=1796665083;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=RT0xtcpgI3nRFtGvfrbWj4VqKJMfSYkIMDC+Mh7useU=;
 b=rMG1oAfhpjnwgfU3nzuJyTo5MTe2HEgBX++ZeXLa27UEihbauziA1bNBAe+Zxc8GPE
 +MH9Ao8IQfrerxlzHacCbHOc3dOZizQGmWfKttqxDPZFBnhbzaCwxbKivf1W8n8Vh3Ak
 Ir9T/0xmPLNfdjGKNEi7EcWYvJ8BHzgztrYO6oebRoOw14qLb3uToM2N2VTCEfGXLCqM
 rDstzjrTOC/6dyh6QI17/NnWTBKu6tGMH1AksVxnd09vhnXBTNPVZEElh8Vb+iwGIG7k
 Yz/0Ay1ePDeiJdG3/1cJz0MpdoOObyF3M5IDiyYT/QaUbB7JPnvCfnp3OfRgrVE03+qX
 QLTA==
X-Gm-Message-State: APuU4Z/e0Cvuuq69FHCQAlvj3wMY6fZjrp0/aZT3TPBWQ0iXASfHFGDz
 KvOiY0Utn/i7bXlD+BRzUycotdEfKgdoM6H3kJNHMiHDQi3YSdULBfzP/Wv+UBDSbmc=
X-Gm-Gg: AZFdTZcvQYxFlQ3MOFYZWX9DeOQCNDz1us/ez6Qb4zxTR1+RGGLiF+/BFTw35UE4PIe
 ix9djwZTy8NpFh0dsYQWA/MHCycxZKd1EmK9LstMlES4aCgnwI9ZA5+mMYL7vl0BLYhvk3PiASq
 z2nHFPW55FbkR9I2ZPiurnLF8jeNM0RJrMTbKnoIgH0hBsBodqx7stvyVNsr2mkMwAMDQ+m4dcI
 JUTOjiRCf+RYYO4D9OQ1RJXXlk2ilsdm2ESFFQ+hAqJnUh8RTCzAzz0CC9UMHc59XTszAtKFOyD
 6lVXCFvgwUU9Hs0ZJwrREDfFQ81s4WMaxTpA3zCFGOT1XnaAOXaXP4QRWhVWnl/5vec49nkjJMx
 QBootg/cR/m6zMlQgJHix3DkThiHwBMYq6cxLQEUfwsAyRp11B5bEEus+WFgqTQT8JC9CbTLzZL
 fLEV47pzmGNGCCR2KtjMjrjpmoDzFaetn9dhse3DrnW/JBc2KqWCWjkIDSRZSW0PKryAEgMlZ9a
 NdevdPp+C2nr3Q6FX3bC4YJgUqBUFZsXSlIayN11V0XdsJhpUws8RZ40RJ8+cKQ6NBDNSZYNSTP
 3lqy58yy1qIRSVIU+VMPTB+Z/KxRf2j+OjE30idtdJqRSH7lIQ/PpGGJTuB6TEA7vdZVIGlhVzB
 wmWjN4427NYo6zkJJ+XymOBJ0SE7b0v/+9AAqAvcwe4g2DBaw/LQMIcMNvV7SwYSx8miCJoKWuP
 R3CwzBZb+CmDakyTOO9rXGy1+3s3thaseQu0Kcl1ywyLywjWMiW1gl
X-Received: by 2002:a05:6870:b511:b0:4a7:2342:e64f with SMTP id
 586e51a60fabf-4bc84d1d80fmr30903702fac.38.1796060282829; 
 Mon, 30 Nov 2026 09:38:02 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-4bc5f7ae7dcsm28114088fac.8.2026.11.30.09.38.02
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 09:38:02 -0800 (PST)
Date: Mon, 30 Nov 2026 11:38:00 -0600
From: Tom Rini <trini@konsulko.com>
To: Peter Robinson <pbrobinson@gmail.com>
Cc: u-boot@lists.u-boot-project.org
Subject: Re: Pull request: rpi-2027.01
Message-ID: <20261130173800.GS3176972@bill-the-cat>
References: <CALeDE9Nx3heHufjQ0Y+JyVYXL=5f_Y9jpDYyxQS4c0XQXXmQFA@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="k6CF4E8AcOHWrZ77"
Content-Disposition: inline
In-Reply-To: <CALeDE9Nx3heHufjQ0Y+JyVYXL=5f_Y9jpDYyxQS4c0XQXXmQFA@mail.gmail.com>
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--k6CF4E8AcOHWrZ77
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:02:22PM +0000, Peter Robinson wrote:
> Please pull the updates for the Raspberry Pi.
>=20
> Updates for RPi 2027.01:
> - rpi: pass the bootloader node through to the OS devicetree
> - rpi: set boot partition from devicetree
> - board: raspberrypi: rpi: add nvme to boot_targets
> - configs: enable NVMe on Raspberry Pi 4&5
> - dm: core: try harder to find a DT node for DMA constraints
> - board: rpi: Move discovered_ram_size to .data
>=20
> The following changes since commit:
> dfcfc4c9f78d1743f490a497082a4ec8e058aae8
>=20
> https://git.u-boot-project.org/u-boot/custodians/u-boot-raspberrypi/-/tag=
s/rpi-2026.07-rc1

Applied to u-boot/main, thanks!

--=20
Tom

--k6CF4E8AcOHWrZ77
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCaw20dQAKCRAr4qD1Cr/k
CqGaAQDaS9bwvjH7zTjIrg5eNctfXzAadIO+YdE+uEYZJmKfowD/e3SK41VNPO+X
Mv0ZqTNfZIr3urq5sPJEuSu+C5jI9QE=
=6g+k
-----END PGP SIGNATURE-----

--k6CF4E8AcOHWrZ77--
