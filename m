Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8DD5606A31C
	for <u-boot@archiver.kernel.org>; Sun, 29 Nov 2026 13:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=rlfsG+nI;
	dkim=pass (2048-bit key, unprotected) header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=VjEMUgQn
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2676C6060B;
	Sun, 29 Nov 2026 13:14:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id X4MST5rsIAb7; Sun, 29 Nov 2026 13:14:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 6803C605FD
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1795958056;
	b=EjdPKPLh/qn0CcdmWnHEG9kvrfqCAWzekgU7to8i3HuU89PBR9l/OK7VCHE9uy+ZkJeP
	 sBSncprIfFHN7aqnEqrmIFhTHmMVr8IDBiac5psazIGhfQ4jDnRPIhoQnXVtdsszuW/6f
	 FWN+e4UgleWb3EF0eYQOACQDpTX7UvwmWd4aEXJSs60A0B2jzs4HNQ0N8krrzQtTKEm5v
	 f4Dp9z6oWm7TuvHpK0n/0/OVx8ThzEkgfCeL2UX7dYap2SXgeDp1o37gVuSYYA7DWzk9t
	 vNF84SPGt5ToYbjfO5YJ+QlDgNNvHH11VTY0HXFRwSgWqVDIio1fIUqcPE34edG2xlw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1795958056;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=/cXu9kkBpiZpU68j2W7HZ69hrXf1968x+mRHGrvZqps=;
	b=o7N5VOez5ej+7+WmaM4pRQR8K6q/r9ZA/0c8xyQSpy03cW213tQQRFBss/YQ1S6Xgnwi
	 XzsyS51fed848YYs9fq8gmInYRwsDWaCFtfz9TGbmcU3gN9qSd6D7xJZPS4Z2z/yA4WNf
	 6mRKkb/ySbjGXi56ZLu9q+vIXlLF0VaCvcISMAdDwYISTexp9AaH/cDQ3I9HsjHhGi5pU
	 meH317AZ8CnXyRMMx04YNrnBw+AlXSWtunploV08Be+Frh8wxcMccPVJ6EehDX5+WerlY
	 1r+pWvbMjlbgcZChYKeX/FIZUog2/l3bY2q28X89B5Vtkkvwf16ptbQBijJ54O5NLdw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=timmermann.space;
	dkim=pass header.d=timmermann.space header.i=@timmermann.space header.a=rsa-sha256 header.s=MBO0001 header.b=VjEMUgQn;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1795958056;
	bh=/cXu9kkBpiZpU68j2W7HZ69hrXf1968x+mRHGrvZqps=;
	h=From:Subject:Date:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rlfsG+nIcnhsUfiJxfcKTbsTo2ntMKK85PMFPgX+QlXWGMqLoQFiv+cQ6fEl4WZI/
	 xzJEAe8SuLm+f6uvrEGs1ER4C3hDyUTYXb2/rbTu3Vz5ubBXHSElC3wDeXzR9e827j
	 BHHs1tSjzzMsQ91nA67SCvmbU3s1n9qHjZhGVD8wRPWiyn454zffr7++7xbB50+9tW
	 2o4lyJYahIjLWiLOotjfX1Z3bMuDG4rjPxeNTNmysUFn5SsIT1xagNuw9QVDzxY7sI
	 Y8K0T8PBwSdRePI3NX7dNGdb7Lp6nR/6KwyH1C3485M4Xgxq/ODLa6u1MfMiahQ6CD
	 YSf1TFgKWL/Zg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 6803C605FD;
	Sun, 29 Nov 2026 13:14:16 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 896A93D9
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:14:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 6F312605FD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:14:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f_94adQuyuqq for <u-boot@lists.u-boot-project.org>;
 Sun, 29 Nov 2026 13:14:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 21378605AD
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:0:465::102"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:0:465::102; helo=mout-p-102.mailbox.org;
 envelope-from=foss@timmermann.space; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=reject dis=none)
 header.from=timmermann.space
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=timmermann.space header.i=@timmermann.space
 header.a=rsa-sha256 header.s=MBO0001 header.b=VjEMUgQn
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org
 [IPv6:2001:67c:2050:0:465::102])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 21378605AD
 for <u-boot@lists.u-boot-project.org>; Sun, 29 Nov 2026 13:14:11 +0000 (UTC)
