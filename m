Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4732606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 13:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=YgCZGoyJ;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kif765I8
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 8EF846066B;
	Sat, 19 Dec 2026 13:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TyA9vbU09zOe; Sat, 19 Dec 2026 13:57:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org B6B8860667
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797688637;
	b=E5IousTDDruMmFlN/NRHkmKLVDHH3RI7P6WSmYWUqVIdjtsVMJYIYsrbwpKTz0vDDo9t
	 /r7dkwmdZsYBwVpsGFz/DhJssfWse7Q3WTiEsi+btqiZ/qH5tBZIClf8L49jg+HtBKlzx
	 P45sWT6PBvAwKq22WF8z4uz9FElKxhJkDTVTgu4Ay+o99UhgL7r2sOYTsCAOiE0UpmpoN
	 R67hLp28Dii6HOwp9eIGW74cBvcnUbOlEhFBHuBIx/bnGjMKRPJ7Homd2Tz6wQN4bJasG
	 8/MDoISkhahM2YwXuVuDJjO0+Q+v/N5iGgyfFLtCyAWLGriPzAKKi5EYI+v79unCThQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797688637;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=0r+AYBhIZCk0QmeCL3WGvAEeBc5Hb69VaLAPODMV95c=;
	b=Xe4p6R2PqMXee6FMUb3EqWJEdwakwrrRT4FP3tIj3tI2NI25thMW3N95OJOTtBXBaayn
	 lF36dzFbHIYaCTZAp89enxG6Kpa2zsTxIZkd3bbxAuFeM3i8w+6o+F+JQfJ4oLFPC8lnh
	 eYR+xzQeTlLLhedHwocitryczJo4V6a+jthP1balH8YHvTZpYgqN49XcqJiVf7sObs5kq
	 RJBpxeFQHYMwcPxEeQGitvoBp/FGh/4fKFd5AnoaFNa2NRn3frrGWlBpXl7qSywjHSuwM
	 AIAOjjirbykgG1NSdpFeOIqBNAmbf+DmyyMj4ScqkXdj6MR0dotyqk17SBghu7ClhrA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797688637;
	bh=0r+AYBhIZCk0QmeCL3WGvAEeBc5Hb69VaLAPODMV95c=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=YgCZGoyJ8alYh6+GKG5lCzeYHbruAR22XzUcwJfDEMqpUr49c9QIX6vMDcGCIB/Ch
	 8a1LBAvTNOwDFOY1oHQ5pxMpUCyY0b8cI3hF9EAo2mrI+NZhELP5W0gQAALDv8+iE0
	 QwvI6393cdjmMDpOhG4FBpF6trrM5m5bi8299E46a12A0NEjObjA6F9S+vJnKvhVfR
	 YUguTkMovZe43HU/H4MwTqh2PM4A6nU78jdqluw1dHYaqcpSROQaWxXZunBdtLv14W
	 URXIp5mEUPQpfjUWqAy/28tYmVJAO+Wy66012VTDUJE69rkPpQKzfkpeoxJLsEehwg
	 xfdxT6OScB7sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id B6B8860667;
	Sat, 19 Dec 2026 13:57:16 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id A6B46F3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 13:57:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 8C67F40C75
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 13:57:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id o5Nx_gEk9d6I for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 13:57:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7005F40C72
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=172.105.4.254
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.105.4.254;
 helo=tor.source.kernel.org; envelope-from=dlan@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=kif765I8
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7005F40C72
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 13:57:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 33C0D609ED;
 Sat, 19 Dec 2026 13:57:12 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CEA1F000D9;
 Sat, 19 Dec 2026 13:57:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797688631;
 bh=0r+AYBhIZCk0QmeCL3WGvAEeBc5Hb69VaLAPODMV95c=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To;
 b=kif765I8E4MbFdZ0Jp2a4UTFcIZs2vWMU+JbvzYSvBxcwZFTd+oAs1FxWJP7jAIxt
 ll8ty5nK4ArBy5Rzi6v3XA7aztQ/6vGZCBp8CMohj9O/tHM23SWnUx2LhXAiLDY3fu
 4wvxbhlt0iMQ13CVU9CDlKzWwwkHqjG9LyLZdcGMBNz/AgLsvzROy+ANI2mEE+Z5ef
 muN26wrmDwgIkxqEyT9TNZ3EGilfHGY9AHlxqOvjYlY8rbDwULKquL682/mxw8jrdj
 NSM+cCRLSC31neRftSkwNCBsB43O+6kHOw33Van8gSLu9jXRUQ+b6iQf/4Vdspd5L3
 BeOZfs3ZkGD6Q==
