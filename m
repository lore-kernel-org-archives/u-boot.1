Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88666606A322
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:55:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=r1PJIbmi;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=IGDS2J6M
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C60FF40DD0;
	Thu,  3 Dec 2026 23:55:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zJltAsi3kfRu; Thu,  3 Dec 2026 23:55:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 2FCB640DC4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796342115;
	b=ISNJNH52t3COLFbJgTbWiEjf1oonnIMyd8vet6j9bZYhZ++jdhW5qN2nn577Wuod4EKJ
	 Rq7cvZQ3ZIRaAXZRZ7SQbAShSyxR8Lbbs5uwTwDhVfqmWRcJ5DX0Jb0Sfsh/hoM8qklsD
	 Vd40ldePT025k982cztGKNgK2qNPThaQ2iDmdfBzzu2MP5uLpB/hON5CAXxnA6UvbYXlK
	 eou29ehuL98jfHSVSCqJ6E6IypQs/hHyk2LugFajTLvukT76uctFfXdRBqeWK7oOzeP3c
	 6xP7DObz6T5D1itogtURaYhc2fr1ij2bXREzKbVt3/cX1dWvq5+iPv7Z2CY4T8tTX4A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796342115;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=AGW11uxgHQ2j2//oyrR7jGUb/fYg5qgoXwtGRN95qDA=;
	b=QxHnTV6hUlXuSFs2BycU6NkxMDRTs448/yMDnCf5//7mVQDZ2aTGOjdQOBI7yK0rEi6P
	 Hfa2xSNQV4oqvMJ3L79uxnudotWTdPAemz1Qn4xOj8SKFV7c2zq72J41xR6vOmaxZC0a8
	 tuxNqtekh26nC4zGzpFOb9eC9TkZcZARSFjjcBYUXpQC4m9ISCHaRxiceWqocUgDgnNhE
	 4ECXw023NHA5YE3mg4u/7Y8rv1jotY7hOzcFZsjjUirumlAO8NiMBCE2yMnaQy7mSl626
	 EayEiIJuUd75lRhn7FvCzR9UPfKP4twZDOUKFPgdIVKpExYfqE7341zL8aq/+SqTDcg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796342115;
	bh=AGW11uxgHQ2j2//oyrR7jGUb/fYg5qgoXwtGRN95qDA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=r1PJIbmibDEQhOXzVeV7rp4U59tKZqd1hBj0+j3MFBLg9wWvShw0AMUQzm3Z5stdG
	 9Oxd07nxVWJ2FXHV7VYG3PmpZwoPVlk7h4Jl5IvHTmdYx0e8wiUIvvLqZnGF9NzhQY
	 C/n+1tXPa5o+y34ZCTk118uapaA0fRrjmG0zr6mBhScXSir3UpvrfQSBEa+tPt4w9l
	 Id6U9cu0/RXELgXqH+ol0XbA0P2YoNA5VkMEGbJPovjFRnrHW/35FnkMXFJ3eJ4Z7s
	 Lk+lAzS3rIk1S9twCg1JtUMnmb1b3Ig0CxZbwxzkkalZxd13d/ow+uWiDl8Sitwflh
	 6uDYs4aSC4tew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 2FCB640DC4;
	Thu,  3 Dec 2026 23:55:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id D172DE0
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:12 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id C2E804011D
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:12 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 90zWtSS-YnFc for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:55:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C210C40107
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2001:4860:4864:20::30"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:4860:4864:20::30; helo=mail-oa1-x30.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=IGDS2J6M
Received: from mail-oa1-x30.google.com (mail-oa1-x30.google.com
 [IPv6:2001:4860:4864:20::30])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C210C40107
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:55:11 +0000 (UTC)
Received: by mail-oa1-x30.google.com with SMTP id
 586e51a60fabf-4932b13c4ccso217758fac.3
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:55:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796342110; x=1796946910;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=AGW11uxgHQ2j2//oyrR7jGUb/fYg5qgoXwtGRN95qDA=;
 b=IGDS2J6MNnTbmSu5qLYSOh3qO2DnTKc4v0U1o3yO4OiVO22BoPTQc2jWEXuuCvTAvc
 HC+yfEW3EUISwAhncmQvVhxD1nQnS7F5JL6lCY1EiZggtd0EjKgJY1gshf5B9VoeMK3d
 ov+9KQAdRy6x6YHOoq34jZrLNNEx64nx4nR0Ot1cjeoYaZt+/z6lGVh0xcgkkR8lF0o5
 qaf9ffyUKleb8J/vx+7xmUUOQIrMYteFan08xeXrgXml+SvYmZF2jzjarON7EvC9BeE1
 6rOp8zCyus5pkLgUPWbVt6suKATc0xi4Mbs/zPNuIyUYFH/fut/NYqL0EspNV95YSMMn
 evsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796342110; x=1796946910;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=AGW11uxgHQ2j2//oyrR7jGUb/fYg5qgoXwtGRN95qDA=;
 b=uWcjrlyFd+dr8qRkSrE8WL5mxCO4celBpP89Pf8GUxeKqucy6IyR6QX0OJh08EvizD
 nTNJ2vQUIl4VohgNoevcezK07iis4G+pq+pO8UoWc/P2JBouBOTR60ql8mBDBN8aRHpZ
 s49s18pDMoT8JJ9J6dmZW/iSFzUs94DpKnr0KbqNnk9b4qkJatdz2xOQkeL7aGo3yIyq
 dDHRWjKZcc0SNQvMtPjperJuWScThZUMbgymdZRLeSttCdHiT1XUFQyrdpjvq4J/bSi/
 eZTmITS+t9N/7tDns6eldj7vbj4P0qqtsCMc8IT8nYyosgq6eDxBAw/cGcbT4G2kZND2
 s16Q==
