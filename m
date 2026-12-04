Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B949606A332
	for <u-boot@archiver.kernel.org>; Fri,  4 Dec 2026 18:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=wjC4Mx4m;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=XHaU0Zjx
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 492F483BCB;
	Fri,  4 Dec 2026 18:14:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id cPe-6UYLiVSQ; Fri,  4 Dec 2026 18:14:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 9041483BA8
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796408049;
	b=J8Fgti2pYBcZicPSPC8USxoOB7WjTprrTDU9E1ovG1UhAhaL62iQOelnUBFlJrcTEkeo
	 9z9DVqJi8si0G6J339V/1aazpCOAGAbdXTBEG1RS9hhp03HlNIAZb7ewdtbDv/pN/AWga
	 62I3CyvkbZ+bTHG9h9sSwaOiPWgA0z/1uTszzdNUswfpTyUIw5LfAZtwlFvQuPkEt0GUi
	 iKoT1CLoCekgHVDY+cUfZEUJ8OQ+v+uaH+FTjRXKklIARPLzFFgAk2AotW9Mfv1743G6l
	 cNBlPOJvpSsiINUdNnXywma8Z9H2BniAItlerNsKEzrZyWN+Ez27QsX5OA73tJ2nX9g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796408049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=7+wRgfE05c4/EZmJwZ9M3VrF13KNXJTp1fI+/8Tu81Q=;
	b=StdPsVVMjzCRG86rZE023jLMnff53VzznM+bUzw3mJpPX9Dy63Q0AIi/ZHPMIPn0BsbS
	 njrO4irAZ1IW/Z+lvQi7IfyUmFT9Z1JxQH6IfHKdAY3guQabOj1UvD7PuGKmF8t8G1qL4
	 4phx7d2eInjjjWPe1C/7X0KmJqVb97FqgqMLUo9OnJPCdQc/gjpuMWA572Q1M71zfl1Lp
	 3m9qYOz9dmvv6m+90OKx9E28fsk1Uk6k6dHUzywg2/CDsmEStErSs9N+VpYqk7BaiecUo
	 X728MwvPtp8zFLhgftHoa/y2BF3EPRey9RlE6G+wZ2+2CxXhyYYq2AzH4w++VrSzqgQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796408049;
	bh=7+wRgfE05c4/EZmJwZ9M3VrF13KNXJTp1fI+/8Tu81Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wjC4Mx4mWB/TZj5+AiNHp32ryof2IJ7S90cABuYmQPdKLwyDiqZP+E8qUXJoukQ5e
	 I14+KNVe2qVDMmq7o6suZomi/aCr0+Hbl8McWA387FGXoYxAFNk3pyy63vOpz5yfrg
	 IvySTptLx+YyH84qlLZOSamBg1Izkmd5zG3ClqeI7z7dn0A7MVUzTHGCEuPxFPttCG
	 TWD7huRs2iLv3AHCaAiuaNySLa4bDPqX5odRDBXeWwnSQ9rYrn+WyEOK7UvkaE1c3Z
	 Tk5m7ym85acOp/HELL738QShnGBxrPgLIIbPxrzLOqq1Og8MYu69WRMolXqwH4Dg8p
	 t3pJyo+fbC8AQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 9041483BA8;
	Fri,  4 Dec 2026 18:14:09 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 2AD392C7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 119406114F
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Ez6wg5fVMnud for <u-boot@lists.u-boot-project.org>;
 Fri,  4 Dec 2026 18:13:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org C1454610B7
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2a00:1450:4864:20::433"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a00:1450:4864:20::433; helo=mail-wr1-x433.google.com;
 envelope-from=andrew.goodbody@linaro.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp3.osuosl.org;
 dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org
 header.a=rsa-sha256 header.s=google header.b=XHaU0Zjx
Received: from mail-wr1-x433.google.com (mail-wr1-x433.google.com
 [IPv6:2a00:1450:4864:20::433])
 by smtp3.osuosl.org (Postfix) with ESMTPS id C1454610B7
 for <u-boot@lists.u-boot-project.org>; Fri,  4 Dec 2026 18:13:57 +0000 (UTC)
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-490c3ae81d3so748778f8f.2
 for <u-boot@lists.u-boot-project.org>; Fri, 04 Dec 2026 10:13:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796408035; x=1797012835;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7+wRgfE05c4/EZmJwZ9M3VrF13KNXJTp1fI+/8Tu81Q=;
 b=XHaU0ZjxDgwJwknbXuKtT1Hgik6nXjXmkz0fT1fa0xV9hKGzYdZZw7/1wdIdep/bXo
 gTCQsUgj7L91lYtwsV5bxxr5at2eQDeMTfSkp3AhDkdh6h5CCm6/8qgQekD5eciyeLXg
 pXp1jvkDT94mVMAkWY04qKeXKr6ZGzih3RdpgFcnU4LRsgbX6s6H9TUWGvFae+Q5LTWX
 6RK8w8zQ8IcLhFyOXSiSBgxFcDizor4FtoxGmi4um/kJwA74bb44DyPucjeYZSWAZakb
 uf3K/skkJ0yNKQhlWtJ4faQX9G2gHW5wc0/BBJzKJgCiBmONQcq4t4cNHPPncXqGEETY
 P+fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796408035; x=1797012835;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=7+wRgfE05c4/EZmJwZ9M3VrF13KNXJTp1fI+/8Tu81Q=;
 b=uKptu+xOW3+dapqzTQ1sAFP+UrlMQ290wrS9FC/EIxOreEYQ+OSPtam15er5wGiPmM
 1wxYLevBJin5sCzxobEAB5ZqZkT2njAVvSvC5FH4rsiW3qYXf/LeJBx+08zfz/XCESav
 GuBKJkIYU7GuJYPl/jLWNWmHF2vQFKXzyDtm3eVTCwnTbN6Q8ly1QD1mnMBbebAwXACZ
 LUPgwWEmmuqsuisjFI8Mw+Nh+iSHkflUha1LaeZKdOcTjZ8qriJgHBL5v+C1o5DXLyr5
 Ls622GZO0bwDoZgiJGWL64GB58ad4C3zd01ZoBcqM5Y9ALgXKBm30vZ/wmLzEfCtnNpC
 uRJw==
