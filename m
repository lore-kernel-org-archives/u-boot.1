Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10906606A322
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 00:09:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=MZI2a/oA;
	dkim=pass (2048-bit key, unprotected) header.d=tenstorrent.com header.i=@tenstorrent.com header.a=rsa-sha256 header.s=google header.b=XKWxD9yL
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 95435865BD;
	Fri,  4 Dec 2026 00:09:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id JBk8sDWfTkEM; Fri,  4 Dec 2026 00:09:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 913248632D
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796342980;
	b=qg8GJzcgjG7KeYAO3KR7+yKlGIoCiky/2syq6j7jx5gI6aWpzuivG5QAMU4E8nWj0QIA
	 /5rhw3kzDCq22v7QI7qN8wEEN1my39uNpUyNB4vwrMWwXt27esSEpJw/FMvy747O9kB64
	 AJC6aVfEYfZfbf2ch7APO8d0mSGDiL1XgFpIXpRjQAjiUbNFCHKHKn90oJL3ET5OSev5/
	 sM+3smSHvb+dtBxbcj8JR2c7wR3AAIvelF3BUJIjiz7/cUWJ8Lx3VwpB5Jy529IQ6exQQ
	 Vz1yealn/KPwioJwosuDBWD1+WhhEA9rIZnYF8OwUvtsbOexxiJKIChUdngMdKGlj+w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796342980;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=xZSj97+mOerCUZ3lqpPbZT4WyLadGCCLogkgBtmS58I=;
	b=Fn+dpw/lHWRUnTLcJTCTAVW70CZAP2uporHT3AG8LDjaynpp8A2k4j7eVadnTr61MP/N
	 QnOYTYGZTzp4nJouURkFE5H7o+aaFDNjwWhpuL9nT0zNds36Oa31W7Bmu0/v1t5qHBRmU
	 TP6ezrR/p1jV0qgM5Zp+Gznicyjp3/b8e36S9R8Dj/pONxKmia573MIyeoIhaKoNdtidu
	 zSIADsUS0B08EQ8ptpow6EU1veY1JJcJINYA0YZIuHEy5u1Iig9yZCZ1cnqhFybJxQnu8
	 XvjcWoGM3rCoObXElLjiyEkgac3KiONT2kSEb/Gx6yMkLKPbO6+B9CBczdJncaUmenw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796342980;
	bh=xZSj97+mOerCUZ3lqpPbZT4WyLadGCCLogkgBtmS58I=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=MZI2a/oAxwucY6SCEDNwUhYl8ZikGaTzR+7Ntg/rK2NeKzM57ynvOBIKajLne1jrb
	 1LirkhYeOYLAUuGDpQZD3f3M+9RC2YJhe/XqLoHAywMPE/aL63fH5kIK/7IICaiSiE
	 aCZAwq9A83HZoe3l/mqJmYPU9/fvD7g6XKKn7Sss2sLGo0AzEPIszEIeY+jFYgOjBm
	 hrXZaaUTPqTsUoyms0CfxyUu7KcRiAyyAAwdOMpKDkeEzlQLNB6NViyJs0OISUR698
	 CxgE9XiCXLjDkYnZfMg1JZoUy3eAQTBE5zq9UvlrLyZfGKPZSK8jOLVR6CMLP5sce7
	 LfAjmnl20RY4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 913248632D;
	Fri,  4 Dec 2026 00:09:40 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C64D4E0
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:09:38 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id B888140D29
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:09:38 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2yg4AAia3NNO for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 00:09:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 57DE740AF6
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1131"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1131; helo=mail-yw1-x1131.google.com;
 envelope-from=asrinivasan@tenstorrent.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=oss.tenstorrent.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=tenstorrent.com header.i=@tenstorrent.com
 header.a=rsa-sha256 header.s=google header.b=XKWxD9yL
