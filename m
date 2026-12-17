Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8ED3606A684
	for <u-boot@archiver.kernel.org>; Thu, 17 Dec 2026 08:54:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=UREyOp+I;
	dkim=pass (2048-bit key, unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=E2lMklLT
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7D74D40EF4;
	Thu, 17 Dec 2026 08:54:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TcNbnif9OWUV; Thu, 17 Dec 2026 08:54:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A2FB640C7C
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797497692;
	b=eN/JCAURqLpeowiM/W0j3a1H3xIYYfnQaKo7QeT3uHruiUCntSwautbYpdTwazhAwk68
	 sK9CgvoZPD04Cavhh8m4JfEXF9bGOvwL02S7aYifE3uaC4QQwJWPCTcFHKZG3W2KgwQQ+
	 yQisGRkfiMDEQu5JPbEAv4MhP9VtMHvjyOcPR3uocet59JfO1VuycYjkGzy1TZPfsCMHC
	 I4nhXb9V3IDIcnyMBNyeTVtTaXWZ3rGdJplyn8qr2qPDIJ6US+zYrCcDz9F0C15RG8OLM
	 2DRYSBABxemj0HE6nai6a2deFRuaozRahyRSJf99ynkWCHQwyVAx1Ax64QCWatlTzrQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797497692;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:In-Reply-To:
	 References:Subject:Message-Id:Date:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Mailer:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=e++Ipg/N0tnVOMo6m9sUOlN2RCnsv5Ps2OyE5NrBaIg=;
	b=DDz97SabglnBYyLRQw3FbrNobqM5dAyDd6MOA9Ho1vfsyJfLq09mMqkfrKJiPUFIaORR
	 Y+MH0u89tSbIUXQdNHqRwuI0nuQK2+zUtDuZEIm9XTjCJqmkS6SNed+jAFlvtyRhKXGKb
	 BSJ1dMIH3PvLZOnVBtMFAwnOYklisSx4Jm5FOufFw6H0ePZr5KAdCONy8663PQV3jfDlu
	 fnAikZ6LAhXtXA2U5LF3OikXwGRU/lI2sXVEbIS0Rp7Cktej2Uhk2002z3TOJec2t0Ms2
	 7SBSKyjKCZN0wvTnvGE7gAQArRJHCpbFFN013GGW2rhq1kdmbbFVJyhT/QYlfyFmE3g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797497692;
	bh=e++Ipg/N0tnVOMo6m9sUOlN2RCnsv5Ps2OyE5NrBaIg=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=UREyOp+IFx+l8ofcUi7R8MNJ2U3S4o3HGf4sm6fKoFvg9Xg7lJpWGR6lvzPC1GcKq
	 xxmPptreF2/EMmOvzOFYG6x5Rsd59WAIf3EFdu3jnjdkjUPD5JstPtFM9viqUALYAV
	 BsNq0qIRW4YPcBJJdWBuBuIfC/HBvXI0ziWBzvZrKJMCwmaowG6Qgnaeyn6dMMo6Nd
	 cCxeCbuz8wAXI+f3Qx9hr5q98FoDljnYaRWMIWX91VT3ewdgWqEeBKcN1/GQaavOlV
	 5F7zP5tUB62EHULpYPoWsOZoKcwTq5MDXBfg8UQ6SZyhI0Un9LDi9/9Ri9plxCymas
	 lu6C9Z2QuB0sw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id A2FB640C7C;
	Thu, 17 Dec 2026 08:54:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id EFD91169
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:54:50 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id ED5D5406E7
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:54:50 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id sedjiHOSy6zB for <u-boot@lists.u-boot-project.org>;
 Thu, 17 Dec 2026 08:54:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org A280C4067E
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::42c"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::42c; helo=mail-wr1-x42c.google.com;
 envelope-from=neil.armstrong@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256
 header.s=google header.b=E2lMklLT
Received: from mail-wr1-x42c.google.com (mail-wr1-x42c.google.com
 [IPv6:2a00:1450:4864:20::42c])
 by smtp2.osuosl.org (Postfix) with ESMTPS id A280C4067E
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 08:54:49 +0000 (UTC)
Received: by mail-wr1-x42c.google.com with SMTP id
 ffacd0b85a97d-491971ac844so345980f8f.2
 for <u-boot@lists.u-boot-project.org>; Thu, 17 Dec 2026 00:54:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1797497687; x=1798102487;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=e++Ipg/N0tnVOMo6m9sUOlN2RCnsv5Ps2OyE5NrBaIg=;
 b=E2lMklLTAymLL75sFI4IQVcAqTHAV/sRy1h24saZtXqs2iXDbfkLohzTVYv/ouvKmK
 GFcMsFv+h10ydWZ28DUKoREa80c1QdkwCrTdnpF2cGxlp4PcftXHm+8TFCnZATzUQtTb
 5pm2MT/Dx2iEob850t/IQDo6h3yIXGeALJSbH5loUfA0aZCsgLpsTsxqfBGQYp4a3pSk
 WuKuGNJs2AtfY6WyLpL8IbmjzKbXfDwijyi2FjATC6X+ntqg8Jn0Q/A9gQ1WyX3SuQFW
 0JwKZM2BqlPcv0CXN23laRYpU3fvaQid7rjiydtaw3uEDjB7t6zerN4RJIrHetB22ie7
 qZ0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797497687; x=1798102487;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=e++Ipg/N0tnVOMo6m9sUOlN2RCnsv5Ps2OyE5NrBaIg=;
 b=hzr3xtKWXRnFPgfaDBDlkwduMC1T0VZ0zVKT8ogHOScUHFOs16Tp/a9vQK1tpH7sA9
 v04F2aRnQG0G3S92vTijXA62bHAebIxEJxq9tBvH6SP41PUrgnrPYS0bpYmG82U1q8fW
 005OHO3lecHYYfT/+UtrA2+gx0jHkrUjVqmWLE1VAkKrri3CJuLYIwHDY/lyGM+rBRRY
 1AajOhPjjepM4x1noWFAoGJ/0ggbM5F2EKlSxJoykFuttzGiqjdsZ71RTf+WJg3H5h05
 hJnbN15kFs4nU/Gp4en4OFh9MYIEsceKUqgghHG+7AEKadUbJ//tUs1qOy2nXb/iEqoh
 31mw==
X-Forwarded-Encrypted: i=1;
 AL+hErHI/MqnEwLfoeeYrSd4SE+njhNzJ51S2V3fzfhn40ou76kt1Oud4rSn0mlmhqvuYFx1SRQbFBs=@lists.u-boot-project.org
X-Gm-Message-State: AB4q+uGGRftyPOfTx8u9S130O14Ecj8XwY8RY2IZgTlzzZAeGso9T0J7
 ZY04SAKDtLJCWsbNYBsZNtxRt5HPjgJH+DjFUDxzCKUe4ul9hFPb4ba4AYfdMS85xJg=
X-Gm-Gg: AZFdTZfRUrlWblhBDG8rG3hlhpC5BCNVN7Cr0YKxNZVbTlwWCJX5g7q56dgWYYnlNHN
 qPVUlP1Cu1iEd8wn7b7Gyzha1TY6uvgTD8XYgbN3oFT1w7VsN/f/pIbe0NYgNDDjLShyFRI/duG
 KMkXtlVKMK2AgO6IX0Yb5U/OvKGA9K6s496Vd2GvjjL6twgeYSC186LQdtEja/ADHakvzWMTv1k
 6JKw3DXtHHyafKFaCSguVZ/KPOSEUZuzYqq+QS21tQXgbIAr4xaVlnYh89sqiAU9v5nJ+3ybPGn
 EW7h8rj2NIy/0bVqSEknbm32kdPBlKQsjwoqXDsOMDjnc03sl4nK6Ca588TKASK7OE5D7rWw82+
 g+5i/jmnQwFOppgg0F+qds2MeJu+odh67nB1c6eUCmIUUmFP0n/lNgtlTFhm1eQT4fzlTdx/oas
 PALNk+gwpCiKwjHbzbv8EplAuIT3zCD9z3IbF1nDRCebjVkqzPOSemTfaK1mWCfoQcayYdsyxRf
 TKYkI+jZAY8sc3yIjqCiAQicRx0RRoWSfMBZiZxch0Hbw8LkOEA0NP0NHkxP7BZfgrleFUn3FPm
 xVYlSUVNJQmMqyjBpOR8qNQAhf9dUYoUPQ9a//0q1LOXqj3ENn7dWhYiQ41rXQOeCIg8r/yI
X-Received: by 2002:a05:6000:1884:b0:48e:3697:708d with SMTP id
 ffacd0b85a97d-4ec1f5844b9mr2077480f8f.12.1797497687237; 
 Thu, 17 Dec 2026 00:54:47 -0800 (PST)
Received: from arrakeen.starnux.net ([2a01:e0a:106d:1080:52eb:f6ff:feb3:451a])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ea5c32805bsm11086360f8f.41.2026.12.17.00.54.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 00:54:46 -0800 (PST)
From: Neil Armstrong <neil.armstrong@linaro.org>
To: Weihong Guan <weihong.guan@gmail.com>
Cc: Bin Meng <bmeng.cn@gmail.com>, Quentin Schulz <u-boot@0leil.net>, 
 Tom Rini <trini@konsulko.com>, Denis Mukhin <dmukhin@ford.com>, 
 Oleg Kombarov <ok563595@gmail.com>, u-boot@lists.u-boot-project.org
In-Reply-To: <20261210022826.1439274-1-weihong.guan@gmail.com>
References: <20261210022826.1439274-1-weihong.guan@gmail.com>
Subject: Re: (subset) [PATCH 0/2] Stop the NVMe and its Rockchip PCIe port
 before the OS starts
Message-Id: <179749768671.538576.2821126200494227771.b4-ty@b4>
Date: Thu, 17 Dec 2026 09:54:46 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Mailer: b4 0.15.2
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
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi,

On Thu, 10 Dec 2026 02:28:24 +0000, Weihong Guan wrote:
> Once U-Boot has read from an NVMe disk on an RK3588, Linux may not get
> it back: on a YourLand CodeBook (RK3588 laptop; its NVMe a MAXIO
> MAP1202, PCI 1f03:1202), Linux gives up after 128 s with "Device not
> ready; aborting initialisation, CSTS=0x0", and an extlinux boot from the
> disk never finds its root file system.
> 
> Patch 1 gives the PCI NVMe driver a remove, run before the OS, as
> apple_nvme has: the controller shut down, bus mastering off. Patch 2
> does the same for the Rockchip DesignWare PCIe port: #PERST held, clocks
> and PHY off, and the slot's supply off, so the OS starts the device from
> power-on.
> 
> [...]

Thanks, Applied to https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-nvme (u-boot-nvme-next)

[1/2] nvme: pci: shut the controller down before the OS starts
      https://git.u-boot-project.org/u-boot/custodians/neil.armstrong/u-boot-nvme/-/commit/8ea19c05da522f2c5cf243b8f2ef3e62ca05799a

-- 
Neil

