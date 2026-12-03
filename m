Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 135AA606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=S2rVdi98;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=W5j78FPI
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 7AC1040DA6;
	Thu,  3 Dec 2026 23:55:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vew4nY3COSHM; Thu,  3 Dec 2026 23:55:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org B269140A54
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796342107;
	b=aDB/A827cAaHa3GbIo70/yl4FJESUdkWxKAiyOm87T/GcGmhOedUWYR8jCKLeoCAvKVS
	 Br4w/ofG8OIBQkDNCPVk6wshzEO3yVRiZFJALv5wvj2m7omaxWx+ncxMqBeizKNpzr3x0
	 fpyEm1b9pIN94lKYK6RfcmIYkRGLIfshdSQJOSCvhwqsx5QZqgk3IfKj1P1GNsxvpZod4
	 aN6NuD175dOwsmJG1BBG9A8cL7ASlYhTECLY8I7BD6iYfbWpBoK0bjIf4UFXko4HJduUw
	 Pyf8iuXZISj+57RkKjD7Ld01GMKLVwlIRi4SyclkqzSMRm/1omSU4MejlFtHewjiVjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796342107;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=SxO9gtijnRTXEGoY7EaV4YRe6DoJWx3h6PcnV6ia/eU=;
	b=WmQpJjQRH3LezRY/WtfVkCDnSEpHbUSV8AbVD55QHbcmjYnh3qk2gCDWBSzmvkCO9wYW
	 NDT6RBUZ4OnCXdlHmBlsXg/68cCSQONrPf7sadZit2ZTspnujAMBAIz1LmS2+N+X+STi6
	 lQBxi3cjxkM+BwuZb/hgc3xKWoAeHuCVAOtscrnP0765xlcPW+Lm4uWUH/gsD3dVYpKCI
	 Znxvh77/zblQIP7AGtl/6T0Jb8an/CzJJZlTFqAmEwWlGPULxmHhzzP1CivX976g6qcn7
	 n2vSytAPYJPG74RbbLdLDZ9RZq9w7BSnXj+T6/ZRA8bKyg8Abh2R2T40YTchtjAK9OA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796342107;
	bh=SxO9gtijnRTXEGoY7EaV4YRe6DoJWx3h6PcnV6ia/eU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=S2rVdi98YNHctUq2GdyH/yTX8bZVW1M+we0ipjQzdFfnfRRpnev5MbAunUf5iHeRE
	 i11ivlG8dufKSRcNH0piW96u2ip2kyEeCSpMI6V2ajXMAQ6Vs/80Rjegtvzzzx+S80
	 RX5dy2yiHTTmjMJuyz78XT92urMi+avSuWbhTbuBzpCOKAamdtV7TeCMBslQ19hbZ/
	 CDqNGOyFW7MonRHf6Pyfh/2w466jLTVQL8PLc+byKflizcCM7+2Bsmh85obj7nq89w
	 pmO1JrWLRyuDDXt0fQpeZeYsaK3NsVQkt3HRvvbyUu9sBoZ+EdbcUaSnwpSF56Ui8m
	 RWKXrYixaUi7Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id B269140A54;
	Thu,  3 Dec 2026 23:55:07 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 90176A11
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 809488667A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id jH6fNqSh0YGa for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:55:04 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 6ABD986652
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::332"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::332; helo=mail-ot1-x332.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=W5j78FPI
Received: from mail-ot1-x332.google.com (mail-ot1-x332.google.com
 [IPv6:2607:f8b0:4864:20::332])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 6ABD986652
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:04 +0000 (UTC)
Received: by mail-ot1-x332.google.com with SMTP id
 46e09a7af769-8629ef48703so244616a34.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:55:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796342103; x=1796946903;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=SxO9gtijnRTXEGoY7EaV4YRe6DoJWx3h6PcnV6ia/eU=;
 b=W5j78FPINF7sB63EXQPXhRzI93n89qxwUORY8eSMIhgXmMuAtHIF6sjGh+GB+kk86M
 YEKOhe31rN6i+jnqXrXzjSA6fo38YqGCBu3LJhpoZvEJ8x3NSfLrK2tNTARfQyi3Jhb6
 5MsY97ceMy4SZHU2dqm/2CSXKumgWHBn2pi0CFkmzYmn8Tt90AOBc3RR8fgGm03JRj4d
 YV1E1LIt0XxgSnLSE9baF3dsfmj7t9NUm3+Kv20w5lPjCF9LFqQO4bUnfl+auCN4xMMx
 hgvG3LuT905EHOW7+zq7L/Ng4OW3QCr1L3UiIxKdKy0cNRVDggXHYprsC2Ys2aHcpem1
 S7WQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796342103; x=1796946903;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=SxO9gtijnRTXEGoY7EaV4YRe6DoJWx3h6PcnV6ia/eU=;
 b=xcl8iY7cXD0wc8YSi0uLUc2h6I440PVOmpl/+d/1ZMEiPR7mwowrWDQd2F0vacRAah
 xT7chAqrn5zZbNTv2H54BszOb+NUyItt6j8cWJh4Dt/2FMwIDiFSe5ObvMkJ/uNq8zbV
 ILNX/Kb6kfg1EfrcxsA18ZgHccobo2pK2aKYcXLSyimcuIxRgT/6JK2/PZjOsyRt8VEf
 VTKO90C4sVCarawK2l8Az+OgVncTBR2DM0/RttbQfwPb+PkOHITVpN2lK8+4duGiyLCy
 bewXRPOzDUosIH9EJgVfdvtbT9P0dgjwPU0EJvLDUVYdB0F/lVn/nE9Lm4JTYOj8hwNQ
 pzpg==
