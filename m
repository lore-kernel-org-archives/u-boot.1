Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A306B606A31A
	for <u-boot@archiver.kernel.org>; Sat, 12 Dec 2026 14:18:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=aYzuvmAX;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R+9w6JHP
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6B20E606A3;
	Sat, 12 Dec 2026 14:18:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rJntjslxMrtF; Sat, 12 Dec 2026 14:18:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org CFEA8606A6
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797085113;
	b=kg5vGLms/wbG2KHqiCUSiKJHYJ5O2QxtRE5mbfbpG2U6WeVlDnGx20664P+/52gThvUV
	 RMUUFxHKMSen2RBK8eTwV/xyVC4i6Oz66UEWz6SEBuJ0RaeISJxWOGPSVmWkMCFhjAwRa
	 IzQZbDm725wS/RTAQ6QBCLdl558E5JeMN4yL1maG3cZBleqDwhfBdSurQ2CnlIxj6tFQQ
	 tF78u3SeDU43YHZZoJgUk7XreLaihJlMxWklvTEAWHXls7+ykMk1j6n50rfpS0TePPK3B
	 Q3xqEXif5bJZDxlZWlYBlWTkdybSEKlMJrSqjlVPQz0RU53yMhmjeWk1BYS/6boULWQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797085113;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=/6qlgD5Rl24ZjfraJdZp8g8v9DknsLtMjqTWccxE5jY=;
	b=R4wxNei2X8vR2hK3oPI5T4XEMuGizdGbWpcCriM5lE/S8MS0juWodGb42G+pIcQj6chg
	 H38e2+0jmIJY0O705MbCnCX6hndvABiuuFdaC43WodtttyNhRWErV4TmtG/TsiDMvm23e
	 VK5p6Y4kEiMwuCWz2RtnVk9dQovKo/gBI3NnOH+q9iyRAK4YsaoY5SfSMuU1vui/yYoqY
	 i9DUxrmgx9S2rRFbC52aWx6Bf5cKaQICYexfrp24//0HsD++3DGvZ7DbTWHBj18eQ5oBa
	 nWHmven7pmp6suE995/ihrLgPQ8qSCSYyj12o5uIG5Ct/gug6P8KdDci4/ZCeXtDOSw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797085112;
	bh=/6qlgD5Rl24ZjfraJdZp8g8v9DknsLtMjqTWccxE5jY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=aYzuvmAXx0r7Uber2IiJAoZkanaMQPMcSK7UrxwocKhBBlXwYO37mZd+jSGVzyn7C
	 aggXsVOJ8RI8velHFcDvcrOBeMgSyKAGon57i2qrickU0Bot1dpVONX4V5Iu2G3dOm
	 Dbangip4UNCeE56shrjwrx19Ho60oKxI73K9B9eedOG9NIljOvESHc5CRO+TtHZjBV
	 qIPdeEzOmrXeStK/TXaATME/PQjiOPfOdz3QU32Jgkqqc+ggvmDy4QuzpDFXb6WU4L
	 KKAdOUnIqmb1xwkeikY3Xu4V4Nzp8oFpb4QPhRGp8k3rOTXJBN4LaJ1dnB7CEu3DQw
	 vs8FWT8Br3t8w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id CFEA8606A6;
	Sat, 12 Dec 2026 14:18:32 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4755A325
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 14:18:31 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 2D660400C2
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 14:18:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nDyGN2Xr9FKM for <u-boot@lists.u-boot-project.org>;
 Sat, 12 Dec 2026 14:18:30 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 912D140098
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com;
 envelope-from=alan.tseng.cs@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=R+9w6JHP
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 912D140098
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 14:18:29 +0000 (UTC)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3b413d04c93so1199957a91.1
 for <u-boot@lists.u-boot-project.org>; Sat, 12 Dec 2026 06:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797085109; x=1797689909;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=/6qlgD5Rl24ZjfraJdZp8g8v9DknsLtMjqTWccxE5jY=;
 b=R+9w6JHPi53xB6lzwm2eRE/b9aPaOrebg0AqnipNn19yyl/Vrt0clD2x5S/rNRBpqu
 7TQVVj+sShB8MyuW7w4t1DFWmPLPWn5rANWmUvZoiYaYuPdGVYmtKtFx+9te6ejiCVGQ
 uCWwVLVYhFU5nc2lbdz5sf8E2orSc3nxnYHtE/1C2/a+VsDgRMUbalLEDP0YB/pql95s
 bkp2CzVPJMg2uWuhsDmZxhcYt0BVB0eDf33kITqxC2o/AD1BegzH+S6vBUnTFXv1yxQl
 zUFNSnc8XeYuE2EKdvfKEIk5QKGvqblHop2wy0I11A+ixOh9kUpPzJhLq8JyuYIsrDa3
 rklA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797085109; x=1797689909;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/6qlgD5Rl24ZjfraJdZp8g8v9DknsLtMjqTWccxE5jY=;
 b=lmHE6bIfzjeN4wzq4L0Q4FTrF5uLEBRYeRaQt5wafw/KzxhZmIY+aS+j2sijBkSJKP
 ARb4neorXsUs/QdfRz10IkuN8Jtm+BvKJQze2NJxgjZKO5MisoTJJJAqBKt8MoRK7mIs
 XEcoUFH2pXSE3aS+H/QXtMnyp9fe6PilfFmpCPT49rmRzBVKM6qpK2NDFXeVIS1+f96i
 f+iUBJCARiSXEteRzvIoRlb+EEFHDDasFrbC0p6n0aoKXv7gM7kc283+R2cqTrmJBp/g
 edp36Si1FMIxKygNWBCPtxsnVH+p5bzQAWjouCN3B4Wt9JSYjt3gI9Tv4b4/h7Ui3qO6
 9mig==
