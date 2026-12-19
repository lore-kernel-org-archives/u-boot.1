Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3203606A32F
	for <u-boot@archiver.kernel.org>; Sat, 19 Dec 2026 14:50:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=vXHKYYJQ;
	dkim=pass (1024-bit key) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256 header.s=google header.b=gaoI/j7B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 76016606E2;
	Sat, 19 Dec 2026 14:50:43 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dfKjCnVsffRp; Sat, 19 Dec 2026 14:50:42 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 64514606A5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797691842;
	b=FRsryJ32Xp+6q7YhMq6P2aE8GVcMNvcr+34n94TN0L8Q7KIvMY4IVMNHfRQcQxPQlF71
	 ub71SZ6aTrvMbh54tQstrld99XUHfFUKlzZTcXaU5hw5SRe234LI94y5g8IMuBslrpsnd
	 UcYVoqmZus9SR40gpM1e17Q1/oKxGe2/wpnEid5SepL3+cf9GaAEKXAJk9KG8Ve+lrTok
	 +N7jhe+DOoDLXDifHfu6gfpISlDe/4NBSrDLMhfk1yqzuoFVcSpqjW3wClv2yBk23a2th
	 40O4+AMOddG7DsBba7W8MC9QQVjFdVMxMK5E6YKvLuOQyCvwT6fPpB+I+CuhTZGLATw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797691842;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:In-Reply-To:References:Subject:
	 Message-Id:Date:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=rDcHE6HP5cS85YLNn3ye6qvNBB61Kf1+DQc2r9Lc4nw=;
	b=UnrMDmC665nj7s+hYO8SjSrbqVWafGaun2htnPaYo28iqk9K1OETJkj5JNY5jJ9xVIMG
	 cMU1+xurKLap0bf5/hK9SrxtfvtbVFn0kzq2FgzpwqF17dQNf1Qp6nuDRMKSUUFXA/hRn
	 F8nKnWHJuUz/JtZ1dZF9nBIpNzE8A4rTx6N6xM5o9w6/H1maGHHm7B4Y8W8mVXI+q7TmX
	 c/E0vJDS/c1i7xGbikkARj0hmZwmHmLDjN5gBekuoS40bGE4MvGSh7vVo8tY9NCum65Dv
	 +kxaoDCvfcu+Ch/0s8K2qH8O/uuhlfExz6ZW7prGgGjYh6hAAffdqHiiHRBVRA7rmag==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797691842;
	bh=rDcHE6HP5cS85YLNn3ye6qvNBB61Kf1+DQc2r9Lc4nw=;
	h=From:To:Cc:In-Reply-To:References:Subject:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vXHKYYJQI/8gUwsNlcX7MeecYRDVSVCEfur3a/advWx54g8ajg4aZn5aqYeDww5sw
	 hOcHcknsVSQwWEn6hgNdqwi/LH60VrPexs+SSXL3whLfDTXcdpSzHw5Nje0TlG7ahv
	 uE6UsDJBO3bb6v681Q71CMoCeVGZeRVqcTVZ+LYhHDhmh4pFn4l/nskEYMDyXNr0Fq
	 RchKqW2tRmNIIdLm/SGb9m4VUgVJWv66gRerCgi7C+FA/PXwz/5zCUKdW7YJkyQ4nH
	 c1JVHzDB/aKbDQG9JIeOWTVd8roAFfDnXVkCLtH5zl27XqHxXtTdV08yXRJFOZlu9f
	 JzHcg0fTX11dw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 64514606A5;
	Sat, 19 Dec 2026 14:50:42 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id 7EEFD6C
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 659E440C24
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id t242KFWL1B23 for <u-boot@lists.u-boot-project.org>;
 Sat, 19 Dec 2026 14:50:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org A861B40C1D
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::22a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::22a; helo=mail-oi1-x22a.google.com;
 envelope-from=trini@konsulko.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=konsulko.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=konsulko.com header.i=@konsulko.com header.a=rsa-sha256
 header.s=google header.b=gaoI/j7B
