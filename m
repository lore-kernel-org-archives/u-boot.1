Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C58BC606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 09:04:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=d05cIuwb;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech header.a=rsa-sha256 header.s=zmail header.b=nfoIIN9o
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95EC7847E1;
	Fri,  4 Dec 2026 09:04:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vlBblMURvuT3; Fri,  4 Dec 2026 09:04:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B00AF850F1
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796375072;
	b=CekaaRg8JTGWrTLHXEWmuFTCiakhNEasuTUSn9/aKAh2hPWttsXTSVUS2zCYCkdbWHf1
	 83zo3UuOBszjljP9CwGNu8biUh04GMQpsVaaXBGtDL3GnwCq4pBxyDHRcf+en9sbQ/P5L
	 HuwZ+pDWdOdBc298oErHbS1Fsq92nS8PmoAVKlgMf4hV1aUYPTVT7PqgMZ+bzaQeW9yml
	 0cGTrimQBlPSuNkD3qgfWOu16TUyc+xZ0sY8h/mpj9pOoeSHCqx2nYXJOwUE9/OKzDxrS
	 wdVHL3Kh/c7cZzqXdIWlFad6mXDW0dlpYM+KsUuuzooap1BtBRV6PRH3LoImx7bD8Xw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796375072;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:X-Mailer:References:
	 In-Reply-To:X-ZohoMailClient:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=01gztLCD96aM0W1e9HaWJOTi8SPpodAaGyoCzcOf0d0=;
	b=F52LHVMleGNzg6d0/xylJm2Jhu2Yvx8yZ3OuVL/GqqnsGURCZNcrqtloZDLSgL+v6m9c
	 zxSddl5i62fF9ZbFfJmTMlSyLlXjPN1EUvlDPdL8gc1pwzP3hczL1SwaKm1RR+n1vID9c
	 mxsDoEU1W+vTvLYo0gtaXZecYtDcf13U+QQzFjSGpjtBpPFcUCpSu+ejT8Yku7p3F8nZv
	 DOap3Z+k1MsTZWiMhzCKnk0q4cAsVqXMr6nu/pAQJzN42RT3uO9ZdyIVU3qWuWpYq1eV2
	 IQPUVrle9PK7cS21TD5c6F3ODgoE7qKmCU9/IP80MLQGWnbqchqYWtJICeGJQnv5NuA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796375072;
	bh=01gztLCD96aM0W1e9HaWJOTi8SPpodAaGyoCzcOf0d0=;
	h=Date:Cc:Subject:From:To:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=d05cIuwb8FV9bYJY0XuUW/AUsKooSKL27hnVs0UnV7Re6LchYNVt6FqwkPAVl6keA
	 QO4X1hC67+akFvTKf1wrbBStyUFgJtnsF4yK2+Y41zHA2q6QwKMDrpOTJ7sEUgfZTq
	 ybP3K7y5/U45Zwt6ZwX2iqRtl1VSARltMt6tZ/DZBo38HIOPHB1CtQVDEkXeLTs1JR
	 tMeiCct43iNOBdWXEOg+zbvuGMepjVvOv6mhOR57Tk08a9d8uT0oqgKxfcYJS117Zo
	 +9LOSMxAf5s30Zo0O6HNsDdGLmAyKclWWTouLYZySK9Sbik5kaFLKfDt/i76I/lIR9
	 Z68eAZ6oEn//g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B00AF850F1;
	Fri,  4 Dec 2026 09:04:32 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EF6833E
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:04:30 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 70C1340929
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:04:30 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aMm6nuzRlmN7 for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 09:04:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 80FA6408F9
Authentication-Results: smtp4.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip=165.173.182.15
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=165.173.182.15;
 helo=sender5-op-o15.zoho.com; envelope-from=junhui.liu@pigmoral.tech;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=none (p=none dis=none) header.from=pigmoral.tech
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (1024-bit key) header.d=pigmoral.tech header.i=@pigmoral.tech
 header.a=rsa-sha256 header.s=zmail header.b=nfoIIN9o
Received: from sender5-op-o15.zoho.com (sender5-op-o15.zoho.com
 [165.173.182.15])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 80FA6408F9
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 09:04:28 +0000 (UTC)
DKIM-Signature: a=rsa-sha256;
 b=nfoIIN9o8FacKcvMpZJNyDWNfq0qgm4M/E0S3dxTzQyxL1qhT40nP9S7IEdQag0bxx2B6SDyA9EYQOePd7tJHqmXYP5xr/WTl2sDlyPEgynIKLdqZ1NAcVRbgtAADCr0HTxBSk6I/0nNTpQqvaFMuL5l1lERQwQDNBHxOq7S+/4=;
 c=relaxed/relaxed; s=zmail; d=pigmoral.tech; v=1;
 bh=01gztLCD96aM0W1e9HaWJOTi8SPpodAaGyoCzcOf0d0=;
 h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796375040227604.1259026557341;
 Fri, 4 Dec 2026 01:04:00 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Fri, 04 Dec 2026 17:03:50 +0800
