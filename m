Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95A64606A31D
	for <u-boot@archiver.kernel.org>; Tue,  8 Dec 2026 21:18:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ZlmyuY5v;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=kEKYLiGj
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id E428A40680;
	Tue,  8 Dec 2026 21:18:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id WuN-wRasOhIN; Tue,  8 Dec 2026 21:18:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org F3E24409A4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796764712;
	b=NFKWKsDXLOstoy1UgcJtGRmXlGGp2qVfWRi6Xoz2J4P4+omTi873HQZlnT0rG1xZ+IAM
	 D51vIs1iMbRdV5okW2EBiC14bUYoQJwpWUwdgXNOCXKoE76Sy7lOZPW3iOr/8u0ypqObY
	 3XxMlAIMkrslojGpre2ZubeaPDllHsbVECCnV5zdWvI9AbZLT3zYq5gy0fM8pY+/C07QW
	 sUgt81Rp6Mu5ERxGcemT4Utor8yvxZBNx5HBWqAlR+x46Zcdel/+20jWI1jdBSOl95CI9
	 c2qwMQYjf6Lslg+Igg5G5/MQI7n3MI1MKGP1WsndWWDiIwx340hhAO9avvMNHUEe0jw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796764712;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=DDZFA6+DKQ6r/bClLSVutJxHQkdOYWUS35SPColT+LM=;
	b=Jv5fnBCJ0Npj552s3xosQ0ksJkNOnKnrrRPti2u7y5uwOcbP4uI/WrfDnyluZFoYGbxg
	 ruGMFiFpY2RbfFEXG9KxYE756H2RPAEMAWSjiHdQe2Gajj+mGmIWg9crOv7b7lh2PpaC0
	 qOQ81cRThjlS/nOmLgyLCic432Ui9EJlgLj8uVTnc8uzg2lN3bcI3cakdRtIKcSl52Ft8
	 TamCFzMa7zTZOJna/HJGPkRgoU7on3C5tJNM6DhslJx8vLwJedkmbZNRc0Ok7z+znBmx9
	 7W5qrqGhgrgSE2oImPjojBrx7awF/SeBvtdON04+JrX7UYLsO4XZc44zbNptHOs7ADQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796764712;
	bh=DDZFA6+DKQ6r/bClLSVutJxHQkdOYWUS35SPColT+LM=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ZlmyuY5v09vkm2bYvfyc2PfmsQLRDeNJFIlf7hw5kl5v0cub99ED2xlvO/vG/Esb+
	 fP3O7duLhv4RCC8UQjT4U/NYkhc/ETHL1tEnG3H6vxQoYw1yFVa39K3OllxQ/U1p7b
	 vSlJZNMlQHe24ySpN2Sw/qPWF1zn2sf1AN37CUgcc0zC3r+5vo/yLHSEyxqfLZavcs
	 uQNnFO7JQqC3OP6FhK/GdnzS3CnCKjS+8z9TT8/KJarassth1vnQunYx7CtsMlMRvP
	 EX/TxQPC49Ex7Zxg/8ox2fnDIkL+s7hJjuZ92Vmo1kEa8QgTxnocW6f8y+Mp5SivJc
	 2W+EmcJ8WlxAw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id F3E24409A4;
	Tue,  8 Dec 2026 21:18:31 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 164DD25C
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:28 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 0829180AA2
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:28 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8WV2ehTubrvI for <u-boot@lists.u-boot-project.org>;
 Tue,  8 Dec 2026 21:18:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 32B2380C7E
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::435"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::435; helo=mail-wr1-x435.google.com;
 envelope-from=glaroque@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=kEKYLiGj
Received: from mail-wr1-x435.google.com (mail-wr1-x435.google.com
 [IPv6:2a00:1450:4864:20::435])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 32B2380C7E
 for <u-boot@lists.u-boot-project.org>; Tue,  8 Dec 2026 21:18:26 +0000 (UTC)
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-4a358881793so189119f8f.0
 for <u-boot@lists.u-boot-project.org>; Tue, 08 Dec 2026 13:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796764705; x=1797369505;
 darn=lists.u-boot-project.org; 
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=DDZFA6+DKQ6r/bClLSVutJxHQkdOYWUS35SPColT+LM=;
 b=kEKYLiGjzDDIENDQH2spbwBgjKnXjH5hr/wqKpwZy3eSbzTLZy8GITFeNRwm7ZGk86
 t5Uldt69FcDFNSLQ5wfQO1WSnoEvoR8XVQu8NwVNuO0fSuDmIY23WqzuMoF42lRlVUBM
 Vx9iPwKGXZN4S8EsYldJCsGgYBUGG3p3PU6AngIkMj9ggKDwrWKz2p18NJ5zYmSPpLNa
 k0Tj/XYzrinL5WEw66K8INNlxwVpAJP0s4dgPivyemizVB1/1CgcHsitIPRC24S8aLtK
 c+2wQSwX9CLHTm4T+ab+wdR/1e8sOW6wEKg9ZSl92Smi+z0f4NKq6HfBIHdhNE7jSJpm
 8P5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796764705; x=1797369505;
 h=message-id:date:references:in-reply-to:cc:to:from:subject
 :content-transfer-encoding:content-type:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=DDZFA6+DKQ6r/bClLSVutJxHQkdOYWUS35SPColT+LM=;
 b=YZkxBdHnyEi+DJQjh0BML3yQNO1XxcrMDNrC++qyP32SgrJr83VZeAW/8qXJYxwJlP
 LkM/UHjFKOin3UMU9Oqy3OAW0bJe2xK50i+CKaIHR8DArQ5p/Ydhg9JKtqi15EyvYdjk
 sgT0TFY75wHT+feW0KYD6BWz+Cl9/xoHUw+yN1zzMoBZ6PrccJ0I7jAGMYVdc+JjryKU
 URxAHUaN6VMm+jtLeOtXyF+qgK7Y6x76FHwRk8OafC4MQQSvBShnQ81VrF6r67Bfxt6s
 ESzYUgQ/JYDRQPhoZdlM4EVcC+ItzsHXrIjddYgYTz5RCflYXkB+GFAaHClypypZO+BW
 /85w==