Received: from mail-oi1-x22a.google.com (mail-oi1-x22a.google.com
 [IPv6:2607:f8b0:4864:20::22a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id A861B40C1D
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 14:50:35 +0000 (UTC)
Received: by mail-oi1-x22a.google.com with SMTP id
 5614622812f47-58420540a10so726214b6e.3
 for <u-boot@lists.u-boot-project.org>; Sat, 19 Dec 2026 06:50:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=konsulko.com; s=google; t=1797691834; x=1798296634;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rDcHE6HP5cS85YLNn3ye6qvNBB61Kf1+DQc2r9Lc4nw=;
 b=gaoI/j7BgGskJ8bqCP7bJ815GSaoUxHJstI9BXb7BR9zRbJAN0KNNt7py0Eqw96kkQ
 QkEWSZPCu0div0MQu3Mh70YTPQu8sVGZEAw+CSRsQnYBdjC7Q9vFfrX7spzUvgnmBuGN
 kTz9bWrL5D/eItD/m69XjyqdZiLljk58tQqgA=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797691834; x=1798296634;
 h=content-transfer-encoding:content-type:mime-version:date:message-id
 :subject:references:in-reply-to:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=rDcHE6HP5cS85YLNn3ye6qvNBB61Kf1+DQc2r9Lc4nw=;
 b=Cq0z1uq2mgmD9kPy7XQZYQuMvrJT6rurn1BsErft6qVYMPZpxeTIXaOeOdfbTznPE7
 MEboeGawC+vg+TdHJ6ADMQf9kzOsuGznfNEEM1HaW2Xf1dQXxsgX5Rr5NVqjyz+xDgbo
 Lm7aPtY2LwuAyvkR9FSZgRI1iQw9Q9QGak0/8bD//DYh+i2PPAinO3siynhwShBMW3F3
 wxWvyWX0S7mEhzW/NPWRtEkEMgEcJXkwEocK3sjgtM3DjSLQ2BfOU0smL3B3RYyfKcIn
 D/aqK2aJ6hXkuNuchbELxI5L7NsYxWa/MSerP7ftT3+O6b9xSDUWk/Ob37ui43Xg6zkK
 cHOA==
X-Gm-Message-State: AB4q+uFGXsv5Ju1UBRdQBvsd/kQjKwFBCMPdqymCoIW8sEdCjuKr5cLk
 G6bkwC7D7EosvXKubRYIiSD7k8zV3giXuow350Bf3E7+DhrlM1NKQEq6jIGsdSe18gA=
X-Gm-Gg: AZFdTZf6+4CSGKH1Rf3Oqw49hsFiTVLttD8fnMx9oGxRS+CnarTPdJSi9/14L8sX6nk
 KhL5FcHTcF4JEFrBY5ab39uVLg22+kmX6XdZ/JynpofGF8rhYjV+I3x9vVGPCOMk1Mr3tKL2y2j
 uXG105efAmWXOaEtceT8UahvTxNs7sJzZSRCTY/hHARoy9d2uUSb8JHJaaD1fK7Bk4qAw+t2vOZ
 BcGRidzliHGJiebv6+QOdHtZBjGPSDlRtp2bFGD9N1oWuHuyWvAyrsPUz+9pk9NvTpj6WolGevh
 XwPgzR+vZKUMbdQy0W9Eyrjo1+cvgRx1LKbi2xRKwYdIDnbpBMD59I42eMrXbndnTJcrthM6OHc
 DKh5ebX+4z1X4vLqRbpmjKmFY3zUPY/is+SMf+Ozu+cjTaOvL8o/gq+E0VC7MXXJCZ0AJCxdeJ1
 uaBLNQBYwnNpCfDxCoO9SpNHWl+eT9+DllNbkbb01K+wCrku8WXjJdDE3v1x4fBphBf9dRfks5g
 JGCJwacrl06VfGvfTEnZbsECLmMM8TPK+JnT468d5gM1Mz8dX94hD+qiuNhLvCEYgkgzgwD0IWF
 UZUH2/zCCA+568//Yz/5+mWk+BSjexQpMe2XxS8ZUNrQhEVN9KMUySIdFHC4TgRTs8mr2ZpP6lt
 WXVwvjASvfVzzGpdS4aV2chvFZ8/eGTYnPPxceiyxsf/L2gvnJNLINOc7bJCkPLUW1t988TOWDp
 NnwSa2bn1oDhIDxHjbWSvqRG3YY42Zw4y2wZs8BhZytVqVnHgJDpA=
X-Received: by 2002:a05:6808:1481:b0:4c4:3997:ef2f with SMTP id
 5614622812f47-5856cd1b18dmr1139363b6e.17.1797691834288; 
 Sat, 19 Dec 2026 06:50:34 -0800 (PST)
Received: from [127.0.1.1] (fixed-189-203-100-56.totalplay.net.
 [189.203.100.56]) by smtp.gmail.com with ESMTPSA id
 5614622812f47-585664aad72sm1323205b6e.8.2026.12.19.06.50.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 06:50:33 -0800 (PST)
From: Tom Rini <trini@konsulko.com>
To: u-boot@lists.u-boot-project.org, Anshul Dalal <anshuld@ti.com>
Cc: Bryan Brattlof <bb@ti.com>, Hari Nagalla <hnagalla@ti.com>
In-Reply-To: <20261127-sip_reserved_mem_fix-v1-1-039a1c8ac72c@ti.com>
References: <20261127-sip_reserved_mem_fix-v1-1-039a1c8ac72c@ti.com>
Subject: Re: [PATCH] configs: am6254atl_evm: hide reserved-memory from U-Boot
Message-Id: <179769183341.2134190.1382586244237640027.b4-ty@konsulko.com>
Date: Sat, 19 Dec 2026 08:50:33 -0600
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 27 Nov 2026 13:48:33 +0530, Anshul Dalal wrote:

> AM62-SIP SK boards have only 512 MB of DDR space. When U-Boot relocates
> to end of DDR, it begins to overlap with reserved-memory regions for
> Firmware IPC. Which causes lmb reservation failures during U-Boot
> initialization.
> 
> Furthermore in cases when the relocated fdt lies in a reserved-memory
> region, the kernel fails to reserve the memory as well.
> 
> [...]

Applied to u-boot/next, thanks!

[1/1] configs: am6254atl_evm: hide reserved-memory from U-Boot
      commit: 4d568e3a9d84a2463f7e8d537d3108ed846dadaa
-- 
Tom


