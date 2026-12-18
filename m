Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A94E606A32E
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 18:03:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=C86aYTxa;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=cWCfCJj/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id F346982365;
	Fri, 18 Dec 2026 18:03:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wPomqOWvGfGS; Fri, 18 Dec 2026 18:03:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org D396D82351
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797617035;
	b=rpvjPPMClxmNQbBaoyfjtLluN0w/JF2ydVE/ANb3+P0E44v5Kyd86e2NHIRZreQdrOz9
	 dbBjG4rdNZ6BpGj6cpDbaLgZ0J2UvVUYb10OCF5J9eJQYJoEMZxGjDJsLKWdV4yLlU3XW
	 psyoRblqRaA4nOdqtmj33oWo5p2xGjle2xpP/4tcXb+7dXwnZiiid2osV0koOzPBy8LJJ
	 DTCVTfHMfGsrqcmfjVeZyt5Ca8B8eyZDMYs53aOUl8km5RYIE9sANfnLzonyuZtfaknZ1
	 LyzYrn047g3jai1ocq1DHzBr3K4VUsvnmfeQTyRNHxf6WbihZPtcIjH4NzBBTtkE9Bw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617035;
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
	bh=4rdx92HtW61vMFFKPTKJOgnzoiiwIBtydfp/ARPgumc=;
	b=sWVv6sp2tkq7iaF95KXhKyC4TS0MF2qcrCoRL+kVI/oIor+6dDzWxOm2iqIozvzOYX5A
	 YRsJDvfSgaPWXyPrCADlzlQnXg82nBIjsMhfqzM+pI03m07i4JFPZua0RlQ1PFSshQ/Jn
	 W0VIOyVBYlomWk62K1jAIy2l6QgSedNf5UZTgyuhyAqBqIQhcCdZlLqJq1wXAXTvL02Tc
	 t5uaIKXAn+jBfmbcsx7qlC5PJy6xlRaDWAOuXSYp27ioZI2ymp1g2mD//KLBHt04KKriV
	 bOX462KNP7CovXroUC5l0sWcWE+3O5qqRgd8dqid5WwEQAe8cshZGjb65TE70JRVTIA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b="cWCfCJj/";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797617035;
	bh=4rdx92HtW61vMFFKPTKJOgnzoiiwIBtydfp/ARPgumc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=C86aYTxaMBE5xY5J9rxAy5L6/icn3Ee48+aexvg1PbH6XRonaWToYsHaCM5/O5wGU
	 cJrTo8ZNdFW8h4aoGosMPN9BDM4BYLMli3GYXGcdS6EeLceh9dOM4W/tnRN8OZGb8/
	 CxfvScVof0SJjIPgWOTHSR7yBivaqRECM6XKXmuoynZhBtA301rdxt2NRmF/7ePS5V
	 SXbuqNVOaM722OBkt5xZESAYc3b5wRcQH+FS4Mz12SSmgnVBq6KPXhQIv6nt/v/xvy
	 oTqc1ajP4i7JncSYt021oeSrb35/FeEGoQWib+Gi2B1XZ4bqWbizBd7Chbyc3wBu4g
	 O22PDKgQhXTHg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id D396D82351;
	Fri, 18 Dec 2026 18:03:54 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CDC2ED7
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:59:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BEA8182341
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:59:26 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Lwo5lSW0I5bx for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 17:59:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 081B082340
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22f"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22f; helo=mail-oi1-x22f.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=cWCfCJj/
Received: from mail-oi1-x22f.google.com (mail-oi1-x22f.google.com
 [IPv6:2607:f8b0:4864:20::22f])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 081B082340
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 17:59:25 +0000 (UTC)
Received: by mail-oi1-x22f.google.com with SMTP id
 5614622812f47-4b28d9537bcso594052b6e.0
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 09:59:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797616764; x=1798221564;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=4rdx92HtW61vMFFKPTKJOgnzoiiwIBtydfp/ARPgumc=;
 b=cWCfCJj/zC/LFHjAI0uyrrGnNliU0NfIH7OAXoEBnagL4vbTkMmUlSkkZcKnOqDg+y
 HDOzTkEslj4m9yhLUF8Pa92xYiXfB+KSxCpWUvhGDelIsh2q7qpIg/Mun5rgC3NTbmma
 2i127i14HxbzdEzSuEQTbbFpBFZ1Amdf5cF+g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797616764; x=1798221564;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=4rdx92HtW61vMFFKPTKJOgnzoiiwIBtydfp/ARPgumc=;
 b=mGjde5eqB1crN6LjVnlEcT936PoBw9+mKJaNgHPn4kED8gQOJCF7FRrgDBZncWZjQq
 HG5oPrzW/OnOn45F5Oa5lI+uMv8WupgENJZc4qMkOKbRnHEROwPnvQPXcSkIXgPNWG2b
 8r7ujdK1L9bPZggACamREaD3d58IvdjF4l5E0j/n4nNLoF0anKaL6IHIvrpgfsYw+gRT
 BC6O0XKl29JF63q3X63ZOMQBT+F7ER1gv3gYVOrZSth74Og7p8T7Z+oUGjUIiB7EOW74
 f+HqjmFlMudbNF1Sn5sofJQN9PMOAkV0kXFeAjsAoErbTyTwDd2fvOnF5IEQDZUVgyCy
 3C7g==
