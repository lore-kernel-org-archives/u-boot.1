Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FBC7606A31F
	for <u-boot@archiver.kernel.org>; Mon, 28 Dec 2026 18:18:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=ge06eNTe;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=a29iX3U0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 6289F404C0;
	Mon, 28 Dec 2026 18:18:44 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id mZe4DWCUM_AB; Mon, 28 Dec 2026 18:18:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9D1F340462
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798481923;
	b=qr/rCH47fmfgweAKvkEOeT8DfE02OclBXWVpsts2zs/6B5FQdgH69dGq9IEs3M0LqeIA
	 H+del2X8ZFNyuU36RyMv+oJgf8e8gZa9Ui0ukLHBsFzzNzxz5axLq0rTFkSQbFUQlpAUm
	 w3xoVfuOmqYoD0btqZIrN3eKIU50wq7ln0S/hahDRtF9d3qVDjZHgP6PEMZz+XL99fs5F
	 JwTXPM2jc/3jyB/81QvutnFzYtT+8BWTAiH/rrJwAJNdp1sNtcI+byvn2SuAnKF4QZD8S
	 xl/FdlFn7QRB+pesHMegvgD+QIfFFuKENMqGlE6g6A7ip9kv5GmvSX9T612KFnPGPyQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798481923;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=AWf/U7LhxEt9vepubk/uyBS1YupiCgc0dxZLFc/uuv8=;
	b=HTxIbhqgOaCZA4KbUUMvrShxRePY3EWKQQuoJYSbPR1VkuAfT1Plu2U8u0eORd9Wc6YF
	 ozxk9EDA2hBhvz4Is4ZjZSoNhOD3+AIMkBVENJ6Sb4sQx9S9qqnHkzrSDxhJC45jDfFiU
	 LP8W7PjMxFydeuaptC+MGC0zycQzUiOhB7zk7A3ZACPBvQuwnsL4jlnTr0QfxYnsFLzz1
	 sHF2X9TgfmosuX3Ll6egOHCcMuza5IkCUx3G1LCs5XvMHFQvv4dUiNpXqPQ4rdOYC85XM
	 2sjtv6ARnDR2LzKGXirc2IlucxyzzRnm11jAPlnkSaDhV+pGKUJ0N/siJf+ZS/eg/Uw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1798481923;
	bh=AWf/U7LhxEt9vepubk/uyBS1YupiCgc0dxZLFc/uuv8=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ge06eNTen99z2ZPqBn7rPByWF6YMYe5P9thzxzU0ARqjPXbQLl3zWyp4z+hUH5lJ7
	 Mk0ajv0pmfB64KdYubyBFatJnTdRp1eW2Nl2IriIa7HoEZu3c7qnUKi8r6HRlInhmW
	 jPm77rvGlg1oC7sQekX1pgAHE/9Nuiu1CY8XLs7fuMJRKUFq7/nnoU4NGuMzUFCQAV
	 aj3iSBbc+iVzFY5MkTIyAdV0ezmH6NKStoOHJW8T3pcAaAEA07AudNzRvDlWuMDvjn
	 MaGZa1UIdoeFRZk5xOAs7vWH+gpFvBixZYByJOKn5qdzsUD3Lfj3iJv7cgfMz5xBLL
	 huepn/cB9uI2Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9D1F340462;
	Mon, 28 Dec 2026 18:18:43 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id CB50F43
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:18:41 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id BD5B380AC2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:18:41 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8OP27FEFqO12 for <u-boot@lists.u-boot-project.org>;
 Mon, 28 Dec 2026 18:18:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org C268980AAA
Authentication-Results: smtp1.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2a00:1450:4864:20::135"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::135; helo=mail-lf1-x135.google.com;
 envelope-from=festevam@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=a29iX3U0
Received: from mail-lf1-x135.google.com (mail-lf1-x135.google.com
 [IPv6:2a00:1450:4864:20::135])
 by smtp1.osuosl.org (Postfix) with ESMTPS id C268980AAA
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 18:18:40 +0000 (UTC)
Received: by mail-lf1-x135.google.com with SMTP id
 2adb3069b0e04-5c5d07c1fbeso2025365e87.2
 for <u-boot@lists.u-boot-project.org>; Mon, 28 Dec 2026 10:18:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798481918; x=1799086718;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=AWf/U7LhxEt9vepubk/uyBS1YupiCgc0dxZLFc/uuv8=;
 b=a29iX3U0r9g0n+YQCi6QBGAqUtMYcZ9BfqEUeUUf231/v0bADECoIpmnmYlcNfK0E+
 l3aLLNuaYkLxpoZqWWxnInnEHor/V6jUx98M9ZgyCiPn7nFK9mld8Vj9Oz7bukruQ9xj
 9lsSA5ILjYoiaTkKKG9xqalqqSJqMxpPcmiKG8ifFvF57AKfUgECHLxlzrqkgiPnIdpF
 pDI68HEJLoTw4fYowL4uAl28AvjNixuOT2G3W7eSo+9BS6ibsDe52zOpcxCcXRTBzvvF
 qv+zZ1qtZ2IhHlpnKPkV+YpXH9m7FE/VuAAbF+IXJXa1ym76fMQYnJFFZQzKU3NE6alz
 2pBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798481918; x=1799086718;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AWf/U7LhxEt9vepubk/uyBS1YupiCgc0dxZLFc/uuv8=;
 b=bhgSA8HNa/mgPzmZRZtWFiEzB+6dItnm9dEUkBIxDKaaBY5GKTPjS852Q/ANvgymWl
 8nv8WxRdw2gH/OWShhqvvrMnJUGNV11zSBGt1Slw/Ff2pc08txH7kDjFNvUwMCrymHoF
 C0JqpD81iZLIL8zQ9lMlLLUnKFX6pPG9HVXHffQf6f8Zwx68q+YOXClqdxh1fnmHGkf7
 cmNOf8VuwGtbkXTssyolRVzM+u1ct0ODrEy2loJ39e/JG3k07mhWEhVe6Wmse+IM3ipD
 pazvolP3hlbk9tzCbgPfFna6j+JJ1rQyy+rHoWMonTM9RpapMd5abE/VljJewVe/23b1
 //TA==