Received: from mail-yw1-x1131.google.com (mail-yw1-x1131.google.com
 [IPv6:2607:f8b0:4864:20::1131])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 57DE740AF6
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 00:09:36 +0000 (UTC)
Received: by mail-yw1-x1131.google.com with SMTP id
 00721157ae682-8b4cd576f2aso3244607b3.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 16:09:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=tenstorrent.com; s=google; t=1796342976; x=1796947776;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=xZSj97+mOerCUZ3lqpPbZT4WyLadGCCLogkgBtmS58I=;
 b=XKWxD9yL/QQacPIQWC9RgQPGeXyPfbJaWLaU+gPd77Cv5+K01I9Cl6b+Ax8tvDlZzZ
 1wxM6xuEK30qq8+U+DaOyYAq4pSkJ7wZ4Sxp4rWh65VeGhh6aECd3FNSNvMveF1voc5O
 6HaH5IxurTDCZ18qsGkJ8gQ0d8+anuo37tQoZeTrcZmxv093s5a4fuzSy7lpi/fAHD7F
 xsZemiKPpojMXvIEzUmUFEnhBJjLYpGIWqQ6jUaD57OAvLKwFDIxXkeBdXmH7pLUx/yD
 q2ufzgKTr7DHyGO2qA24wTyJF3nV+dAGtaFdcK5492Ur8jo0MSk2XuM6qqfYfadGmyFA
 kVRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796342976; x=1796947776;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=xZSj97+mOerCUZ3lqpPbZT4WyLadGCCLogkgBtmS58I=;
 b=cbKXVOoj3+eR3tvJ5BXcM1dDzJwhyhZs8dsKeh2mBqKNrMLpyOVl6TOFwEhB1HH3g9
 E2u8oNuHow+1hkkWBKPX6+be7my7ARxgW+2uvtaLsca0WUSaY9qooIWtFE0FvwUFhYEc
 S1e0wMM0/g+4nJ7zuzZQR1Rno0hT26+DczkHPZkEceQAr3I5SrbBWhSOmrdYUiC/c5JP
 1HyMhPOoALa2hWaWZEK03ZQQY2UTvbb2jePa9IDGEvr14aAJBHSIo9es+7AkCfHOmgs1
 L0hEGGffJ4MXfkJMNeKfRdZkwGqOo80PbND5Tz00eFh3mzEp4nb2obEti5e34r0e2Ijb
 1Y8g==
X-Forwarded-Encrypted: i=1;
 AL+hErGsb+IUGDsjflWHyMBm67vKWfmPtIkqPmmMBMjVCwQVrNK/WI+stWC5q54pjaTd9BgoMtvBcwg=@lists.u-boot-project.org
X-Gm-Message-State: APuU4Z9+1lYvb1U+pE+dxw9ez9bqppax+PTYMJQAbw+Wu32YJX8xAWXe
 GnkhvO+XA2yFWC7qEBcS9sZRzOoCmw2t8avrGdpBC0LSBtN1lTCALAvLy3Z1qm/p7WY=
X-Gm-Gg: AZFdTZeWwcHXPEE+WV36h8ixvrmaA6+nqX+OaGd+GFjKPBkRnMJIKAU22ZnOMHUEiQo
 uL8SMEoE9IPkmFtxx7NRX3AkOfXS8aytC3hiRiNzpVIwMdquk3HLQQtGBSbZXrLPpxB8HpWhU8x
 7zk4RSCbWiQJ186p6I+kY03FTFoLos9N6p16q5+7J72nHf/FUhg3AjRIzeM9yVG4mSkMv4gwiPU
 frkugjlHyJPOTmWMfZUcHAnWIN1K6eaXtscX8xYOvpIVngRYmWtaCMeKLEweED/HZE71tWZldLf
 Zgo8k1wvR9WDf8ZH+VJ9EonjBRCZGvTA+xH6UMex5yR1qCqs2Bd25enRst7TTadvz5ok4nGCTtz
 NVsxdgkrKsgaOXiaaZ5tGMGeYShuRDxhWSG1hW8uf9vWP5Ycb4mnNTYuPQpTAVuI+YJusjN+o3V
 uwYJd8ruYofSuHvF6SvbtYhI8RnqtEYwbHOQSsRn9Mwx+dKKDNPU53eZLfwuw0imZyU/6ItY7N7
 MlMN29DQw0n22qUBepii1zwBXeBYfJnSjqGu2YtB6AmdQNLqYgl+cHyYghbn7vutSlN3ohUrVep
 ct5rnmWIlDKsRWY66lzvw0xjudc+CLw+Bhj6GOWeFwEUXY7YW1KucrAZSx/E9wtWXdprJxU=
