Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAEEC606A31D
	for <u-boot@archiver.kernel.org>; Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EtK5LCb6;
	dkim=pass (1024-bit key, unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=RyxtE41x
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id A9551820E9;
	Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2pSqzu-rEHoR; Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0BBEF82145
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797436818;
	b=SatIqVHKTOryF+jMuGFbadwYAXcVXtOd2iLW+v698eh09cethswrUQ9TLQPcpWjYNKYT
	 CxUoAesOqlXreiVXRn1/j1gRdgb7M62StSptPOn8SJqJPLtWF7/0ueC4qsZYInK44D1WA
	 01NPfOpXR0NIGIAXIJY6OOBRnacmNlidGdbRqP9Sx5esNf+GGtY4LSwUKre6t7C9Sq9ST
	 JiKxPx8p7pu3lFdAijvrbYaKFNeZfmvuggyFepkY2z3SHRF25zdL3JlJ3g5jFOdH/V1JC
	 o3wSyKysHmRQCdQEnFSrQ4DVxQuyogVCf7QncLapGF/bT71s9vJkTP0ZSlWIQmHAfEw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797436818;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=8l6oHV3UZB6UctV9XdPTYvD23+ed8xVTTj8tx9n3yLM=;
	b=K2U2EjtTXFZ9sH7cpoWEsygoGT5Hlz6fuCKxH6ZIPoEzohAC6MOfZzqC7Pf6a1RRgBud
	 TQPEjJ0PfG/BmccIHge4XJc/qxGxKb48Mv/PYakLi++ko7D+VWOYUjCOBehq1HFgFuztL
	 q12dhJO7pKvU/YOmbk+yEiUVTKs0A+KM95Tn96P3MUHqU8rtsE76jMOuecmE/MAnW1wBQ
	 W5uPgty5sqgTOgUce8vkcaqrL0sLB+Rfkj9fX5dSgFc07NHMImS9PDlku1lX3uoaCVcsM
	 UbPlg/IRqSXyvYdHmSmpDaydnlIpLzN5mV80NtGilHjv27iY0+ea+JBdz/eH6HYYurQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=RyxtE41x;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797436818;
	bh=8l6oHV3UZB6UctV9XdPTYvD23+ed8xVTTj8tx9n3yLM=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EtK5LCb6rPiGFhxOW1LUyV/ZpgmNdqvzsMj1blP/Dyg85Vk6LI3DB+7KlJX5FuVwQ
	 6/3jdNHr3eu8HDgmhWGg19tJqnoPd1mGYlVnMrV/OlzytCBdbG+YyPRiMcqt4m0VdS
	 8kS6qMUu28IM7UOSUfvFGXehpmo6j2uiqg1194S6+CtZT976IKfSE9OExOwo702+7c
	 +w24wOB08HiYZpgIZ2WwNWEbR9HLSr1btCzcaUTBXTGWPfiSPl+nNbJyEXO2zcUouN
	 0vhXrz/xEH/UwMP9idxtHcgyI2DGpg9T1k6mxL7UkpCUNr+RXGtFgAhmtauOyTx7D6
	 Xyi4HpcfmPaUg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BBEF82145;
	Wed, 16 Dec 2026 16:00:18 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 7F25C1BF
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:16 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 60352820E9
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 01zCFkdgvWKn for <u-boot@lists.u-boot-project.org>;
 Wed, 16 Dec 2026 16:00:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AE399820E4
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22e"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22e; helo=mail-oi1-x22e.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=RyxtE41x
Received: from mail-oi1-x22e.google.com (mail-oi1-x22e.google.com
 [IPv6:2607:f8b0:4864:20::22e])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AE399820E4
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 16:00:15 +0000 (UTC)
Received: by mail-oi1-x22e.google.com with SMTP id
 5614622812f47-53dda625f63so1270334b6e.1
 for <u-boot@lists.u-boot-project.org>; Wed, 16 Dec 2026 08:00:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797436814; x=1798041614;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=8l6oHV3UZB6UctV9XdPTYvD23+ed8xVTTj8tx9n3yLM=;
 b=RyxtE41xoflprq3me4HIjwVe9b30HoDzzmHmwG+iUqes24M5Um6E99NlzFS88dCapi
 57Da3oXUvAc1sxoNzJmHn7b9fDPrIZV/1IyFPYdPG75QkS22EO58Hb7ZzUfSMsAUHFN1
 x8BOk51r9pUV/VvGMn9YsMjS8hNFCcBmUeWAU=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797436814; x=1798041614;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=8l6oHV3UZB6UctV9XdPTYvD23+ed8xVTTj8tx9n3yLM=;
 b=EMig/Tv7GbzIircz7xfuZGTWyqfLIYS8XC2IwIQV8L5OuKkBnRrMgI53rdEWozD2Rr
 t3yAf7A3+XiiL2VrF31fADLrdyxyh4e96HQ8J9DNr2SpSDtDQ6TM54KKP6LWnRC4XCZ5
 4LoBIzieCmbztiU5a3ONB+CiStZFHUSW08F1LiADGVhLvEhTxkIexNU9RsskZegeNyil
 LSLvre3IB6y8BD1V/EjZIq9WsDnMRT7/1zEkVDQRbumBpKT5d+kSEa3GwSS6NudPbzfF
 IwAm2nYV4jVGqI+VLsHDxVUP1Ey0NxuPmmElCE+adFUQgpgo6MYs+VV39PMxWb4w4Y2J
 rePA==
X-Forwarded-Encrypted: i=1;
 AL+hErGi7BAfgDY1G45mlA1Dhs8kvpIy2ju8MmKR6zTSrD5gEdXxpSfOfcFj+Gl7VgCSpya5MAe17lQ=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uH/McS2YhAYal1rmP8U+nDr1twtC+sFQvh+swtoM/h4PdtuqVVS
 ZEasYh/zx4BgUfi6zCjcjECgdTqW6lXKBw2XXxHVyyJP0jq1hvRth+8U9LTxHkd9TgM=
X-Gm-Gg: AZFdTZcvR+UfGGgCJNX0batBVXY1t72JrHpBkn+MjGraHlwUZ+aCckuL44mifydrbkH
 o338YPOxAKjtUQqIf9fOXxrebS8lf77vpca4QeV9OAHN2/rjkTta6TuRGrY0Smyb574DLS20l3i
 rQhZTysuy0vn7hHHwhFRSwuJzR0CoZelYy2Hi/uNzcRFdg6ZSOW0YMzuY+MEui/ZCoF83RUKjqZ
 blSa4HJgpFfB4fGxsmnlI4ClCVR15A4b4JtJEbh9k4B66M/Hu0i+ZvUVCn6/fHDqaMGybcOx42j
 isDWO5TMYvbfqOfDiLAZSsRi0blmdgmQhjAmH6oXcBNpcRBY/ketr516I/UBuNHw0MvuNOBbF4q
 yE6MSNlSJXO+IXFqN8N9z/APnx3DoBEXluk+R6D8Sxn2wXaho4gljmqa4V9Ho784zzOXvG9sI/U
 zrRqru6emqzHKQuvFTfmYw364tSKbEv0QwI8sQBiJcASC4vCA5zuvcoX9oCMfyZH5ftNUcv/wpy
 d0An1rqhGgqhQMB9yCIoTTvXjwejS3QQ0BjbrlUHZb1rH+Xxu7XfTCdzLqiKuQMjFvTUYpgAZm7
 EKyjWsYbtNvei7vwpsl4EwBcncIbpNSEhiNeNwgHrkonoGDOOP8Wv6pLM+zv9Aptrh0OnVUYMDD
 yhRBZE2eklpCziUUxr8CvDkz6Ef+orZ3x50S7R5B3Kxs08B7T11QI1KMRK6r0d8qFdfmbPUB2MR
 IF5/fOV7y2Vnyj6UTlsnRs7vEawJb3Vxf6Hem+LxqwEM3IuKfn1Ag=
X-Received: by 2002:a05:6808:1481:b0:4f6:a430:1822 with SMTP id
 5614622812f47-5824232db2dmr2089766b6e.7.1797436814138; 
 Wed, 16 Dec 2026 08:00:14 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506bc013686sm5122133fac.11.2026.12.16.08.00.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 08:00:13 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Takahiro Kuwano <takahiro.kuwano@infineon.com>, 
 u-boot@lists.u-boot-project.org, 
 Anirudh Srinivasan <asrinivasan@oss.tenstorrent.com>
Cc: Vignesh R <vigneshr@ti.com>, Ssunk <ssunkkan@gmail.com>, 
 Jeffrey Yu <jeyu@issi.com>, Shiji Yang <yangshiji66@outlook.com>, 
 Boon Khai Ng <boon.khai.ng@altera.com>, 
 Flaviu Nistor <flaviu.nistor@gmail.com>, Vincent Jardin <vjardin@free.fr>, 
 Quentin Schulz <quentin.schulz@cherry.de>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Anshul Dalal <anshuld@ti.com>, 
 Patrice Chotard <patrice.chotard@foss.st.com>, 
 Johan Jonker <jbx6244@gmail.com>
In-Reply-To: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
References: <20261202-spi_fixes-v3-0-0b87af2005b5@oss.tenstorrent.com>
Subject: Re: [PATCH v3 0/2] SPI/NOR Flash Fixes
Message-Id: <179743681257.849810.10631022519670470322.b4-ty@konsulko.com>
Date: Wed, 16 Dec 2026 10:00:12 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.14.0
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
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, 02 Dec 2026 18:28:37 -0600, Anirudh Srinivasan wrote:

> Adds a new Micron NOR Flash Device ID and a fix to the Designware SPI
> driver to not try dual/quad/octal modes.
> 
> 

Applied to u-boot/next, thanks!

[1/2] mtd: spi-nor: Add variant of mt25qu256a chip
      commit: 21598ae6ce91bb255f3846f77c4ea74c888570e5
[2/2] spi: dw: Add supports_op function to reject unsupported transfer modes
      commit: cdb3447362f6e651f68dbf252e299b3b7d2d021f
-- 
Tom