X-Gm-Message-State: AB4q+uGQf2n4i+Yrc4uGcgKGRoNoeQSDEACk8JepOxayaS8N0Lli2hG1
 SNMMCHOHYgafGeFcegTBYzmu+Yewd9CUzH4dAZNJp/blFQJqJrJmiJUZOI2mzMXHdLE=
X-Gm-Gg: AZFdTZdrhLEafzsogPuQwtwZrMrt650Nbt4d/u2DbhGVicyAsjm8o7ZBsVwkXbi7QM4
 51Mu33+GPiEr0CrjhAo4r66+sEDiNXkQ2b/bTXxXf8mP/z4SgdNTlo5dygLMaE9Uw0XtrZVtN48
 lbKq0l/8FFH8TYsvYyBBXZ9MRV6tVrslXT6syjZ1IfpZyrGNdHT9TQvhh3yl8fHKgurPEQd3IDS
 tlZ08psAT4Ux8KkXg7ASz+yqYGNnYn5A1g34je8OcFRIvz1dV5Ej+O+DQh0SU2jDMnj0muaJPkp
 Ljki2/VWLOCL70q50XBhYozHP0jVWFES1TJmWabUPw9oJv8vDs4XknHNVGWQB9juFlPFWbLD3hv
 p/CHVe/lu8Z82meRPpX6+yYv5UHlhXLKZgLwskgnPzvgNEJXiDS1zBkinvrgwyQ0tOBaAWTZ6qW
 nCG2FNMHilfInKnZouqBxmL3oCJsEiVyx1afPG3e8ptS/J8Dx51tF5+DYjGgzKyaesdn0xFpzfw
 mEIPzUSo45+k+bmYgyMuTcxtgVy/vT3YFSYNRdZQB8AJ+BXNMrXoQokH9uIkWaZ/MKmigub70n+
 ILd8erbOR2vZZhktCpJkqB/LvVe1WDCvV542+nCRN49LeFr9
X-Received: by 2002:a05:6000:991:b0:4a4:b2c8:c969 with SMTP id
 ffacd0b85a97d-4d1e861234dmr5292740f8f.20.1796408034585; 
 Fri, 04 Dec 2026 10:13:54 -0800 (PST)
Received: from artemis3.elfringham ([2a0a:ef40:ee3:3401:7071:3a81:cc99:9c2c])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4d174452809sm6915361f8f.53.2026.12.04.10.13.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 10:13:54 -0800 (PST)
From: Andrew Goodbody <andrew.goodbody@linaro.org>
Date: Fri, 04 Dec 2026 18:13:46 +0000
Subject: [PATCH v4 11/14] tools: Fix typo in name of command mkeficapsule
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261204-qcheck_fix-v4-11-3cdf2e164297@linaro.org>
References: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
In-Reply-To: <20261204-qcheck_fix-v4-0-3cdf2e164297@linaro.org>
To: u-boot@lists.u-boot-project.org, 
 Kory Maincent <kory.maincent@bootlin.com>, 
 Linus Walleij <linusw@kernel.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>
Cc: Andrew Goodbody <andrew.goodbody@linaro.org>, 
 Tom Rini <trini@konsulko.com>, Anshul Dalal <anshuld@ti.com>, 
 Alexey Charkov <alchark@flipper.net>, 
 Heinrich Schuchardt <xypron.glpk@gmx.de>, 
 Mattijs Korpershoek <mkorpershoek@kernel.org>, 
 Carlo Caione <ccaione@baylibre.com>, Yao Zi <me@ziyao.cc>, 
 Michal Simek <michal.simek@amd.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Marek Vasut <marex@nabladev.com>
X-Mailer: b4 0.16.0
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The description for the config item TOOLS_MKEFICAPSULE has a typo, fix
it. efimkcapsule -> mkeficapsule

Reviewed-by: Quentin Schulz <quentin.schulz@cherry.de>
Signed-off-by: Andrew Goodbody <andrew.goodbody@linaro.org>
---
 tools/Kconfig | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tools/Kconfig b/tools/Kconfig
index e151b30217e..78172e8f9a2 100644
--- a/tools/Kconfig
+++ b/tools/Kconfig
@@ -107,7 +107,7 @@ config TOOLS_SHA512
 	  Enable SHA512 support in the tools builds
 
 config TOOLS_MKEFICAPSULE
-	bool "Build efimkcapsule command"
+	bool "Build mkeficapsule command"
 	default y if EFI_HAVE_CAPSULE_SUPPORT
 	help
 	  This command allows users to create a UEFI capsule file and,

-- 
2.47.3

