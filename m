Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE396606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:03:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=cGx6Dqxo;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=OkyDFz15
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BE20F82287;
	Fri, 18 Dec 2026 18:03:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id xxksRsPIIEat; Fri, 18 Dec 2026 18:03:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1C52F82339
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617033;
	b=cT+ZhSOgr7/QAet6qpTslTpZBQ7Q85Ss+0sGzidxoO4qVcSBoYEXPWuifxlD9VRxmI0k
	 /5lYqabLBUEDRh3Fq+DhFBBoWiAY5396V3xFOS31dcBLMfm/ixEYJ7jBKaZuzJd8AjfcR
	 miIgZsrClF0OcZS2I9oSlomM2NQc7/Eemn5PKXHYvEWrvM4SeInL48rBPY+kbvffzgbUu
	 YMVF7axLxNTEePWOkznNTWheIG71Ib0tlTr9xm8TUzG0+4E1BiKXjPmcyLURDJBCSy75x
	 XJKFzWQnFXWbeiF8ffl9eM1oKsFXR8AInlRCSJ7yuojHppw/ofjHvgZEWfjanvGuFBA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617033;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Clacks-Overhead:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=5MoLyDwlJxER283VVj05uVtI9Ft10aj83r0BinXjthI=;
	b=l5H9zq5jS6HSK07I+nkjFWJsqoSzw3rZVE2bnRfDN7g+U23ylME3vZSHyp4Sw6kiiSOQ
	 aHwHuNvoe5jBo/kbtf99qfXkbZCUDH+cF7zBUeUnimuc8gcikSAqpQ81f1MIl9qDpjnPa
	 bpA8acXxTQZlfvJevIjOMmEtq0EJYbkxg0VsJZjPIXBnX67QgCBMo5VkAQ4CUs++yCNVD
	 IoikIQq9No55QPhqNDhGa7J2ZS+6S7k4xfeRiDu3le9lE6oELYaKsHqTbX48Xn2w/mdbq
	 KJ9qX7TwR+uDDSaIvzNdb3ck8xW5V2VI9UUOnxf/A6XBJwfzbGxH2ZoG9kUp17w1e3g==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=OkyDFz15;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617033;
	bh=5MoLyDwlJxER283VVj05uVtI9Ft10aj83r0BinXjthI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=cGx6Dqxog8yH8Km18DszZcAg3SU/5bZOvEQHCWeFgsuKijN0CyeW7ahmM9e0BaXv0
	 /b4Pnxo2UgEY6A9S+cwAtTh2PgbtEtLOv6tjfTYjO7hYxjh4YmbYxvaW4PZx6DuJef
	 /z0+5g2TFFOBHoaFVPMrL+NvfJwtKsnJxWAyRRn4rybL0+b2Sw4M0zlcJIpEd4O25U
	 wNim3tvfYl+WHyWwXgCGZADO1vTr55VlFdmdN4XCUwCHUgTrRnQhE1ntIxRlvVPzy8
	 7O+CgU39kQux7hHm+Xl7GQE+rrHE2J8AzTftcJPCOTUeVBtOCwIhtScRanTnQs7FJ1
	 lke0PmhmYAHiw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1C52F82339;
	Fri, 18 Dec 2026 18:03:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id D76B8169
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:58:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D46BF82321
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:58:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KyndqTrLlQgB for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:58:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32AF982320
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2b; helo=mail-oo1-xc2b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=OkyDFz15
Received: from mail-oo1-xc2b.google.com (mail-oo1-xc2b.google.com
 [IPv6:2607:f8b0:4864:20::c2b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 32AF982320
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:58:08 +0000 (UTC)
Received: by mail-oo1-xc2b.google.com with SMTP id
 006d021491bc7-71ad5f20016so1520102eaf.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:58:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797616688; x=1798221488;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=5MoLyDwlJxER283VVj05uVtI9Ft10aj83r0BinXjthI=;
 b=OkyDFz15JU9/z1ZQd3Kh8nP0aTsHkTfLGLN/Hne1k3VesKJyVs+94nrb5dRMXF9Oek
 /yARHNrEj2vPaEZ/VfAPNHfQzsrZWyIlxkOQGZL3IF7oViRaf3xgeGnbx5nAdX1eFBfS
 kWaTf0uTMZJqS5fZlSzgV8m2VmdVzjOdFEaDA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616688; x=1798221488;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=5MoLyDwlJxER283VVj05uVtI9Ft10aj83r0BinXjthI=;
 b=B1DyhShsTTTBoFMbEdGc7Jn3sAhKL/KPgTRl8B+QAl3ZxgjfKDdxmZC2CXhPeXJC0u
 xWgT/TAoQWrvGpsxrsQgXBCRfyFwbuj33DH1+uLHwr13VWCgwSA1vPxefbXpG/jIwdms
 s/qrhu3GoXJ0KOvchp9mJAgr6ntJubFyopQ/p7VOsB4npJbUN6VvXACl8I6HBDGVdr68
 Tkl5sYOICJhCvFHwEPgLd5oj1nrZqnqWHZKE/85YA0e8dPynU5LPOlqP1xgF2DUZX0qF
 rBb4NDf2UtFjFXr3YXtiPADFTLvWo/zYPpAGrcawTJuqRcbr89IUsRZueDiXk1/fb2Cb
 AS0A==
X-Forwarded-Encrypted: i=1;
 AL+hErHaDIGJ/IBsHh5nvPtizB7n1k67CbW92QJGXvtNIluDwZlEXpPBrbsDzeznqN4+CYRxitr8gcA=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uHZKaFqDFgCwdEP7PLe6azAIH2wpq6DTHHd3Wu1/ixkKUJAc+98
 v4cpDX70PvKsL0LnUE41d5Sg97rL17HgRmItbW5ZleNYS/ztZC4d9hCX/ozIelpwk6I=
X-Gm-Gg: AZFdTZfEdHg5EKwNNT995suKQBLunkUCrLn/5wpJgYM2yMcA8O+CMCvBaFq8oLuNaTs
 vnIw4HSYILe1pQ2xDTSvOYYo1ZGZ6oTQDUtEKTi7ye+bh8DLUOZ7V9OG7BC74pWpXSz/9wZltfg
 4edE3/9Eb9G1K8MiXeSe1LD+8DWutwbWih8Wd1nMVjiaGwHdFKpKwNh4ZOt+wij2biiTXF7la2i
 RWPJZlV4cu2c7ciA91aipCkmqnzEGE3eBjTgCdz1CZCYzpBtbnndVeBuB9hweCEgdTFinWhN2Tq
 bmRIE7pvK+b2ez6U3MbfzLv4qQ/McTlodJ+xlo05HAh1vdXAPN7U2xrSkZUMgOenO1g8uBqBKaF
 YL5/0E8Lr+GUJOKkSIV7ar69Z3oyFg65UQLVW0nAuKGXeypYs3j2In3zUbGcBDbL0WpTFuxFA5J
 DZaKayOyl53mp7V0uQmrp5TlvmcEOVvzZnxjtuPUBX6gftT7U9FE/SbStESTkDDXaSrya7Zkv8u
 tfXvTpOMSZ0xgGje/yQ1vZa10DEUrtCIWgC4m74do5NjG0gtGgV97KAEapQ5nYP7pEquFyZwt/I
 rT+ggQlzYDhZKJ416jbt230l0q2ZjLISPnXOvtdODQKkKJG53ZW6O5BUlfBO8OFd/yf3yWtWlSL
 z661Jy+Id8IBcaLZ7Tw8AqcrFU5FDeTMWUgje5bePobJ7JBFN6+AtQYDuJs5FmbaG0GKQD6YTuP
 Y6qEE4yTnr72n38bEL6iFWJ1VdsLNP9DtjG6qyYJBB9PUSBUJCLzH/
X-Received: by 2002:a05:6820:3095:b0:729:a250:e54a with SMTP id
 006d021491bc7-729a2602c81mr2374042eaf.0.1797616687712; 
 Fri, 18 Dec 2026 09:58:07 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71dfa147cfdsm11276494eaf.2.2026.12.18.09.58.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:58:07 -0800 (PST)
Date: Fri, 18 Dec 2026 11:58:03 -0600
From: Tom Rini <trini@konsulko.com>
To: John Crispin <john@phrozen.org>
Cc: Ilias Apalodimas <ilias.apalodimas@linaro.org>,
 Lukasz Majewski <lukma@nabladev.com>, Vignesh R <vigneshr@ti.com>,
 Adam Ford <aford173@gmail.com>, Alexey Charkov <alchark@flipper.net>,
 Alif Zakuan Yuslaimi <alif.zakuan.yuslaimi@altera.com>,
 Andre Przywara <andre.przywara@arm.com>,
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>,
 Anton Ivanov <anton@binarly.io>, Aristo Chen <aristo.chen@canonical.com>,
 Billy Tsai <billy_tsai@aspeedtech.com>,
 Carlo Caione <ccaione@baylibre.com>,
 Casey Connolly <casey.connolly@linaro.org>,
 Charles Perry <charles.perry@microchip.com>,
 Chen Huei Lok <chen.huei.lok@altera.com>,
 Daniel Golle <daniel@makrotopia.org>,
 David Lechner <dlechner@baylibre.com>,
 Felix Moessbauer <felix.moessbauer@siemens.com>,
 Guodong Xu <guodong@riscstar.com>, Heiko Schocher <hs@nabladev.com>,
 Honbo He <hehongbo918@gmail.com>,
 James Hilliard <james.hilliard1@gmail.com>,
 Johan Jonker <jbx6244@gmail.com>,
 Josef Schlehofer <pepe.schlehofer@gmail.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>,
 Leo Yu-Chi Liang <leo.liang@sifive.com>, Linus Walleij <linusw@kernel.org>,
 Marek Vasut <marek.vasut+renesas@mailbox.org>,
 Marek Vasut <marex@nabladev.com>, Michael Srba <Michael.Srba@seznam.cz>,
 Michal Simek <michal.simek@amd.com>,
 Mikhail Kshevetskiy <mikhail.kshevetskiy@iopsys.eu>,
 Patrice Chotard <patrice.chotard@foss.st.com>,
 Quentin Schulz <quentin.schulz@cherry.de>,
 Rayagonda Kokatanur <rayagonda.kokatanur@broadcom.com>,
 Ryan Chen <ryan_chen@aspeedtech.com>,
 Takahiro Kuwano <takahiro.kuwano@infineon.com>,
 Tien Fong Chee <tien.fong.chee@altera.com>,
 Tomas Paukrt <tomaspaukrt@email.cz>,
 u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>,
 Yixun Lan <dlan@kernel.org>, Zhuxu Ran <zhuxu_ran@zohomail.com>
Subject: Re: [PATCH 07/16] sysreset: add a driver for the DSP Group DVF99
Message-ID: <20261218175803.GQ3263933@bill-the-cat>
References: <20261218132859.1113365-1-john@phrozen.org>
 <20261218132859.1113365-8-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="5kj5ZR2ZSPOIxjV4"
Content-Disposition: inline
In-Reply-To: <20261218132859.1113365-8-john@phrozen.org>
X-Clacks-Overhead: GNU Terry Pratchett
X-Mailman-Approved-At: Fri, 18 Dec 2026 18:03:50 +0000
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--5kj5ZR2ZSPOIxjV4
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 02:28:50PM +0100, John Crispin wrote:
> The clock management unit of the DVF99 restarts the system when
> software writes two keys to its software reset register.
>=20
> The clock driver binds this driver to the node of the unit.
>=20
> Signed-off-by: John Crispin <john@phrozen.org>
> ---
>  drivers/sysreset/Kconfig          |  7 ++++
>  drivers/sysreset/Makefile         |  1 +
>  drivers/sysreset/sysreset_dvf99.c | 62 +++++++++++++++++++++++++++++++
>  3 files changed, 70 insertions(+)
>  create mode 100644 drivers/sysreset/sysreset_dvf99.c
>=20
> diff --git a/drivers/sysreset/Kconfig b/drivers/sysreset/Kconfig
> index bc34bc60177..700d5eac9d4 100644
> --- a/drivers/sysreset/Kconfig
> +++ b/drivers/sysreset/Kconfig
> @@ -80,6 +80,13 @@ config SYSRESET_CV1800B
>  	  Enable system reset and power control through the RTC subsystem
>  	  found on Sophgo CV1800 series SoCs.
> =20
> +config SYSRESET_DVF99
> +	bool "Enable support for DSP Group DVF99 system reset"
> +	default ARCH_DVF99
> +	help
> +	  Enable the software reset of the system through the clock
> +	  management unit of the DSP Group DVF99 SoCs.

Assuming this builds on all targets (and so sandbox, and CI with
allyesconfig will try it), this should be default y if ARCH_DVF99. And
if it only can build on ARCH_DVF99 then it needs to be depends on
ARCH_DVF99 and then default y. And this goes for all of the drivers of
course.

--=20
Tom

--5kj5ZR2ZSPOIxjV4
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV0KwAKCRAr4qD1Cr/k
CrpdAP9U6UT/wZ6xsaJOxLCDx9zGZnFvWFHaumqjABGnXNepzgEApZYYqkG/1Z1d
D53iuu8mVvAh+VDg7Ud/hTyCskPshwQ=
=dd2O
-----END PGP SIGNATURE-----

--5kj5ZR2ZSPOIxjV4--
