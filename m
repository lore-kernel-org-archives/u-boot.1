Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9469606A31D
	for <u-boot@archiver.kernel.org>; Fri, 11 Dec 2026 16:54:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=EyRhMWIy;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=YSgHrGte
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B0AF581E62;
	Fri, 11 Dec 2026 16:54:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FGjPZBwLnClR; Fri, 11 Dec 2026 16:54:06 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org B98DE812E7
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797008046;
	b=MlBjqIDl/DuxI8eo7dApgZh89KGFuTc/000W5xaEcnDj/53P6V6jBA/f25ATERGmPeVd
	 3GnDy3JYMdpBVzpBDn+keJpoNUxgbQ0Ol2QYal7AYoNNrQF20lmdFktSlJyFUoEnTmCSC
	 fee4DKIQzX85PSVHnYNZtl68RMKprdLzpjp4tm4qScgAeXiZ/HxRr1EYK1sBSqds5k8EH
	 OKseNwOKalY+HPj2jXD0d7ayqGTLafpXVuRpV0qadOZ+AJ3xAP7SV8uolLPgukV/m1j+g
	 WazED1wNL6ot57pW8WZngSUJmPblKWYHQWmFYUi7klKCC51eT2/c7AIJgnjjwwEP/dg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797008046;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=FbcjfGqRG+/vb+BtA7u9Y9eZg6Z8Xs9NzODugcQy8mM=;
	b=IVlWHBYnCS7ueNAfGQkePMhs3/SpQSFkQPCJbwNpgm7PrXSXtog63o3RROan8WHeQlhW
	 QkBXY+att+vtwWAOjOPZBfak8EIS8Fq2CFP8BUFTquuPPptofZt+1OwoGdz76gRtMCtyz
	 T1DVJ05PQ3C6USWMos/mpb30Hu+89rishq3lwXa6++8Goh4EkzVuBO0Q8YYXcg2HYvN6E
	 0Wy55v+KPIxDvb9PNgZyfNxgktjoNP2BHlCwMKbZOgA76zOh9t/32L66ueC3deg6to5ML
	 n+pSPhcDw6H/FqUJ1Ey4u44j75Vmo0Y4s+K9pUBExLf/LTNOeLMklh+mtxGEdM4oPYA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797008046;
	bh=FbcjfGqRG+/vb+BtA7u9Y9eZg6Z8Xs9NzODugcQy8mM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=EyRhMWIyRdB3qYQ4FAD9ijUclUc3cH0ptDu8TNfc3vKDZ2rw9h1JYqvpcVm7fBoCs
	 4c5hNMvFLzjFaSkNEpFiyUR/EKyMpXCfIhom+JqjUS1pq1rNE0g9MORAJjZ0iua/ME
	 pLiTdZ4OYUMxuRal6syFSmZOAvqQHf87JmtKBR/vz7j2L4ejtlhbt/07fFwpzYKQhV
	 4XQ6ggvNQAGKRZcfD/ZBoz8aMJCBPP9nEcCDmieEO+MF10BE1c76bNYFKKhJLBUOaE
	 VcRWE7TAD4sSr8bgBL5mJiWN8jmzrbKQOfhboBXl8+EawpC+hI+JLQQiS3ZLDbM/m4
	 FT1Q5fm2xZBMQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id B98DE812E7;
	Fri, 11 Dec 2026 16:54:06 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id A8F562FF
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:59 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 99DCF406AE
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 87Um99j9vDbq for <u-boot@lists.u-boot-project.org>;
 Fri, 11 Dec 2026 16:53:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C800E40554
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c34"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c34; helo=mail-oo1-xc34.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=YSgHrGte
Received: from mail-oo1-xc34.google.com (mail-oo1-xc34.google.com
 [IPv6:2607:f8b0:4864:20::c34])
 by smtp4.osuosl.org (Postfix) with ESMTPS id C800E40554
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 16:53:58 +0000 (UTC)
Received: by mail-oo1-xc34.google.com with SMTP id
 006d021491bc7-717080a2d50so1490020eaf.0
 for <u-boot@lists.u-boot-project.org>; Fri, 11 Dec 2026 08:53:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1797008038; x=1797612838;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FbcjfGqRG+/vb+BtA7u9Y9eZg6Z8Xs9NzODugcQy8mM=;
 b=YSgHrGter/uFcNyyAUQkWZBzM1IGBFe9mk5XFnVdQfRlu/GbU760yhcJk12jb+UE8f
 bzplrDWInUo3Y7b3U6oKJ5tOe+bpxfZuesMFNtK/XT/c2/iZIyEF3sfvg82CmlKwTb2t
 baRG9UiuGS9oSE9UgoviBqqkTllMUVAzQrwoPLleEpeSxG1Ql0XKzApsqnsvNln7SjDu
 cNsfNxabx1YBzPEXRTtPGV0czW69FMiQKh8o0cSMS3oYf6ijpZmtufQDpUQ/cGlcOhkf
 zpYjkhfZ/IHsAQZw185/DVV6pg1xVFWxSxXhsNvb2CfOntUOcKt1d2qWRGd28ySEVo9t
 tRhQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797008038; x=1797612838;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=FbcjfGqRG+/vb+BtA7u9Y9eZg6Z8Xs9NzODugcQy8mM=;
 b=RPy8WLD+96ch0MfzEtR3EyzuWDvYTfS+9su62VZVtDFVbkvFV9YKUDUL6P1z6XAgfa
 2XHN2a+EtlFgkZfpm0/zQVIK94KUUJ0pa8gD3Y8FAHXFzh1qx5lIlxiURXRYCXg3G9Hp
 knO1ASqS4LBgKm5jKgOlOFKUtW5bCFpixIvyCETQ74XuBQm4sGhJL3mnMzIZ1UwUTMm5
 ARRmmszl+ZspITMeXl1239uFyC2JJy6rRWM4RJThsnOOvvENlK2VHSnx2IuldlJ9KxRw
 kTvQyerEGMfpxnnRf1D+vmDJMFFa8V0Urwu4TRf9gJiMKMlBWzmFDdT8tzuwS8Is2DhR
 2pHg==