Date: Sat, 19 Dec 2026 13:57:08 +0000
From: Yixun Lan <dlan@kernel.org>
To: Thalles Campagnani <thallescampagnani@gmail.com>
Cc: u-boot@lists.u-boot-project.org, u-boot-spacemit@groups.io,
 Huan Zhou <pericycle.cc@gmail.com>, Eric Chung <eric.chung@riscstar.com>,
 Leo Liang <leo.liang@sifive.com>, Tom Rini <trini@konsulko.com>
Subject: Re: [RFC PATCH 0/3] ram: spacemit: add native open-source K1 DDR
 init driver
Message-ID: <20261219135708-GKB343682@kernel.org>
References: <20261121185739.531651-1-thallescampagnani@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261121185739.531651-1-thallescampagnani@gmail.com>
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Thalles Campagnani,

Can you rebase this series to 'next' branch?
Currently it can't be applied to latest, I think we
still need more tests for it..

On 15:57 Sat 21 Nov     , Thalles Campagnani wrote:
> This RFC series adds a clean-room, GPL-2.0-or-later LPDDR4/4X DDR
> controller and PHY initialization driver for the SpacemiT K1 SoC in
> U-Boot SPL, removing the requirement for the external proprietary
> ddr_fw.bin binary blob.
> 
I'm a little bit skeptical about the patches' stability or feature
complete, but agree it's a good step for full open source solution.

> Hardware documentation and clean-room specification:
>   https://github.com/NoBlobs/SpacemiT_K1_DDR
> 
> Summary of changes:
> - Patch 1/3 adds the native driver under drivers/ram/spacemit/
>   (CONFIG_SPL_SPACEMIT_K1_DDR): PLL1/PLL2 setup, MC/PHY Device_Init,
>   MR8 geometry/density detection (x8/x16), address map, hardware DFC
>   table, PI write-leveling/read-gate + independent memory-pattern Vref
>   and per-DQ eye centering, and automatic rate fallback
>   (2666->2400->1066, 2133/1333->1200->1066, 2400/1200->1066).
> - Patch 2/3 wires CONFIG_SPL_SPACEMIT_K1_DDR=y into spacemit_k1_defconfig
>   and board/spacemit/k1/spl.c, omitting the ddr_fw.bin binman blob by
>   default while keeping the legacy external blob path optional.
> - Patch 3/3 updates doc/board/spacemit/k1-spl.rst.
> 
> Testing:
> - Banana Pi BPI-F3 (8 GiB Samsung LPDDR4X, dual-rank x16) and
>   Banana Pi BPI-F3 (16 GiB Micron LPDDR4X, dual-rank x8) across
>   1066..2666 MT/s.
> - Native SPL built from this series (without DDR_FW_FILE) booted on the
>   16 GiB BPI-F3 via FDL (2400 MT/s, 16384 MB detected, "DDR is ready",
>   handed off to OpenSBI + U-Boot).
> - Linux 6.6.63 multi-core memory soak up to 8 GiB (4x2048 MiB) passed
>   with 0 errors.
> - LPDDR4 (non-X) and native single-rank x16 paths are enabled in code
>   but untested on silicon.
> 
> Questions for reviewers:
> 1. Should CONFIG_SPL_SPACEMIT_K1_DDR be called directly from
>    board/spacemit/k1/spl.c as in this RFC, or converted to a UCLASS_RAM
>    DM driver with a DT node?