Received: from smtp202.mailbox.org (smtp202.mailbox.org
 [IPv6:2001:67c:2050:b231:465::202])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jcnV20BpfzKqW2;
 Sun, 29 Nov 2026 14:06:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=timmermann.space;
 s=MBO0001; t=1795957594;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=/cXu9kkBpiZpU68j2W7HZ69hrXf1968x+mRHGrvZqps=;
 b=VjEMUgQnrJ+pTZsxs7dqBrhD6iRIgxHEfOpd6U4QHP3kxgsjXPENCrgvOBbSittlGGNjPC
 rEtbFIWfnwtDfiAxXFRUyD9QK6zQ1BAkUfp1KJzJuQ864jjLl4yS85tjNMOugNViEhf2h1
 rEiCmwTHv2iox5hrP06QnhojllSVptVLSjWDi5FosDEChU6+aIvOPsEsE/2V/LECMSC1YB
 sgPse7QseoQG/4iKclrIhFoeabpFJwLWlFoiPSve6fGzZrV5Ig8duQBD/D/ormaT3llClL
 IYHWwOvDI54pU9rdCxsd2QNF2v37iTgMB7bCEGCLn23BOCsTHkzUqcfT/8FRQA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of foss@timmermann.space designates
 2001:67c:2050:b231:465::202 as permitted sender)
 smtp.mailfrom=foss@timmermann.space
From: Lukas Timmermann <foss@timmermann.space>
Subject: [PATCH 0/2] clk: exynos5250: Introduce new driver
Date: Sun, 29 Nov 2026 14:06:27 +0100
Message-Id: <20261129-exynos5250-clk-v1-0-b5e8a8a46331@timmermann.space>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDQyNL3dSKyrz8YlMjUwPd5JxsXeNkI/PEFEujFEMzUyWgpoKi1LTMCrC
 B0bEQfnFpUlZqcgnIFKXaWgDhlCK2cgAAAA==
X-Change-ID: 20261129-exynos5250-clk-3c27ad92d165
To: u-boot@lists.u-boot-project.org
Cc: Sam Protsenko <semen.protsenko@linaro.org>, 
 Lukasz Majewski <lukma@denx.de>, Tom Rini <trini@konsulko.com>, 
 Quentin Schulz <quentin.schulz@cherry.de>, Heiko Stuebner <heiko@sntech.de>, 
 Marek Vasut <marek.vasut+renesas@mailbox.org>, 
 Lukas Timmermann <foss@timmermann.space>
X-Mailer: b4 0.15.2
X-Rspamd-Queue-Id: 4jcnV20BpfzKqW2
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The exynos5250 SoC was missing a driver for it's clock component, so
this patch series implements it in preparation for the
exynos5250-manta board upstream.

The driver closely resembles upstream linux and should be functionally
identical. Upstream linux does implement a single driver for all CMUs 
which isn't technically correct. I made a suggested fix to split the 
driver into it's CMU components but the dt-bindings would've needed backwards
compatibility. In the end, implementing the u-boot driver after the
already defined dt-bindings makes probably much more sense for such an
old SoC. I tried to separate the CMUs visually in the code a bit at
least.

Also needed were two drivers for the PLLs which I implemented after the
existing ones.

Signed-off-by: Lukas Timmermann <foss@timmermann.space>
---
Lukas Timmermann (2):
      clk: exynos: Add support for PLL35XX and PLL36XX
      clk: exynos: Add dm compatible exynos5250 clock driver

 MAINTAINERS                         |   5 +
 drivers/clk/exynos/Kconfig          |   7 +
 drivers/clk/exynos/Makefile         |   1 +
 drivers/clk/exynos/clk-exynos5250.c | 757 ++++++++++++++++++++++++++++++++++++
 drivers/clk/exynos/clk-pll.c        |  93 +++++
 drivers/clk/exynos/clk-pll.h        |   2 +
 6 files changed, 865 insertions(+)
---
base-commit: c92d8c3c431e37a17c3b37918037dbd7ade32d1e
change-id: 20261129-exynos5250-clk-3c27ad92d165

Best regards,
--  
Lukas Timmermann <foss@timmermann.space>