X-Gm-Message-State: APuU4Z+LDIhpQHyChS2J0zviNLS/djAvZDQ0EQDbDM4+tMrFg7Qgwb0G
 vLgcSbZv9KOAll3uiS/ULBrUlDnXvH3mrAxT0H0APb4AzLCeSmvQy4MSdAhnHfHEKAY=
X-Gm-Gg: AZFdTZepS1fMAiv2PBMN2+2eVQEZU5FfwV1vv7JWzD0WpAIkZ/GbsQCuYgRkGnAyv0c
 It1G7MlxBBQvKlG2JcTAdqRt/YQsiFaC8XURPye2GFGV10nngPv0d70iZm3zaFks1dOT1K8pA0e
 ErlgKTQxHSIgJL+fgT4EtnsEA+sOUhtHjT44KIEpXuIqoBXoyKwjG5v0DKGQz7vGmRVNx5rw5fJ
 hz16jc6xu1l88goRfq26C/aOoHJGfyo33zFZXwwHSv//exbIy5AnQmdWNTBZl0PBW+80Lw696vB
 qQ8c5nGBqdMTSECMlEdsTk6F5FOtsQ4G3HpWNC9UOmjjaC390zLJeIeg6c7eP3TIT7H72UKeOss
 +SZ/k3BWOgyYefyOHVyU4spybgmiQ9hYzDCmqkGnoH8hdY0aPK3Ifxtyu6GFmx22yGPi0R0bHma
 iDZikNiF8WQ2OgN9Jfef0wbPmFMZMbliZfdgIR4pwCvXE6RqgqrKUZoQNC7TU7+BODPFZtlkPx0
 xaSP7KjDRwb83/R71nUhmbBX4iA0xJpBUgK3EjBgAu8NjqlmcFkSmCRIkL1MpZw8WVTr3dbgtTD
 +1qOQ+fo3U8ha/GOxac3e+HrT24JPT616Y/W4U2zZkblai3bKZTgOvY=