X-Gm-Message-State: APuU4Z8HrOKeMWasgamjXrsYE2XHLL41OzqbW2/Vtt1bI+JZlUIQF3X/
 h6WRTM4pPL7V/Sp4+HazFLT4UBFQnt5mxNJhzAEMbJACg2PTcA0qDGI05V97zPApxzY=
X-Gm-Gg: AZFdTZfZEO8W/TPeGKDduMxqC5u1XbCShi2L0iv0ZIsPWwJzC3gm+epjhu2+9AC9cTu
 s8BtUxCfN2w4+qhjW1v16LhKsQL0gc1nB0h7zYtTxknr+u+9HsbBPb/s9ork+d/TdYpSlnORUg6
 C89N2ttNVSxZNW03ks6vgn3ZXTEcZAihfQxETDdMeIRYSWVPDA2AT8JsTScMPmjmZPUgPpC+4Eg
 b+LgrvW8X4GDWXl9fD2VBWdCymkf1uNqNELVmcAyoj/AOKbJt27LW9xvyjQ1g5OVDemSe87Ne4W
 6FRTLg0aRLVcovKlmtwu+NFSMr5zQmOd+YGhbfAL9v+iD26z6IZ94bL4NHetNfDh9DElHAZhAbE
 ht3/RimuWWJmkRo7A4IWrjDeqDiOVKWQE4ptoElTCtJPXczIsMWOtpenHokuKBj1JnVY6Mdw8Tp
 /zB+lQsC5SvAITrVzgKKR6hY7Go0iF59XHC8eiRP2lWKTAcEFZkdMbRF9thvK9oe9aAQwCu21dQ
 ApPVY6LmoElseOkoTbXIPTrtFAkgjqSLCmH9j9mGwOSngwel7PQ/mp84M3+tf+D/+Pu/VERgOWn
 8YMA9oBK3JcmFDkmpuzPb8yb0nT3TVpyNw==
X-Received: by 2002:a05:6820:1c84:b0:70e:2096:8070 with SMTP id
 006d021491bc7-71bf2087b5bmr227446eaf.35.1796342110405; 
 Thu, 03 Dec 2026 15:55:10 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f81fbe50sm467104a34.12.2026.12.03.15.55.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:55:09 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:54:28 -0600