X-Gm-Message-State: AB4q+uFLsKbWXYkxm0e4z9a0jAdSocJQC9fEr/K6mT9NXK+7b+ZthF4r
 pT6AudUQxNLIGZtZ5h3HnKAJZSAnf+W72FG/zR5mj5zi0Vr9qwpJkRUVSDwxpg==
X-Gm-Gg: AZFdTZdMClnuMJghk+iFWuDVbGX1nOfBcBj/FDz4E5bP1RVRRHCHFZY13RgGJDFdMKV
 NcPYEHvAbCIIF3iAzxP1R2kZZb2nNO7cbIiKBWrxT8TPPIY2xq0J7apfXzcOM6nIPoGyNaHq4QZ
 kXnRV1+pb7p1x00aF9HG72Q0dgLBg/b5oatWqdq3frJK2lGQH0gIOUZTXeQdjDSPlcwgptJ34nq
 greHIUCP3O9BCgZyjs9QPicWCl4nV6OpXsstBMv1MYBH0aDgmYHqB0DGOfxckdR6grJlqnarO08
 Y8gBQbHWlOvYpy66NuqXX6LeZov93L5I888bNJPA2ZuVp8SKeP5pti3tZFyQScHthwT2FQQP+zC
 oe+ONMgLKf4f8QNfHwr9ACsDiItPMbM0sQ9cSvXzVQbpgOkiuvk1Mya1Gj5VFVBFelBIM/RQUW3
 DeOfuSHN9hWgYWbeEKZZrOrgzoll/lmA+JL7DJ9i07WUREGohT1h7dvlD//t7yQudWBbkpHrAC0
 N95Yswyraz8o+6v61j8VcMbLFG4IuZ6LlOmQmGBwTfixIQkT8TJU6O0t84jCtuYRX/AkOLmqHe0
 ydQXcGYhfgYvLBdDDkHDTPXqQEambIKFnG5WnfOc0GRkS4SRIcjIaJRUhVpyUfcck1JudOdFfkz
 oOX/ZjOzhLRn3ndnXv1YYx4kO5raImrDtDwAAYALx9mcJXHSant7YCu73NxR16V3NfWJgEH1U44
 aX1kec12Qa
X-Received: by 2002:a17:90b:5604:b0:3ab:884b:65a9 with SMTP id
 98e67ed59e1d1-3b8ea001986mr693905a91.25.1797085108694; 
 Sat, 12 Dec 2026 06:18:28 -0800 (PST)
Received: from alanhc-14700.tailb22ec2.ts.net
 (180-177-138-120.dynamic.kbronet.com.tw. [180.177.138.120])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bf4d8c3csm8642613a91.10.2026.12.12.06.18.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 06:18:27 -0800 (PST)
From: Hung-Chun Tseng <alan.tseng.cs@gmail.com>
To: Yixun Lan <dlan@kernel.org>
Cc: u-boot@lists.u-boot-project.org, Peng Fan <peng.fan@nxp.com>,
 Lukasz Majewski <lukma@nabladev.com>, Tom Rini <trini@konsulko.com>,
 Junhui Liu <junhui.liu@pigmoral.tech>
Subject: Re: [PATCH] clk: spacemit: k1: Add QSPI clock in SPL phase
Date: Sat, 12 Dec 2026 22:18:24 +0800
Message-ID: <20261212141824.3708589-1-alan.tseng.cs@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211-06-k1-qspl-spl-clk-v1-1-dfa33f98b9c0@kernel.org>
References: <20261211-06-k1-qspl-spl-clk-v1-1-dfa33f98b9c0@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 11, 2026, Yixun Lan wrote:
> With the fsl_qspi driver support optional clock, the SpacemiT K1
> board got a boot failure in SPL phase:
>     Enable system-controller@d4282800 failed
>     fsl_qspi spi@d420c000: Failed to enable clocks: -2

Hi Yixun,

Tested on the Milk-V Jupiter (GD25Q64 NOR on QSPI), on top of
496cb67596c plus the Jupiter dtsi, with a local hack that makes the
SPL try SPI first. With and without this patch, the SPL boots from
SPI NOR and loads the next stage.

I could not reproduce the failure without the patch, though. On main,
fsl_qspi_probe() ignores the return value of fsl_qspi_clock_setup(),
and clk_get_bulk() returning -ENOENT is treated as "no clocks", so
nothing is printed. Which tree/board did you see it on?

Tested-by: Hung-Chun Tseng <alan.tseng.cs@gmail.com> # Milk-V Jupiter

Thanks,
Hung-Chun