X-Gm-Message-State: AB4q+uHZY7QsFTzCHSELBWKYTTTrCmohOkEFKSvZ82eO1FG8yXWDbiYp
 /sYh4y/PWNYldeP8DbGBMiS1VuH/YUtp8E6bvKQMXCKONLl4exIT3rc/6bkDO3za/Y4=
X-Gm-Gg: AZFdTZe/s8XmU3TVj1RYVFGeCCMk38w19IE75+/jsOLSic+fMHA067afu+bg94coJBK
 xnmk91eo1MjAFr5S2lsUh3FqPqWIh8d5wHKHU/xeV5sCdjRRF8AkAS8/ZTZ2Weqosot4y1x/gew
 FkRfNiPyn6nGEipPKK2DMziyZptrsWWB/q8V865Uc3oL52RZvnnav8+PIeNa0yA9dSs/QMlSyWP
 xYpg6O5VoCBCoY+VzGurCGkvB0T0Ri+OaOwfXzVH6TmH7390n3xuw16wKX8CLMVcZMvEnZ9RApg
 9Ohks2phXS+w+5J0xSm9N1MhA2M4x3Om42IDNPS/b0CWLuEz4vZOMWyriCDJZ9lpRyvkP2xD+P9
 eicBMUPG7emwNDJ/8d7gASvZOy8TRiKiwWC0PvsYwAmd1LYqQcdRV2EtTmcHfQsg3NNRwTN7IIR
 ycDYDrcbQLbLjDxku0AfZRrxy8NZqDzwBpegK/fUhx17BAyDz47apaeJfk5OtrQdPxTqQWEib/a
 P0ApqO7azYdB6zqMZGutxYnoNvxL6Cb1f74rMJejSX5aHMB6zbrsvoTCShoH64gjrlgOUnhF0eE
 5yS4KZYOZbemoULFMPbtz7J/anw02kskBuOQ0y742kwIlbP2VBo=
X-Received: by 2002:a05:6000:24c7:b0:49d:1ce3:1849 with SMTP id
 ffacd0b85a97d-4e04bf2be1fmr1155619f8f.21.1796764705004; 
 Tue, 08 Dec 2026 13:18:25 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e028671555sm1356660f8f.25.2026.12.08.13.18.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 08 Dec 2026 13:18:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v2 2/4] riscv: Fix up the OS memory nodes from the DRAM
 banks
From: Guillaume La Roque <glaroque@baylibre.com>
To: Junhui Liu <junhui.liu@pigmoral.tech>
Cc: u-boot@lists.u-boot-project.org, Yao Zi <me@ziyao.cc>, 
 u-boot-spacemit@groups.io, Tom Rini <trini@konsulko.com>, 
 Aristo Chen <aristo.chen@canonical.com>, Tim Ouyang <tim609@andestech.com>, 
 Leo Liang <leo.liang@sifive.com>, Eric Chung <eric.chung@riscstar.com>, 
 Yixun Lan <dlan@kernel.org>, Simon Glass <sjg@chromium.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Raymond Mao <raymond.mao@riscstar.com>, 
 Minda Chen <minda.chen@starfivetech.com>, 
 Hal Feng <hal.feng@starfivetech.com>, E Shattow <e@freeshell.de>, 
 Anshul Dalal <anshuld@ti.com>, Guillaume La Roque <glaroque@baylibre.com>
In-Reply-To: <20261117-riscv-fixup-memory-v2-2-4731aa6c3fb5@pigmoral.tech>
References: <20261117-riscv-fixup-memory-v2-0-4731aa6c3fb5@pigmoral.tech>
 <20261117-riscv-fixup-memory-v2-2-4731aa6c3fb5@pigmoral.tech>
Date: Tue, 08 Dec 2026 22:18:20 +0100
Message-Id: <179676470046.819171.15825974689494524356.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796764702; l=676;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=p0BkqXtQcfVorcHrdKZSkQ+K8iVgBlFe2VleZOAM4m8=;
 b=quag3u+N5i5erdu2Uli+sYyl8otige3NVkZb8jtG5GSw21uSfXc66HwUDUUa8BZj3v6gQpUPb
 64WhtXb35zUAoFLzIl+A8suWMyDEiPKDLupa0qzuyqS8wLCsdjOGoKW
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 17 Nov 2026 00:26:17 +0800, Junhui Liu <junhui.liu@pigmoral.tech> wrote:
> The device tree loaded for the OS may contain a static memory
> description that does not match the layout determined by the firmware.
> RISC-V currently relies on board-specific fixups to pass that layout to
> the OS.
> 
> Update the OS memory nodes from gd->dram[] in arch_fixup_fdt(), as ARM
> already does. Platforms that need to keep the memory description in the
> OS device tree unchanged can disable CONFIG_ARCH_FIXUP_FDT_MEMORY.
> 
> [...]

Reviewed-by: Guillaume La Roque <glaroque@baylibre.com>

Regards,
Guillaume

-- 
Guillaume La Roque <glaroque@baylibre.com>