Subject: [PATCH 5/5] doc: board: mediatek: describe the Genio 520/720
 download agent
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-720-spl-da-v1-5-f67db2e1ef11@baylibre.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2629; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=2guSgG/0wgGY8FbQoXyvOK6dIAf5BwGQZMe+aH0uNcg=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEgFLIBQt2W85HFCZ9nWV+GJ+CnWokWd6brtKx
 9p2n5D/WPGJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxIBSxYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AfpIH/0KnZVtFC6u8SoGB0+QE7Ux6MA+zGeL4NUrvOlo
 kWG0VCoSk9DrZorR+5ewww3uhKoUDRDXjArS7WcIuB/xAV/whIRLmrVVLjFI3OZwe17ifBlkWOj
 bjr5OikjkKsudG+RAPfRPSDBP0e5whsfSgMLX2X2M5V2eY92lmx5Fj4fumR/klVbzr0vvti3DPi
 gmrc9MFRIYaO29RX/Oj7mbbX4TZThVLJQ8c9KpWa4M6kNLgxj8pWRbGSqQq7t+USlrFOne/6Hxk
 Em41FyrgvAprG0JTr5Um7i/WkvgvBlpIoh4NZjCrbJPae9ls/fi+vs9WmQoAd47P1T98OnGAzZ2
 EFoA=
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
X-Spam-Status: No, score=-23.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe how to build the Genio 520 and 720 EVK BootROM download agent
and use it with genio-flash, and what it needs from the DDR loader.

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 doc/board/mediatek/mt8189-genio-evk.rst | 35 +++++++++++++++++++++++++++++++++
 1 file changed, 35 insertions(+)

diff --git a/doc/board/mediatek/mt8189-genio-evk.rst b/doc/board/mediatek/mt8189-genio-evk.rst
index 20ea02f42ba..d32756bc995 100644
--- a/doc/board/mediatek/mt8189-genio-evk.rst
+++ b/doc/board/mediatek/mt8189-genio-evk.rst
@@ -357,4 +357,39 @@ offsets ``0`` and ``0x200000``::
 Writing an invalid image to the boot partition can make the board unbootable.
 Preserve the platform recovery path while testing.
 
+BootROM download agent
+----------------------
+
+A download agent (DA) runs from RAM and exposes the eMMC through USB fastboot
+for provisioning or recovery. The BootROM downloads ``da.bin`` over USB into
+SRAM, the DDR loader initializes DRAM and enters SPL, and SPL runs fastboot on
+the same USB port. Only the variant running fastboot in SPL is available. The
+DDR loader cannot copy U-Boot proper to DRAM, and the BootROM download limit
+leaves no room for BL31 and U-Boot proper.
+
+The DA needs a DDR loader built for download agent use. It must not access the
+storage, which may be blank, and must still describe the DRAM in a transfer
+list as for a normal boot.
+
+Build the DA with the ``mt8189-genio-da-spl.config`` fragment, with the DDR
+loader in ``/path/to/da-firmware/ddr-loader.bin``::
+
+   $ export CROSS_COMPILE=aarch64-linux-gnu-
+   $ make O=build-da mt8391_genio_720_evk_defconfig mt8189-genio-da-spl.config
+   $ make O=build-da BINMAN_INDIRS=/path/to/da-firmware
+
+Add ``DEVICE_TREE=mt8371-genio-520-evk`` to the second command for Genio 520.
+Do not combine the fragment with ``genio-boot-images.config``.
+
+The build produces ``da.bin``: the DDR loader padded to
+``CONFIG_MTK_GENIO_DDR_LOADER_SIZE``, followed by SPL padded to
+``CONFIG_SPL_MAX_SIZE``, 896 KiB in total. It is a raw payload for the BootROM
+download tooling, without a BootROM header.
+
+Select the DA with ``genio-flash --bootstrap /absolute/path/to/build-da/da.bin``.
+The DA flashes the eMMC user area (``mmc0``), the boot partitions
+(``mmc0boot0`` and ``mmc0boot1``) and the GPT partitions, and prepares the
+eMMC boot partition and bus settings so that the board can boot afterwards.
+See :doc:`mt8188-genio-evk` for the fastboot commands it supports.
+
 .. _`Firmware Handoff`: https://github.com/FirmwareHandoff/firmware_handoff

-- 
2.53.0