Message-Id: <DNBTSWKTZEUU.3GLO9A06DDC7K@pigmoral.tech>
Cc: "Junhui Liu" <junhui.liu@pigmoral.tech>,
 <u-boot@lists.u-boot-project.org>, "Yao Zi" <me@ziyao.cc>, "Hung-Chun
 Tseng" <alan.tseng.cs@gmail.com>, <u-boot-spacemit@groups.io>, "Tom Rini"
 <trini@konsulko.com>, "Yixun Lan" <dlan@kernel.org>, "Udit Kumar"
 <u-kumar1@ti.com>, "Bin Liu" <b-liu@ti.com>, "Tim Ouyang"
 <tim609@andestech.com>, "Leo Liang" <leo.liang@sifive.com>, "E Shattow"
 <e@freeshell.de>, "Eric Chung" <eric.chung@riscstar.com>
Subject: Re: [PATCH v2 2/5] riscv: spacemit: k3: Add SPL initialization support
From: "Junhui Liu" <junhui.liu@pigmoral.tech>
To: "Anirudh Srinivasan" <asrinivasan@oss.tenstorrent.com>, "Guillaume La
 Roque" <glaroque@baylibre.com>
X-Mailer: aerc 0.22.0
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
 <20261203-k3-ddr-v2-2-44ee34164537@pigmoral.tech>
 <179632113397.1655575.325906576681536214.b4-review@b4>
 <nt2rz7gn2nfds7diosawqmqscblmgehgcqya5ev5vugk7awy67@ffjwfdfawra6>
In-Reply-To: <nt2rz7gn2nfds7diosawqmqscblmgehgcqya5ev5vugk7awy67@ffjwfdfawra6>
X-ZohoMailClient: External
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-9.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Anirudh,

On Fri Dec 4, 2026 at 8:09 AM CST, Anirudh Srinivasan wrote:
> On Thu, Dec 03, 2026 at 07:05:33PM +0100, Guillaume La Roque wrote:
>> On Thu, 03 Dec 2026 14:26:31 +0800, Junhui Liu <junhui.liu@pigmoral.tech=
> wrote:
>>=20
>> Hi Junhui,
>>=20
>> >
>> > diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
>> > new file mode 100644
>> > index 000000000000..390ec9e73d77
>> > --- /dev/null
>> > +++ b/board/spacemit/k3/spl.c
>> > @@ -0,0 +1,97 @@
>> > [ ... skip 75 lines ... ]
>> > +{
>> > +	int ret;
>> > +
>> > +	ret =3D setup_ddr_plat();
>> > +	if (ret) {
>> > +		printf("DDR identification failed: %d\n", ret);
>>=20
>> The cover letter changelog and the commit message of 1/5 say the
>> driver falls back to MT62F1G32D2DS when the part number is missing or
>> unsupported, but the code only does it for an unsupported one. When
>> the EEPROM has no part number entry, read_ddr_part_number() returns
>> -ENOENT, spl_board_init_f() returns the error here and SPL panics
>> before the driver is probed. Either this error path or the description
>> should be updated.
>
> Also to add, if read_tlvinfo_tlv_eeprom() fails, the error it returns is
> passed along directly and the DDR initializaiton failed message is
> printed.
>
> I was testing this series out on the spacemit-k3 QEMU machine [1] that
> doesn't have I2C implemented yet and it fails like this:
>
> qemu-system-riscv64: Failed to get sd
> qemu-system-riscv64: Booting from SD failed, trying NOR
>
> <debug_uart>
> clk_register: failed to get external_clk device (parent of espi_sclk)
>
> U-Boot SPL 2027.01-rc2-00190-gf895ace2d7f9 (Dec 03 2026 - 23:50:29 +0000)
> DDR identification failed: -19
> spl_board_init_f() failed: -19
>
> resetting ...
> reset not supported yet
> ### ERROR ### Please RESET the board ###
>
> [1] https://lore.kernel.org/qemu-riscv/20261129-spacemit_k3-v2-0-462c0784=
63e9@oss.tenstorrent.com/

Thanks for your work and for testing this series. I'll also test on this
platform during further development.

>
>>=20
>> Thanks,
>> Guillaume
>>=20
>> --=20
>> Guillaume La Roque <glaroque@baylibre.com>

--=20
Best regards,
Junhui Liu