X-Gm-Message-State: APuU4Z+ps0NYJn6e/gZzirOfljxWqbT8oCL6SBRHF4aZQZjCsl2wroPh
 g+FJpHz30N+3wcuCtPivcjDA8M/MO/Yc/O46YLyzlinSb8bQyYLmdpqUuqeIp8ecvk0=
X-Gm-Gg: AZFdTZc5COiCXe1GR2nAA1WOdgcqGNRUNqbQlJDY5vqib9y/2snXPh7ixMLykeGxpKw
 y1fDjY/BhOAi9d6asYzIX+gDOTi9alGSAKu+7AchcWijSGuD5O/AEOalmWyDOm85Ev9hXbD1UI+
 K4X163qrY4o5ZRYwhvj26jU2Plfpa60qwmvGsq//K0E1b807M8wfq3rwe98LJ74uGX+RgTXRzvU
 yhpsTWPG64VXp0sfcPbDcfaPPY7dyXIeMqKHgax9+SEGjzlEveiozH3eAq2EtvariW13gyxWilr
 l79avHz0KnIOR0v7mpxPr6swn8cOhTElWLJ1gENKz144UBtSPHZX4lL2EWvGZ9XJBEiMIaY0SrA
 zQCEcO6nhl9HNKPA95+zhRNa0pJvgWiSfR8NZggR59qCBpM26J9sMVihKgf5l9nbskFFvyoF8ZF
 Rl3CzwYfgDoqcrYLV1FkfSfcfqkcVpUXgXhGK+QGuiSY3DqMOa3ZgjaWicf8QkwHTx9SimHHYE9
 FuPQY3hiKRL3kQ+eN2vrt7Bq/K7Zn0UQfCvsvgrrwifl/UQ7B9Uju7w0iquvxh4j1gnSb10qKHl
 tKKvm8z4FMHGwhArIAsoDsbbKF4YQk/692E287/hKW8vDnaWRzlKXJ9q6RBXHTE10nFp5A7BYY/
 i
X-Received: by 2002:a05:6820:2904:b0:71b:911c:9d6c with SMTP id
 006d021491bc7-71c4ceebe0amr2502071eaf.26.1797008037702; 
 Fri, 11 Dec 2026 08:53:57 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:508b:5afc:8cc2:e618])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-71c507bcca3sm2137715eaf.9.2026.12.11.08.53.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 08:53:57 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Fri, 11 Dec 2026 10:51:58 -0600
Subject: [PATCH 8/8] doc: board: mediatek: add Banana Pi BPI-R4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-mt7988-bpi-r4-v1-8-92c9dd8019d9@baylibre.com>
References: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
In-Reply-To: <20261211-mt7988-bpi-r4-v1-0-92c9dd8019d9@baylibre.com>
To: Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Peng Fan <peng.fan@nxp.com>, Jaehoon Chung <jh80.chung@samsung.com>, 
 Tanmay Kathpalia <tanmay.kathpalia@altera.com>, 
 Tom Rini <trini@konsulko.com>, Stefan Roese <stefan.roese@mailbox.org>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Sam Shih <sam.shih@mediatek.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3794; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=868JjJtHnBE5z6nKjJv0bkTOFekbxZGTafONrsnRuAc=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrHCqUR06DezkMWMBfW5NAl/YBbKvW/i6spAgof
 xKaJk/BN1WJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxwqlBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/ATJsH/RS2WDGSAnDlAe5s3e2+vFY6hX1lpMGdJc5fGs4
 qwuVjnMjz29a4WcXnnsZ25VBxmkt7w9nyWPJ3/0YxrHi6S3v9LgxD9SZVB+SM+EC1GsTMYUIeNI
 ilcpkAFcBs7ySHxgvHGDPkYZZ+6uv1BbU4tFiCVGTe9an2Y+5eFgyDO690BpjdW69ePhJcUI6Wj
 D63mF8Ay4vqYa7+vbCO/zpELcbSOOmB5184VzNAtN0QQY9aIc8P5luWxiHH0YZ7ETo31eeZzx/j
 yGPa7CciVK9t6ZsHJyiT7+9VVng9yXXaGMgyppid1gPgiSdaEViYk6DIW6rHg9UwbySPolhXcdd
 b6To=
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a board page for the Banana Pi BPI-R4, describing the boot chain,
which configuration to build for each boot medium and how to package
U-Boot in a FIP.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 board/mediatek/mt7988/MAINTAINERS     |  1 +
 doc/board/mediatek/index.rst          |  1 +
 doc/board/mediatek/mt7988a-bpi-r4.rst | 62 +++++++++++++++++++++++++++++++++++
 3 files changed, 64 insertions(+)

