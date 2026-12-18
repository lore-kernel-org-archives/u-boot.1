Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22C7A606A32D
	for <u-boot@archiver.kernel.org>; Fri, 18 Dec 2026 21:56:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=OE/SwY0Y;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=SGHD53OM
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 007E5827AA;
	Fri, 18 Dec 2026 21:56:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tOgtXQzU2Wpv; Fri, 18 Dec 2026 21:56:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 39296827C5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797631009;
	b=K1jFOlpRf21sNt11l7gL7NniYnN6aoDg9fekBgfwTVBrdkYt2j1vtkCLZZYcGQFJY4cl
	 EB3lzEXAhukATZFZ0yjLvuN14A36bG3CHZk0uQKiVlvCpirlGeTMWZ9xzDkBK9UZf3nXJ
	 g7ZA/TyuZf0eaKYPxSloIgdgeH6pRgJxk5KpDID7JPiPWHDbFKRaZUGhiYQSHWA6iRlo3
	 CaJ2lIndSdhJ6MHwPKkqdbYq2MTxzr6xkilgCAgZ5qwl/UDvquo4YhQas6b5tg6L7W2NA
	 PHjOKjtl7NlWyA9IpzFRPmwJaEoD80hIwArA7izxGhfKXuKh9l4/sh2MrOejN6HcyLQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797631009;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=dbo5p9zLOx1sMXVHf0UP9woXP1h2GaYXzLNI/Z+dp20=;
	b=BSPxF+l9DSIl7+EfU2tfNzZaZBskGSDbhhEoPQ4aV3wy5F3iwDZ4BZDNMml+pNgh672U
	 VyLwyX0Lzf/pL/+vIdVpshastBxmfmfss+up2n16Uy2VHRueV9gB7xJk6p4TFJA+dR/6J
	 oEsyNaSg+3pZK1mgMPitaOYm7WeajDahIUibP/cocsccaUqZ6TJvWDURzjbiy3ILPYvLi
	 /ATfhuqdYMh6ygroStjGt+IpXx+J5pwAVaK4f665gfNTSf0YhtNujrIDNuWLeuMVpcxLv
	 yxkfhl/rI7rz21w1jFwZCP5gCSpugwJhxi5SLW24KnVAGDrUhpqI3oBvlr+XAMFPj2w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=konsulko.com;
	dkim=pass header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=SGHD53OM;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797631009;
	bh=dbo5p9zLOx1sMXVHf0UP9woXP1h2GaYXzLNI/Z+dp20=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=OE/SwY0YW3Lz3WxtxrY1uco0HfXxLnNzzor3IFQLGKNBDGJ3m7qftSK9sjpVAPOxe
	 HJ0miQ2TleA5APz7AUjqxqJdHdfmFNGLfGebhhkmfoJr5ZeSCFfmALnxwYPr54G6G4
	 Y5uwgzh/jy49iOlTA54vAkd+0g+YGb4pAVNM5gCy5sSQ1q7QMKWG8EqcEL87t83xYq
	 YVzWMYSBMd7Zf3J6u63VhcTsB3flYONOC4MGHCQfiFWK0kcXHAcH9wH6hiHecJuAdC
	 XBUDbgQtv7mVls6svU786twbuukGf+4luZ6Kd06qq5gMGWMyyEub9pOiwI9QNkXroP
	 yxXAfhNb6en9g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 39296827C5;
	Fri, 18 Dec 2026 21:56:49 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 40DBD311
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:39 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 21DAD81E58
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:39 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 0KXfANfK4RXP for <u-boot@lists.u-boot-project.org>;
 Fri, 18 Dec 2026 21:56:38 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 779F1812BC
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::2b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::2b; helo=mail-oa1-x2b.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com
 header.a=rsa-sha256 header.s=google header.b=SGHD53OM
Received: from mail-oa1-x2b.google.com (mail-oa1-x2b.google.com
 [IPv6:2001:4860:4864:20::2b])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 779F1812BC
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 21:56:37 +0000 (UTC)
Received: by mail-oa1-x2b.google.com with SMTP id
 586e51a60fabf-50bbcd8b12fso1517536fac.1
 for <u-boot@lists.u-boot-project.org>; Fri, 18 Dec 2026 13:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797630997; x=1798235797;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=dbo5p9zLOx1sMXVHf0UP9woXP1h2GaYXzLNI/Z+dp20=;
 b=SGHD53OM79WaX8xuu1MQHXQlaL/jCJmVgyf9txPrMAfCRx9gjIXXvyZpDlvEZm0P0q
 qkpXvtb9qX/iVZBKBttG0ogeyRX9by+LkgYimNm6S+H2+3Ck1BmzDXVp8rgaKJnqwMiP
 JUSm4otZwQzxL8DoTT2RDyDTRGKcAian76r0g=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797630997; x=1798235797;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dbo5p9zLOx1sMXVHf0UP9woXP1h2GaYXzLNI/Z+dp20=;
 b=QSf9PWYFP870wt/1WxPIh385meMSJ5240zZU3Yfw8zY1CS+yKsXQpuS8Di+1/eZFTO
 fvPAQHOJLwsTfxrNlEZDNwzj3Yclyl1VUHiqoHEOU5gxuo1Bb/p4GR7Fz/muKPZbH4Ml
 BTeW/Kises1K45Fgte8nKHDhwkMxmvz4q5qljMsVC/R3FkNaAeMdnLwfODyWZG8y/iEj
 n4OyM+/4gt76IVqRyj82vZ+z2EAT2OBj3HnQUyvQNgIvlCQjrtDaLvn0O5V9orxdzj8+
 ksdmC6Z+vQ8Ve5NdXW4PV42qzNNLItviingVhQ/WUveEE2Zot6nXMwaWHRhdc7oal6bf
 Gmiw==