X-Forwarded-Encrypted: i=1;
 AL+hErG0JV78eYkD/HN84aIk38FsIaKUSyCtG20J8pgTq41FiidwTuxhm19autyH8s39rq5pf9baGG8=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uG5LzGWtFKMbNi2iTkWjt+sEhcvQz6ofuRzfMZ1lsN/ui1osNwO
 nGzajTzOupszmYBI7Zw/Q9oqVDoRy+nR8ASlJIJJNzKwNj7nozGABlKjYkKq69MXqqQ=
X-Gm-Gg: AZFdTZcPwEMKhe6hvy+mWwIynYlugE85cNpdV7S2f5hUswZhYVuuaAbg+P7T5Y9teQM
 47yfmbkZChowRVaplp3o8dhZlPWkTBChtovWWdPyboYfnEggN8xLxpEoOMIY6FzXzG+se3I20mU
 X+ffa7ObCtlDrD7+aeksZ8gJtwjPkhpH90/NKbQttHcXmyIsfF+39dsqumOJ7zA1Hy3NLjGSS2b
 gxk0jNW+V6dKbgEFkOlvehaQn/mRDbdR+v0RPXwqKhWivkp9YaYRqbXReB8mpQ897x48grP3x4+
 RZxs03XF0Slxj4O2MXXcYVzlf0RRBe4em/VUhWC5oBOG16R4ftUp3Dsjxxpigqej1xZ0VaKu1K1
 9pjg1Uwxqr61z7kUJrejfrK6Gj4BHi3w7HG/IoIoggGd8rdrJ1b9iu+xuNkdkM0clayKYyVYjsf
 5TWq0mw/8+2oL86UHdULxdzrnNlLBu/0REpiLmmw/1lUETeWhEVZNWbFH23qeIH/LrE01+mtLYN
 h3KAshm6Z/FXOWXB7TSaa1kkVm6/Z71LTpj3dt57N+NcqQm7TSM4XlimFfB0UJuu+WhpJ9XD9eP
 DhbWH0d3XP2zuuYf5F8HmjAo33jyzhPL5yCzKL281BKeqsMCmUn75chbGwWRk9d/npxBER+DMuJ
 XZR0tObUroUQRmzW/Ufdbw9dBLA0V/o1YyQkA/bfR1ERx4Mp6U3icl7nG3B5iFh1mQPg+4Srdb5
 nL67zmUTxOWz/aehScZGRp0ByK7LQM/m7um011xqq/RRzReq9RCULT
X-Received: by 2002:a05:6809:2751:20b0:4d6:9133:cff3 with SMTP id
 5614622812f47-584cb219b14mr315501b6e.26.1797616764672; 
 Fri, 18 Dec 2026 09:59:24 -0800 (PST)
Received: from bill-the-cat (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-58043a1193csm9763517b6e.2.2026.12.18.09.59.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 09:59:24 -0800 (PST)
Date: Fri, 18 Dec 2026 11:59:20 -0600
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
Subject: Re: [PATCH 08/16] serial: add a driver for the DSP Group DVF99 UART
Message-ID: <20261218175920.GR3263933@bill-the-cat>
References: <20261218132859.1113365-1-john@phrozen.org>
 <20261218132859.1113365-9-john@phrozen.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
 protocol="application/pgp-signature"; boundary="yt9IuY1UAvPd9N++"
Content-Disposition: inline
In-Reply-To: <20261218132859.1113365-9-john@phrozen.org>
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


--yt9IuY1UAvPd9N++
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 02:28:51PM +0100, John Crispin wrote:

> Add a driver for the UART of the DSP Group DVF99. The UART has a
> 128 byte FIFO in each direction and a baud rate divider with a
> fraction of four bits.
>=20
> U-Boot proper uses the driver model variant. The SPL must fit in
> 16 KiB and has no driver model, so the driver also holds a minimal
> serial device for that case, in the way serial_meson does. It takes
> the base address and the clock rate from the mach header.
>=20
> Signed-off-by: John Crispin <john@phrozen.org>
[snip]
> diff --git a/drivers/serial/serial_dspg.c b/drivers/serial/serial_dspg.c
> new file mode 100644
> index 00000000000..181319dd755
> --- /dev/null
> +++ b/drivers/serial/serial_dspg.c
> @@ -0,0 +1,252 @@
> +// SPDX-License-Identifier: GPL-2.0+
> +/*
> + * Copyright (C) 2026 John Crispin <john@phrozen.org>
> + */
> +
> +#include <clk.h>
> +#include <dm.h>
> +#include <errno.h>
> +#include <serial.h>
> +#include <asm/io.h>
> +#include <linux/bitops.h>
> +#include <linux/err.h>
> +#include <linux/kernel.h>
> +#if !CONFIG_IS_ENABLED(DM_SERIAL)
> +#include <mach/hardware.h>
> +#include <mach/spl.h>
> +#endif

Since the driver depends on DM_SERIAL to be enabled, we should write the
driver with that in mind.

--=20
Tom

--yt9IuY1UAvPd9N++
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iHUEABYKAB0WIQTzzqh0PWDgGS+bTHor4qD1Cr/kCgUCayV0eAAKCRAr4qD1Cr/k
CplKAQCwgfq9z1rWEhmscO2E/lAtTN3e4/fUdsUbHq0F7CR4dQEAlStayMIHV4OZ
JxJgCziJg9zr2TxM8KCdY/HkTMuVAgc=
=KYpG
-----END PGP SIGNATURE-----

--yt9IuY1UAvPd9N++--
