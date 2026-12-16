Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3EF4606A681
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 09:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=N+m232At;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=ZTrhZHFx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5753082064;
	Wed, 16 Dec 2026 09:05:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 3I839eEWJ0p9; Wed, 16 Dec 2026 09:05:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9105C8201E
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797411926;
	b=LCaKng+jZJh6fpYnBCCSwAqKax+sWsvqq6ywxLRpgzoGIbMumXzhACiXAyV0YZdG1Vgv
	 A4ekZcLAZ2kcKfckxgZitzApyR2bXbN74qCS4wkPsyahGxhrCxzniOOgu5y4BWs+eF/Sc
	 qMCyKoB8q1PPKs+CjuQdujFs12b4XhiIOp4Kvhd/hKFomvc9JqfhL/zMnM45TtCTdfH0/
	 +4gwm24KIAsK2ToZXicXoGQVqw0jwoIBIdnqEjGiaX2p1r808xwB8zAX5P1IUa0PExaQN
	 9mtWw/Qr4uVZQckpTkxoVBtKMeEjmf7QxLve0Z8slmSX9adf2uRXu2DnwkONHnUzXjQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797411926;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:Subject:
	 Content-Language:To:Cc:References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Last-TLS-Session-Version:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=i6rJkOWTnA9xgO9IWpeVzO0DuUS+hw0NUGcwENtHQSY=;
	b=TxSxjPPp3GCh3jJrjyQOuq4sI+WEaI5RDeaCNR3A4aBUrfQBNODJlTIyGl9v2uMQttTS
	 Yi11ydewSUEWaDCoccD3euDtQ0WQ05gJsWst7Ud4c01N6ouuM08czeRlJ2YGUxsUwBxWK
	 G/+N3Y1G7AIMMcotobeQxhaRCJnwnca8YOB+dd4k3a+GodprQFcvf6d+09pNGml4o8HKA
	 K/fwOS0dXEo0Hj9qQ1E0dEy7TN6RzVKloz5kbkKQn95AThWzIUDq55oHPlmu8hZsIM+w2
	 /i8M9uOUWxYXUuOGd41lSiXEQ8iIovwIElq+isPMlWSvyxRvY3o8mik/q1dKXnX2SAg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=nabladev.com;
	dkim=pass header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=ZTrhZHFx;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797411926;
	bh=i6rJkOWTnA9xgO9IWpeVzO0DuUS+hw0NUGcwENtHQSY=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=N+m232AttlrmmelRsr3MFUVFW2/i5fvUADXhRZ2R/VryKfi8noT4KfcpIkLinXRE4
	 1HzO02uoAtxUFpUecNoelWtfxmrkp0b78XTOp6UK3czoiTLjE8ZMylmKInM5A+3do4
	 Sd3inVOlqh+4igPRtioPTdViECEUTiHSBvL33PM0lnYEM0QX0D5VpQEnj0mbhrRX+Y
	 Z/vVEsYgqRjkM6pyWFopJGOGA0VChlZ9Ih3ELIccfvzPLLInLLHLps+za6BJpAIpR5
	 YGQF2l4rZfe06TTQMKz+ieTjuuklqtL4V55lPxzHecThHiImeGCvGWl406Ezb+z5N9
	 yu2HKJbLTFOkA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9105C8201E;
	Wed, 16 Dec 2026 09:05:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 3D97EF3
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:05:25 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 2EE808201E
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:05:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4EBrAEgYtpNU for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 09:05:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 30B1B8201B
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=178.251.229.89
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=178.251.229.89;
 helo=mx.nabladev.com; envelope-from=hs@nabladev.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=nabladev.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256
 header.s=dkim header.b=ZTrhZHFx
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 30B1B8201B
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 09:05:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 813A1102C24; Wed, 16 Dec 2026 10:05:15 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1797411917;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=i6rJkOWTnA9xgO9IWpeVzO0DuUS+hw0NUGcwENtHQSY=;
 b=ZTrhZHFxHBkBB+zgX1PBw4e2cOClHBWjlJdnqNLDJ1Z272FjKGnfGKqUkv0cV9n4weBi2d
 vgl+7MPQeD43N6vGrSK1hfXiDHdshCzSq2aXQMVBgDR4qUeJVseEFNBn9TIdfIde6wGPfa
 oQ5GeoiWY5Fa4GAQBQ+T58VLH4jw5zeQwKBze3VR0z32MH+qJweNv5V/asIDNVxDBqwDxg
 NwLi3FHn6Md3EljXRpfAS3ONKiPwvGz9mSpfCR2HWYc8jb2bQTxLFu+4hQeN/y6fyPeXwX
 71zMfxbSTAl092YuZUttcZFYsEuM4QY7lgX5T0FT6nQblMaIp+5iwfZAtpAQlg==
Message-ID: <49e55c27-7736-ff9b-e04c-9f956cb8ed4e@nabladev.com>
Date: Wed, 16 Dec 2026 10:05:14 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:91.0) Gecko/20100101
 Thunderbird/91.2.0
Subject: Re: [PATCH v4 02/13] powerpc: Make the global data pointer LTO safe
Content-Language: en-US
To: Josef Schlehofer <pepe.schlehofer@gmail.com>,
 u-boot@lists.u-boot-project.org, Bradley Morgan <bradley.morgan@linux.dev>