X-Gm-Message-State: AB4q+uGKwq4H3JZxFUiE4eW/dd8Qkaxm3MVNK/3HfI8uglD96jrFKDgl
 4Hd6FDsxaPnw+k78h7v75kpNOirzQfVSQ/nVnhEIzrLQklZrEAQf9D6RAivR13MBwe4lzsr0kOI
 /bkwYoeKyp0wVOYglZVUQ2y7tnOO6Cs0=
X-Gm-Gg: AZFdTZdJ7KD7qgTghpNGjgXAA+NzM3ygcVGyNpA2yW4U5gDNN3GfJ2e+mCXVr1EWQ8G
 61cWcxcZGy05Pd+dbOBtO8yb2WmC2/hi7Ab1eQf6wdvggTnq6RGXeN327sSU6ygAOpvyRGk3q9t
 OlLpT+teEGwlxljUF0oU4hGvRNL2x88C/XdTjIModPaL/6OscPp9Am4jJGgIcIvbYdlltvTwUYV
 V1vm8uCjkG+47eMuqZMlt9Y1ATCSYVDRvkGfShxNn8hjG3RCitZkzPhrGnvjAdSdz/1QO5ew8uo
 6JTNUrW/qqukif/5HTP1KUCaa/4HU6IIpgTHAy8zGPK3ii9FvE39P+NQq/bOPYiKMLjs59O5LMs
 L7kiaj1gYYbS30TVOvivvW5wecJWCAKCKq3/qhpJTLHdPGg3l26BUN7Qcu40FpVHz34X3m3GGQi
 2BVXWEvanFhkVSW28j1UySypxoAETtLwmdJhObeiiVI5EzfQ==
X-Received: by 2002:a05:6512:224e:b0:5c1:47de:d56 with SMTP id
 2adb3069b0e04-5c5a4012e43mr4627586e87.54.1798481917942; Mon, 28 Dec 2026
 10:18:37 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261207165350.1402014-1-dario.binacchi@amarulasolutions.com>
 <20261207165350.1402014-2-dario.binacchi@amarulasolutions.com>
In-Reply-To: <20261207165350.1402014-2-dario.binacchi@amarulasolutions.com>
From: Fabio Estevam <festevam@gmail.com>
Date: Mon, 28 Dec 2026 15:18:26 -0300
X-Gm-Features: Aa3M54qTNlaiH8z6I3I6AHILiJAdfx1IvkZ1G3qAdEfBY-SrInzUoD_PG7cu_hA
Message-ID: <CAOMZO5B6Nm5kA6f1+M=N_AMgbG3RvsvKFLPx3+YV+scRnpyLpA@mail.gmail.com>
Subject: Re: [PATCH v4 1/6] clk: ccf: enable the critical clocks when they are
 registered
To: Dario Binacchi <dario.binacchi@amarulasolutions.com>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>, 
 michael@amarulasolutions.com, simon.holesch@bshg.com, 
 linux-amarula@amarulasolutions.com, 
 Brian Ruley <brian.ruley@gehealthcare.com>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Dario,

On Mon, Dec 7, 2026 at 1:53=E2=80=AFPM Dario Binacchi
<dario.binacchi@amarulasolutions.com> wrote:
>
> CLK_IS_CRITICAL only prevents clk_disable() from gating a clock. Since
> nobody enables a critical clock, its parents don't account for it, and
> a parent shared with other clocks is disabled as soon as its last
> non-critical user goes away, e.g. on reparenting. On the i.MX8MN this
> turns SYS_PLL2 off while the display clocks are set up, and the system
> hangs.
>
> Enable the critical clocks as soon as they get an ID, as Linux does at
> registration, so that their whole parent chain is accounted for.
>
> Signed-off-by: Dario Binacchi <dario.binacchi@amarulasolutions.com>

This makes sense, but I am concerned about enabling critical clocks
from clk_dm() and dev_clk_dm(), which previously only assigned clock
IDs.

Is the complete parent clock hierarchy guaranteed to be registered
at this point for all CCF users?

Also, can these helpers be called more than once for the same clock,
potentially increasing its enable count multiple times?

Given that this changes the behavior of all CCF users, could you
please add a sandbox test that verifies that the parents of a
critical clock remain enabled?

Which boards have been tested with this change?

Thanks
