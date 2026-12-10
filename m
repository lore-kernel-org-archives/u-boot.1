Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1FFB606A32E
	for <u-boot@archiver.kernel.org>; Thu, 10 Dec 2026 09:02:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=XjxxZMDO;
	dkim=pass (2048-bit key, unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=DG6lf4nD
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 814F080B7D;
	Thu, 10 Dec 2026 09:02:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zuPJSVZG9PZh; Thu, 10 Dec 2026 09:02:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9531680C09
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796893364;
	b=T0YQr+Xdw1iX6pplCKN77iZfP+N15vrydEDA/DRRrHGtUt8YgHChth0Km7t07lkh0/ky
	 y+4MxWsWok1e+T8bVngpAQnzD7KWz9fZ3KBCN4gCfbp2YHKPJaLh5DVqyOgUUERZttpeS
	 OCdIh7cGUPZr5GOx3SnE+u3HaT6jLYGnQAL8bR7grAzPGe4xxuo899ho0DaoPNXjhxBjX
	 lcHwEGE0bAFO1uM5kFh44LyF5xOx+awgb/2SY//FrmQi0DoK2Fpus8sbNaPxRaMdp0nk9
	 McpWPRhh0XvN+UCgBzmI3ljKT5FixwlaRZaoEgRugHNcwBau67wAl8p6H4waSju+8Dw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796893364;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=uWE0CufiivKmeeFjZcby9/5TKDG58mYVm/abxKE0+fA=;
	b=P+36kwYA3u+ypaNlpLZy9InJct6+w6R5bLBIZeeS23zLZZdsr4eyaYa1zVVrMbHqeYve
	 nexFrLrK5v8Zr5c+ZIFrAGi0dZABnPTPnHz71jaWc0QCbrvjnKQ3CFnnRxlQCl7OYJFFp
	 5SJ+tiBZQFy2A4r3I6CYDzwUWo8Q/iGmVuRt2kIoL5vvxsqZ3urORnROwbpTyssm+zkZq
	 sjJPRPXgvyMGsdUnode8owCHPZwO/FXneuT5LrWlkPEVwXqBSX1TGCoA8qb6VD/vfu79F
	 H0P6W+uQ+UjY91Gu3rXvyG2SUUvUg6QoTIJheTEd/oKXY2OGx3vUgU6M9YzSU3yi9mw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796893364;
	bh=uWE0CufiivKmeeFjZcby9/5TKDG58mYVm/abxKE0+fA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=XjxxZMDOOJJpGK5PSkhhmTD0AxZQyH5/n1XqcGglBJ9iJ4VHJ2hAVrFwCEKa/v8TZ
	 n/EhiqZirwLeUWHHmrB+uEHNemDlCaUa5j4trOkHTafVAhh9Gqfe6DHSs0jhWiFbBk
	 YmkC6PNiGu52aaAamsvAqauWTprECNs/+EfO4WqYCxg/WfzIywgwP14+G4HXoyYtTJ
	 BC7qjsQ9MS/KNnBiqnLfZ9uhYxGP17rcfBs/eoNlQxmte+40ThaqGISh0eIgj0Bcc8
	 4xqJ9pljsUzNxzQGLfnnDxQJEOOZqJwFX9Dowy1Nl/FF/pYL153/Ah78Vz/Vf/0IUT
	 Cm66O0TF2wqAA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9531680C09;
	Thu, 10 Dec 2026 09:02:44 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F42F762
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:02:43 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 651C440A99
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:02:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id aUcJlgSZ0pZs for <u-boot@lists.u-boot-project.org>;
 Thu, 10 Dec 2026 09:02:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org EF50340536
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::102e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::102e; helo=mail-pj1-x102e.google.com;
 envelope-from=leo.liang@sifive.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256
 header.s=google header.b=DG6lf4nD
Received: from mail-pj1-x102e.google.com (mail-pj1-x102e.google.com
 [IPv6:2607:f8b0:4864:20::102e])
 by smtp4.osuosl.org (Postfix) with ESMTPS id EF50340536
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 09:02:41 +0000 (UTC)
Received: by mail-pj1-x102e.google.com with SMTP id
 98e67ed59e1d1-3b402824d07so1266609a91.1
 for <u-boot@lists.u-boot-project.org>; Thu, 10 Dec 2026 01:02:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=sifive.com; s=google; t=1796893361; x=1797498161;
 darn=lists.u-boot-project.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=uWE0CufiivKmeeFjZcby9/5TKDG58mYVm/abxKE0+fA=;
 b=DG6lf4nD9gj0vSXWTuriki/kmcbA5Trec4IcOMedAnJUKPDJc0tDWsKzionn/aq9GJ
 O6B4OdNwu9AznLTI1mSFEu4qPMW/TnuZwrnVqDvzXvki1jcrYp/ZKZxNR/eVWY0UCm4X
 UM1q63ZvgnfApWGgpkv3LEXmOsIRRsCPXMnrYRcBTQ7YTofgJpim1LlzhQEgXqenke/P
 XeCKT/lZrsgmqoEcU7S49U1JELE6B5xNq5N8eOzbqnxqkLL5R2UhAuh/MOkSU/OVwTlE
 qTJr606aQ5miZqVSvRCp6Z1r8wS+cVlNQm+IrJm33dxO9mXxxfSA0Y8H/aLT1f5737th
 PRdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796893361; x=1797498161;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uWE0CufiivKmeeFjZcby9/5TKDG58mYVm/abxKE0+fA=;
 b=iI/ByHBkRkJ8i9fYYupSBxwfuKPmaHZrNRjyA5PcfLuQsbGSLtkBg2DJat2wfd55E/
 But/4sX8MJ9Yw5ODYx722Exs1gX37cZQWn2Gh/o3oAXZMHf99lZ6EnFl7GsN8LEyo88a
 jidwYjHZd9St5jHOI2BitU0i/Z7RDbhCt/XYfymg8UNZ+iyLXfwYhS93qZK25lLNr8Pp
 nhgd72wHOkhWLyyv0MFMyqMF/6BgYX1I8/7JsSrRIKZEgcDbOc2kw6Is5Wx2ITc0Uo4k
 uyogv6IcJ8kR/zRGnDLFCWZbBoRntcGgIgKPyTirqtR2OGgbrUxEG/UEr86dp8NYDQwQ
 0qCw==
X-Gm-Message-State: AB4q+uHO99GD/Il78B6yOJfpbhgFeXhj56ak1jGidVU6v7qHdAvlWu7I
 P2GUJz9/B+n7E1Rk42x8lWVXwHVL8bR7bPt3KgAhKRpdTV3v7r1MgJAoIH9qR+qSXaY=
X-Gm-Gg: AZFdTZfq/iqfRj8YJ9dDoF/nkW6O8uN+gZrezikrofMCSXluym0ovtLsrTPFyQHOH8n
 nBXBmAGia+coSqGlWn0WR3MAtEz3qfz9ZG6NDDf1W2jYd9CkGl3x+WkIa5/76ALh6gF2FbQEeln
 Y0Qy4D9dd574GK6iv93vouq+eH6low4pTS524/s3sTy65KTxFadiJdiEB6hu0WJaYwskEE8YG0a
 /myg47NFX7j+2bim8wDzLZXrQ4vS9EH0vsbV2tC+Zs0Bnk29AIf0ApUSuYcT28dNlNus/s4+B2i
 qEV4yvT3dWD7mv5L2Pb/aLYZgzly7bJfGH4C7OatByluWs9R9FlKIyUJJ/JN0hh4NsW6GTlMpgJ
 8k+po2znfu4zrWlsoHXhYPq4BGZlqm4wPsykvxuybtAq7lVaWQXuQlWKp42tbFZEbJXm/aGkjkm
 6U6fc5X0EblSihtzi8a8DMbOreT8Y6y2+SrFE87uAjfCSXzg/1EXQHMuHgCHFSg4LLCNMMdPfhB
 YtW9fj/GSBrH0xnpT1ZtXje66toXwb449FMX/RS5fSAPs+SBB2Gp74TkeWE1Cwy9kaMFsS5DyRF
 uPG4iNXTXJhyE04UUs+2ekiz8rIY/u9xyYsW4xTVO3rLTOYaaB4i6VCzsPM2JmwaAb4=
X-Received: by 2002:a17:90b:3890:b0:3a5:147a:3b63 with SMTP id
 98e67ed59e1d1-3b86f17bb1cmr5489425a91.8.1796893360728; 
 Thu, 10 Dec 2026 01:02:40 -0800 (PST)
Received: from lliang-1876.localdomain ([136.226.240.202])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89f99b243sm1469932a91.4.2026.12.10.01.02.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 01:02:40 -0800 (PST)
Date: Thu, 10 Dec 2026 17:02:35 +0800
From: Leo Liang <leo.liang@sifive.com>
To: Thomas Perrot <thomas.perrot@bootlin.com>
Cc: u-boot@lists.u-boot-project.org,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 Rick Chen <rick@andestech.com>, Leo <ycliang@andestech.com>,
 Tom Rini <trini@konsulko.com>, Yao Zi <me@ziyao.cc>,
 Conor Dooley <conor.dooley@microchip.com>,
 Jamie Gibbons <jamie.gibbons@microchip.com>
Subject: Re: [PATCH RESEND 0/3] riscv: Add support for the BeagleBoard.org
 BeagleV-Ahead
Message-ID: <axpqq19Y8YaByrK1@lliang-1876.localdomain>
References: <20261105-dev-tprrt-beaglev-ahead-spl-v1-0-ba7472d69ebf@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261105-dev-tprrt-beaglev-ahead-spl-v1-0-ba7472d69ebf@bootlin.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-21.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 05, 2026 at 03:05:55PM +0100, Thomas Perrot wrote:
> This series adds support for the BeagleBoard.org BeagleV-Ahead, a single
> board computer built around the T-Head TH1520 SoC (4x Xuantie C910) with
> 4 GB of LPDDR4X and 16 GB of eMMC.
> 
> Most of the work is already upstream: the TH1520 SoC support added for the
> Lichee Pi 4A (SPL, DDR controller, clock and pinctrl drivers, binman FIT
> generation) and the BeagleV-Ahead devicetree, which is available through
> OF_UPSTREAM. The board therefore only needs a small board directory, a
> U-Boot specific devicetree include and a defconfig.
> 
> The one missing piece is in the DDR controller driver, which only accepts
> the dual rank firmware and fails with -EINVAL on the BeagleV-Ahead. The
> first patch makes it program the rank configuration and the address map
> from the number of ranks described by the firmware.
> 
> As on the Lichee Pi 4A, u-boot-with-spl.bin contains the SPL, the DDR
> firmware, OpenSBI and U-Boot proper, and is loaded into SRAM through
> fastboot.
> 
> The BeagleV-Ahead has a single rank of LPDDR4X, so the DDR firmware has to
> be generated from lpddr4x-3733-singlerank.lua, which is already provided by
> https://github.com/ziyao233/th1520-firmware, instead of the dual rank
> configuration used by the Lichee Pi 4A. This is described in the
> documentation added by the third patch.
> 
> Testing: the series builds with the Bootlin riscv64 glibc toolchain
> (2026.08-1) together with OpenSBI v1.9, and produces a u-boot-with-spl.bin
> holding the SPL, the DDR firmware and the FIT image.
> 
> The image was loaded into SRAM through the BROM fastboot interface on a
> BeagleV-Ahead. Without the first patch the SPL stops with "failed to
> initialize DDR controller: -22". With it, the DDR is initialized with the
> single rank firmware, OpenSBI and U-Boot proper start, and the console
> reports "Model: BeagleV Ahead", "DRAM:  4 GiB", both MMC controllers and
> the Ethernet device. The Ethernet link, the eMMC and microSD accesses and
> writing U-Boot to the eMMC were not tested. The dual rank behavior is
> unchanged by the first patch, but I could not test it on a Lichee Pi 4A.
> 
> Signed-off-by: Thomas Perrot <thomas.perrot@bootlin.com>
> 
> >
> ---
> Thomas Perrot (3):
>       ram: thead: th1520: Add single rank support
>       board: beagle: Add BeagleV-Ahead board support
>       doc: board: beagle: Add BeagleV-Ahead documentation
> 
>  arch/riscv/Kconfig                              |   9 ++
>  arch/riscv/dts/th1520-beaglev-ahead-u-boot.dtsi |  32 +++++++
>  board/beagle/beaglev_ahead/Kconfig              |  43 +++++++++
>  board/beagle/beaglev_ahead/MAINTAINERS          |   8 ++
>  board/beagle/beaglev_ahead/Makefile             |   7 ++
>  board/beagle/beaglev_ahead/board.c              |  14 +++
>  board/beagle/beaglev_ahead/spl.c                |  51 +++++++++++
>  configs/beaglev_ahead_defconfig                 | 110 ++++++++++++++++++++++++
>  doc/board/beagle/beaglev_ahead.rst              | 102 ++++++++++++++++++++++
>  doc/board/beagle/index.rst                      |   9 ++
>  drivers/ram/thead/th1520_ddr.c                  |  13 ++-
>  include/configs/beaglev_ahead.h                 |  20 +++++
>  12 files changed, 415 insertions(+), 3 deletions(-)
> ---
> base-commit: ece349ade2973e220f524ce59e59711cc919263f
> change-id: 20261014-dev-tprrt-beaglev-ahead-spl-7dc2a4fc0a28
> 
> Best regards,

For the whole series,

Reviewed-by: Leo Yu-Chi Liang <leo.liang@sifive.com>