Cc: Tom Rini <trini@konsulko.com>, =?UTF-8?Q?Marek_Beh=c3=ban?=
 <kabel@kernel.org>, =?UTF-8?Q?Marek_Moj=c3=adk?= <marek.mojik@nic.cz>,
 Peng Fan <peng.fan@nxp.com>, Priyanka Jain <priyanka.jain@nxp.com>,
 Qiang Zhao <qiang.zhao@nxp.com>, Shengzhou Liu <Shengzhou.Liu@nxp.com>,
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
 Mario Six <mario.six@gdsys.cc>,
 Dario Binacchi <dario.binacchi@amarulasolutions.com>,
 Michael Trimarchi <michael@amarulasolutions.com>,
 Holger Brunck <holger.brunck@hitachienergy.com>,
 Simon Glass <sjg@chromium.org>
References: <20261119133310.22732-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-1-pepe.schlehofer@gmail.com>
 <20261216083508.51959-3-pepe.schlehofer@gmail.com>
From: Heiko Schocher <hs@nabladev.com>
In-Reply-To: <20261216083508.51959-3-pepe.schlehofer@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,NICE_REPLY_A,
	SPF_HELO_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Josef,

On 16.12.26 09:34, Josef Schlehofer wrote:
> The register variable form of gd cannot be used with LTO (GCC bug
> 68384). The LTO link fails with "multiple definition of `r2'". In LTO
> builds define gd through inline assembly accessors that read and write
> r2, following ARM and RISC-V. Other builds keep the register variable,
> and set_gd() assigns it.
> 
> Every assignment to gd has to go through set_gd() for that to work, so
> convert all PowerPC ones, including those in common code, and give
> PowerPC its own arch_setup_gd() in the new arch/powerpc/lib/gd.c
> instead of the weak one, which assigns gd. Rename the gd parameter of
> the SPL board_init_r() functions, which the gd macro would otherwise
> replace.
> 
> Signed-off-by: Josef Schlehofer <pepe.schlehofer@gmail.com>
> Reviewed-by: Marek Mojík <marek.mojik@nic.cz>
> Cc: Bradley Morgan <bradley.morgan@linux.dev>
> Cc: Marek Behún <kabel@kernel.org>
> Cc: Christophe Leroy (CS GROUP) <chleroy@kernel.org>
> Cc: Mario Six <mario.six@gdsys.cc>
> Cc: Priyanka Jain <priyanka.jain@nxp.com>
> Cc: Qiang Zhao <qiang.zhao@nxp.com>
> Cc: Peng Fan <peng.fan@nxp.com>
> Cc: Shengzhou Liu <Shengzhou.Liu@nxp.com>
> Cc: Marek Mojík <marek.mojik@nic.cz>
> ---
> Changes in v4:
> - drop the T104xRDB hunk, as next no longer has that board
> 
> The mpc83xx and common/spl/spl.c hunks change no build: mpc83xx cannot
> enable LTO and no PowerPC board builds common/spl/spl.c. They are
> converted so that no PowerPC code assigns gd directly.
> 
> Unlike on ARM and RISC-V, set_gd() assigns the register variable in
> builds without LTO. GCC requires inline assembly that accesses a
> global register variable to declare that access through constraints.
> 
> In the T-series SPLs, the board_init_r() bodies now use the global gd
> instead of the parameter. relocate_code() passes the CONFIG_SPL_GD_ADDR
> that board_init_f() has already set as gd and leaves r2 alone, so the
> pointer is the same.
> 
> checkpatch asks for IS_ENABLED() on the #if lines in common/board_r.c,
> common/init/board_init.c and common/spl/spl.c. They choose how gd is
> set per architecture: set_gd() exists only on ARM, RISC-V and PowerPC,
> so IS_ENABLED() cannot replace them. The new arch/powerpc/lib/gd.c is
> covered by the POWERPC entry in MAINTAINERS.
> ---
>   arch/powerpc/cpu/mpc83xx/cpu_init.c       |  3 +--
>   arch/powerpc/cpu/mpc83xx/spl_minimal.c    |  3 +--
>   arch/powerpc/cpu/mpc85xx/cpu_init_early.c |  3 +--
>   arch/powerpc/include/asm/global_data.h    | 30 +++++++++++++++++++++++
>   arch/powerpc/lib/Makefile                 |  1 +
>   arch/powerpc/lib/gd.c                     | 14 +++++++++++
>   board/nxp/p1010rdb/spl_minimal.c          |  2 +-
>   board/nxp/p1_p2_rdb_pc/spl_minimal.c      |  2 +-
>   board/nxp/t102xrdb/spl.c                  |  4 +--
>   board/nxp/t208xqds/spl.c                  |  4 +--
>   board/nxp/t208xrdb/spl.c                  |  4 +--
>   board/nxp/t4rdb/spl.c                     |  4 +--
>   common/board_r.c                          |  2 +-
>   common/init/board_init.c                  |  9 ++++---
>   common/spl/spl.c                          |  4 ++-
>   15 files changed, 67 insertions(+), 22 deletions(-)
>   create mode 100644 arch/powerpc/lib/gd.c

Reviewed-by: Heiko Schocher <hs@nabladev.com>

bye,
Heiko
-- 
Nabla Software Engineering
HRB 40522 Augsburg
Phone: +49 821 45592596
E-Mail: office@nabladev.com
Geschäftsführer : Stefano Babic