diff --git a/board/mediatek/mt7988/MAINTAINERS b/board/mediatek/mt7988/MAINTAINERS
index 91317e4f776..2eb1d5db66c 100644
--- a/board/mediatek/mt7988/MAINTAINERS
+++ b/board/mediatek/mt7988/MAINTAINERS
@@ -10,3 +10,4 @@ M:	David Lechner <dlechner@baylibre.com>
 S:	Maintained
 F:	board/mediatek/mt7988/bpi-r4-*.config
 F:	configs/mt7988a_bpi_r4_defconfig
+F:	doc/board/mediatek/mt7988a-bpi-r4.rst
diff --git a/doc/board/mediatek/index.rst b/doc/board/mediatek/index.rst
index 21f01ec88ad..106fe1ba27a 100644
--- a/doc/board/mediatek/index.rst
+++ b/doc/board/mediatek/index.rst
@@ -7,5 +7,6 @@ Mediatek
    :maxdepth: 2
 
    mt7621
+   mt7988a-bpi-r4
    mt8188-genio-evk
    mt8189-genio-evk
diff --git a/doc/board/mediatek/mt7988a-bpi-r4.rst b/doc/board/mediatek/mt7988a-bpi-r4.rst
new file mode 100644
index 00000000000..40d96c10eb2
--- /dev/null
+++ b/doc/board/mediatek/mt7988a-bpi-r4.rst
@@ -0,0 +1,62 @@
+.. SPDX-License-Identifier: GPL-2.0-only
+.. Copyright (C) 2026 BayLibre SAS
+
+Banana Pi BPI-R4
+================
+
+The Banana Pi BPI-R4 is a router board with a MediaTek MT7988A SoC, 4 GiB or
+8 GiB of DRAM, a 128 MiB SPI-NAND flash, an 8 GB eMMC and a microSD card slot.
+The eMMC and the SD card slot share one MMC controller, so U-Boot uses one or
+the other.
+
+U-Boot uses the upstream devicetree, ``mediatek/mt7988a-bananapi-bpi-r4``. The
+storage on the MMC controller is described by the upstream
+``mt7988a-bananapi-bpi-r4-sd`` and ``mt7988a-bananapi-bpi-r4-emmc`` overlays,
+which a config fragment applies to the U-Boot devicetree at build time.
+
+Boot chain
+----------
+
+U-Boot runs as BL33::
+
+   BootROM
+     -> platform BL2
+     -> Arm Trusted Firmware-A (BL31)
+     -> U-Boot proper (BL33)
+
+The BootROM loads BL2 from the medium selected with the boot switch SW3. BL2
+initializes DRAM and loads a FIP containing BL31 and U-Boot from the same
+medium. U-Boot proper is linked at ``CONFIG_TEXT_BASE``, ``0x41e00000``.
+
+Each boot medium has its own copy of BL2 and of the FIP, so build U-Boot for
+the medium it is installed on:
+
+===========  =====  =====  =================================================
+Boot medium  SW3 A  SW3 B  Configuration
+===========  =====  =====  =================================================
+SPI-NAND     0      1      ``mt7988a_bpi_r4_defconfig``
+eMMC         1      0      ``mt7988a_bpi_r4_defconfig bpi-r4-emmc.config``
+SD card      1      1      ``mt7988a_bpi_r4_defconfig bpi-r4-sd.config``
+===========  =====  =====  =================================================
+
+U-Boot does not use the MMC controller when it is built for SPI-NAND.
+
+Building
+--------
+
+For example, to build U-Boot for the SD card::
+
+   $ export CROSS_COMPILE=aarch64-linux-gnu-
+   $ export KBUILD_OUTPUT=build
+   $ make mt7988a_bpi_r4_defconfig bpi-r4-sd.config
+   $ make
+
+This produces ``build/u-boot.bin``, the BL33 image. Package it in a FIP with
+BL31, for example with the ``fiptool`` from Arm Trusted Firmware-A::
+
+   $ fiptool create --soc-fw bl31.bin --nt-fw build/u-boot.bin fip.bin
+
+Install ``fip.bin`` where the platform BL2 loads the FIP on the boot medium.
+
+The environment is not saved, so that the environment of another U-Boot on
+the same medium is left alone.

-- 
2.53.0