> 2. Should the legacy external ddr_fw.bin path remain behind Kconfig
>    during transition, or be removed?
As comment above, I'd suggest to keep legacy solution, which means
making it co-exist with the open source solution for some time, ideally
they can be selected at compile time - probably still set legacy one
as default, but leave the choice to switch to open source version.

> 
> Thalles Campagnani (3):
>   ram: spacemit: add K1 DDR init native driver
>   riscv: spacemit: k1: use native SPL DDR driver instead of blob
>   doc: spacemit: update K1 build instructions for native DDR init
> 
>  arch/riscv/dts/k1-bananapi-f3-u-boot.dtsi |   2 +
>  arch/riscv/dts/k1-musepi-pro-u-boot.dtsi  |   2 +
>  board/spacemit/k1/MAINTAINERS             |   2 +
>  board/spacemit/k1/Makefile                |   2 +
>  board/spacemit/k1/spl.c                   |  46 +-
>  configs/spacemit_k1_defconfig             |   1 +
>  doc/board/spacemit/k1-spl.rst             |  49 +-
>  drivers/Makefile                          |   1 +
>  drivers/ram/Kconfig                       |   1 +
>  drivers/ram/Makefile                      |   1 +
>  drivers/ram/spacemit/Kconfig              |  10 +
>  drivers/ram/spacemit/Makefile             |  10 +
>  drivers/ram/spacemit/k1_ddr_boot.c        | 300 +++++++++++
should create a 'k1' directory under drivers/ram/spacemit/

>  drivers/ram/spacemit/k1_ddr_boot.h        | 116 ++++
>  drivers/ram/spacemit/k1_ddr_eye.c         | 438 +++++++++++++++
>  drivers/ram/spacemit/k1_ddr_eye.h         |  32 ++
>  drivers/ram/spacemit/k1_ddr_init.c        | 617 +++++++++++++++++++++
>  drivers/ram/spacemit/k1_ddr_init.h        |  62 +++
>  drivers/ram/spacemit/k1_ddr_spl.c         | 117 ++++
>  drivers/ram/spacemit/k1_ddr_tables.c      | 213 ++++++++
>  drivers/ram/spacemit/k1_ddr_tables.h      |  86 +++
>  drivers/ram/spacemit/k1_ddrt.c            | 627 ++++++++++++++++++++++
>  drivers/ram/spacemit/k1_ddrt.h            | 116 ++++
>  drivers/ram/spacemit/k1_ddrt_io.h         |  41 ++
>  drivers/ram/spacemit/k1_ddrt_priv.h       |  25 +
>  drivers/ram/spacemit/k1_ddrt_regs.h       | 277 ++++++++++
>  include/spacemit/k1_ddr.h                 |  22 +
>  27 files changed, 3179 insertions(+), 37 deletions(-)
>  create mode 100644 drivers/ram/spacemit/Kconfig
>  create mode 100644 drivers/ram/spacemit/Makefile
>  create mode 100644 drivers/ram/spacemit/k1_ddr_boot.c
>  create mode 100644 drivers/ram/spacemit/k1_ddr_boot.h
>  create mode 100644 drivers/ram/spacemit/k1_ddr_eye.c
>  create mode 100644 drivers/ram/spacemit/k1_ddr_eye.h
>  create mode 100644 drivers/ram/spacemit/k1_ddr_init.c
>  create mode 100644 drivers/ram/spacemit/k1_ddr_init.h
>  create mode 100644 drivers/ram/spacemit/k1_ddr_spl.c
>  create mode 100644 drivers/ram/spacemit/k1_ddr_tables.c
>  create mode 100644 drivers/ram/spacemit/k1_ddr_tables.h
>  create mode 100644 drivers/ram/spacemit/k1_ddrt.c
>  create mode 100644 drivers/ram/spacemit/k1_ddrt.h
>  create mode 100644 drivers/ram/spacemit/k1_ddrt_io.h
>  create mode 100644 drivers/ram/spacemit/k1_ddrt_priv.h
>  create mode 100644 drivers/ram/spacemit/k1_ddrt_regs.h
>  create mode 100644 include/spacemit/k1_ddr.h
> 
> -- 
> 2.56.1
> 

-- 
Yixun Lan (dlan)