X-Received: by 2002:a05:690c:601:b0:8b4:c1ef:a7a6 with SMTP id
 00721157ae682-8b660637ff8mr2922847b3.12.1796342975576; 
 Thu, 03 Dec 2026 16:09:35 -0800 (PST)
Received: from toolbox ([2600:1700:220:59e0:593:6612:af4f:386d])
 by smtp.gmail.com with ESMTPSA id
 00721157ae682-8b66086625dsm2707237b3.14.2026.12.03.16.09.34
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 16:09:35 -0800 (PST)
Date: Thu, 3 Dec 2026 18:09:19 -0600
From: Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
To: Guillaume La Roque <glaroque@baylibre.com>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, u-boot@lists.u-boot-project.org, 
 Yao Zi <me@ziyao.cc>, Hung-Chun Tseng <alan.tseng.cs@gmail.com>, 
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>,
 Yixun Lan <dlan@kernel.org>, 
 Udit Kumar <u-kumar1@ti.com>, Bin Liu <b-liu@ti.com>,
 Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, E Shattow <e@freeshell.de>,
 Eric Chung <eric.chung@riscstar.com>
Subject: Re: [PATCH v2 2/5] riscv: spacemit: k3: Add SPL initialization support
Message-ID: <nt2rz7gn2nfds7diosawqmqscblmgehgcqya5ev5vugk7awy67@ffjwfdfawra6>
References: <20261203-k3-ddr-v2-0-44ee34164537@pigmoral.tech>
 <20261203-k3-ddr-v2-2-44ee34164537@pigmoral.tech>
 <179632113397.1655575.325906576681536214.b4-review@b4>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179632113397.1655575.325906576681536214.b4-review@b4>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 07:05:33PM +0100, Guillaume La Roque wrote:
> On Thu, 03 Dec 2026 14:26:31 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> 
> Hi Junhui,
> 
> >
> > diff --git a/board/spacemit/k3/spl.c b/board/spacemit/k3/spl.c
> > new file mode 100644
> > index 000000000000..390ec9e73d77
> > --- /dev/null
> > +++ b/board/spacemit/k3/spl.c
> > @@ -0,0 +1,97 @@
> > [ ... skip 75 lines ... ]
> > +{
> > +	int ret;
> > +
> > +	ret = setup_ddr_plat();
> > +	if (ret) {
> > +		printf("DDR identification failed: %d\n", ret);
> 
> The cover letter changelog and the commit message of 1/5 say the
> driver falls back to MT62F1G32D2DS when the part number is missing or
> unsupported, but the code only does it for an unsupported one. When
> the EEPROM has no part number entry, read_ddr_part_number() returns
> -ENOENT, spl_board_init_f() returns the error here and SPL panics
> before the driver is probed. Either this error path or the description
> should be updated.

Also to add, if read_tlvinfo_tlv_eeprom() fails, the error it returns is
passed along directly and the DDR initializaiton failed message is
printed.

I was testing this series out on the spacemit-k3 QEMU machine [1] that
doesn't have I2C implemented yet and it fails like this:

qemu-system-riscv64: Failed to get sd
qemu-system-riscv64: Booting from SD failed, trying NOR

<debug_uart>
clk_register: failed to get external_clk device (parent of espi_sclk)

U-Boot SPL 2027.01-rc2-00190-gf895ace2d7f9 (Dec 03 2026 - 23:50:29 +0000)
DDR identification failed: -19
spl_board_init_f() failed: -19

resetting ...
reset not supported yet
### ERROR ### Please RESET the board ###

[1] https://lore.kernel.org/qemu-riscv/20261129-spacemit_k3-v2-0-462c078463e9@oss.tenstorrent.com/

> 
> Thanks,
> Guillaume
> 
> -- 
> Guillaume La Roque <glaroque@baylibre.com>