X-Received: by 2002:a05:6830:410d:b0:862:a901:2202 with SMTP id
 46e09a7af769-863f8a1c0f5mr437732a34.17.1796342103131; 
 Thu, 03 Dec 2026 15:55:03 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f81fbe50sm467104a34.12.2026.12.03.15.55.01
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:55:01 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:54:25 -0600
Subject: [PATCH 2/5] arm: mediatek: allow the SPL download agent on MT8189
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-720-spl-da-v1-2-f67db2e1ef11@baylibre.com>
References: <20261203-mtk-genio-720-spl-da-v1-0-f67db2e1ef11@baylibre.com>
In-Reply-To: <20261203-mtk-genio-720-spl-da-v1-0-f67db2e1ef11@baylibre.com>
To: Macpaul Lin <macpaul.lin@mediatek.com>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Carlo Caione <ccaione@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1583; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=0KLo9Yz6FV+Ybnh5AiR/wD0XiYF29tnncQY+Q50g3pU=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEgE+ckYxpge8ZWuYky29cLifWG5xNQqYXemfU
 0XLALiXl7yJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxIBPhYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AxV8IAJg7Up72GgwZWqQS8TQSZpdfAfI8y7clr3trXU5
 I77gGXlCqlO98ZxG64R0oZK/sl6HMzfU2IGUux0XV6xBhUOdmCgpKAkIarLTfZniA70EgtgPlV2
 JAB5pymv6yAwLU0GMCDi8d+Vib71m9b+8SFL33U45/m+WHUoFG3cMw5DB44TViZyFZqU4g+C3VP
 AyXGpxDFY9spX79jO5V0s3D095e7X9lli4f1zOsBtvX9SEYFuiXp8iQyihWCq8rO6sxsVaIg6oq
 vgaV1RZlUUzeSBi+BupESBVG3xh6e79U60LXj4VghmRFIbg9OCawCa2KftRXLmgEmgPCjIPoLKo
 /SDQ=
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03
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
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Let MT8189 boards build the BootROM download agent that runs fastboot
in SPL, and keep the U-Boot proper variant limited to MT8188.

The SPL agent only relies on the loader handing off to SPL the same way
it does for a normal boot, which the MT8189 boot flow already does. The
U-Boot proper variant additionally needs the loader to copy a FIT to
DRAM, and the MT8189 DDR loader has no such step.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 arch/arm/mach-mediatek/Kconfig | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/arch/arm/mach-mediatek/Kconfig b/arch/arm/mach-mediatek/Kconfig
index d3e45d1a589..83db5dc75b7 100644
--- a/arch/arm/mach-mediatek/Kconfig
+++ b/arch/arm/mach-mediatek/Kconfig
@@ -335,14 +335,14 @@ endif
 
 config MTK_BROM_DOWNLOAD_AGENT
 	bool
-	depends on TARGET_MT8188 && SPL
+	depends on (TARGET_MT8188 || TARGET_MT8189) && SPL
 	select BINMAN
 	select MTK_GENIO_IMAGE_CONTRACT
 
 choice
 	prompt "MediaTek BootROM download agent"
 	optional
-	depends on TARGET_MT8188 && SPL && SUPPORT_EMMC_BOOT
+	depends on (TARGET_MT8188 || TARGET_MT8189) && SPL && SUPPORT_EMMC_BOOT
 	depends on !MTK_GENIO_BOOT_IMAGES
 	help
 	  Select where to run fastboot after the BootROM downloads the agent
@@ -361,6 +361,7 @@ config SPL_MTK_BROM_DOWNLOAD_AGENT_FASTBOOT
 
 config MTK_BROM_DOWNLOAD_AGENT_FASTBOOT
 	bool "Run download-agent fastboot from U-Boot"
+	depends on TARGET_MT8188
 	depends on SPL_RAM_DEVICE
 	depends on USB_FUNCTION_FASTBOOT
 	depends on FASTBOOT_FLASH_MMC

-- 
2.53.0