X-Gm-Message-State: AB4q+uHyXG4rqAJHh6fdeh/WdX8YxqkH3+P1XdMzT11oCPoaTkHBe+Tx
 bWNM8BZzHTdIJ4UQntYo2agI7AP8xPlFm/F+6Gi4CLmlOT3bM40aadhY6ynJUSrcrfgT16blT1h
 W4m5Rvfj0GVRY
X-Gm-Gg: AZFdTZfDXJT0YWHzEThpZshKAEJteUbXCkSFWXts/HiJSLLjPvTZcu7jcGz8rL+aVXq
 wnHcX2PtDW45AihmXLE7V6w+ZtmB/g0E4gnq6cxUTrVctKuWNa1lkHonpxYCyoyAlBnXnXvbH7t
 HD3MnVKvhgT98/6xgmTebTjDTgThawHCTVkC1vDjIX9d2dgI3JOVywRkW0POVj9mrz98ovVXzP+
 Y7kl5EqDIy74edelwsyPNo8nK3GDVC8sxTbcUAmSLzSNc9YkNZBmfEUS0Pk30gwPxaYEtEMu5Fd
 yYnBKOm93bnHqiKyj1QxQNrFfTNoYX/2EGimAn/ZVuJcndaDGock5z71990PsAT0m7Y/upP2fva
 b2G3+zsBznSLKLEnYAlt6rFyf9y0nbLs64Y8BODO9wMcGJ3Ng+HZ+1mwWrxCs7Zczvvfk641rGq
 jMJEAsxlULPaw/gklvoSm5gNbCY95jkVhTzBeO/qYzPbVIGoSrn56aYziz0+f4TPsCPr3psOJGo
 2zTannidU36BFecPeIBPyVlAdQAnUaA0aMBR4IQlXEeGfyVBYWHgccp64LKQjhRuw57SbFKcfRg
 5cQ2S++UWZVbxXSQOFUWt3Dyg8j6vR+m6h8cvmJq1WFsA9MmBBmmyCkny+gkl0I+hjIUL9cjq4A
 V9mQQL/5HxwJQ291KE/t7pE07faE/HXVAgtyUNhGu9fvnxS+Zk7FcARLNF5ZlY6hTJk9TDN0qGo
 PEo6a8NcQabCII1dK9Q+1PNwRGpGHbUbMkyAJUJ8UvHVJUyLNdEzU=
X-Received: by 2002:a05:6870:9d87:b0:4a7:4ac3:882a with SMTP id
 586e51a60fabf-50f16006c6amr2787665fac.6.1797630996841; 
 Fri, 18 Dec 2026 13:56:36 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-506baa1810asm11430308fac.5.2026.12.18.13.56.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 13:56:36 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: Peng Fan <peng.fan@nxp.com>, Simon Glass <sjg@chromium.org>, 
 Casey Connolly <casey.connolly@linaro.org>
Cc: u-boot@lists.u-boot-project.org
In-Reply-To: <20261203161209.2440906-1-casey.connolly@linaro.org>
References: <20261203161209.2440906-1-casey.connolly@linaro.org>
Subject: Re: [PATCH] dm: ofnode: reject negative index in
 parse_phandle_with_args()
Message-Id: <179763099574.1640626.10011518213540478518.b4-ty@konsulko.com>
Date: Fri, 18 Dec 2026 15:56:35 -0600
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

On Thu, 03 Dec 2026 17:12:06 +0100, Casey Connolly wrote:

> When not using livetree, fdtdec_parse_phandle_with_args() is used
> both to parse as well as to count the number of arguments. This
> causes inconsistent behaviour in ofnode_parse_phandle_with_args()
> and oftree_parse_phandle_with_args(). Catch this so we don't return a
> positive value when index is invalid, matching the livetree behaviour.
> 
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] dm: ofnode: reject negative index in parse_phandle_with_args()
      commit: 674514cf5375cbdb6089307501bedb763c1ddb63
-- 
Tom


