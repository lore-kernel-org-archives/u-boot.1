Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A569606A334
	for <u-boot@archiver.kernel.org>; Thu,  3 Dec 2026 23:27:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=Ya3+9tqj;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=RfoHGvhv
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 46D9286652;
	Thu,  3 Dec 2026 23:27:20 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rz6b8Xc8TZ9i; Thu,  3 Dec 2026 23:27:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 8A6DF866DC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796340435;
	b=VR9cAo2az0oLbaLIELDmHXWslgVpfFchiS6WFQ4UQ2oWVciRbwX7meWPefy4mnAVOvhb
	 3p/xo6ULaxBX2B1vhm5uLTPizMWBLF6NsCQ57wMf1efxc43x7ggGeERVJmEooFBWLXpbI
	 LhsRufTREeWFGZQUEW1B7V7oPKME74W5HXyY1WJDOh4BqBmTEcaE+QT67zphcU6ai3pkT
	 FFQfyafactXG0N6NiReRse9587Qw/OPBcp0sdjThHTlMlrptUCw5hMMJMsSG1nhf4Hagl
	 x+OxIzL5cvEjBJ9y6zUXeNINVDH+qkrjYSBJcXmsqVB+KJXduHbQMO3RkfEuUMCGxiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796340435;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Errors-To;
	bh=IctTMWJI+Li2KuhVi0bw3Vsaw0kxxg56eAGcJZ7bFqk=;
	b=dNIYxRfYhj71hjy022Cgf+U4nq+/3xlySMrDR6H9XQtqHA13LxrtHQrGZ3j+ol9aNVhM
	 WuZHhj6/3J6MSzZSFWZP/KbZNoiMeHl9ZMloAZnXFNehuTwRXdRFEmBxYRYfUzziY0L58
	 DVv+CZ3hQFk7hDeauIRdRlnZfwu0qUSRpzkrvLLy2K5TeWyMlWWKopsxtMUi9ganqomQq
	 dFBHuLFEL2cUWBpn4SVLKqtk6s36qPucbE4KTbr7IzKv2eHhmGFZBgfKiqKGKiE+UYoMw
	 8Lo4LciYnrzmbFcKDR/73zRo5yDm0tkqsCME+EzjWZL1UJg5MBdli6Kj/squnawxy3w==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1796340435;
	bh=IctTMWJI+Li2KuhVi0bw3Vsaw0kxxg56eAGcJZ7bFqk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Ya3+9tqjNiBykzAWv+AUXLjXCc4MK7k5yNtGU+sBPH+L0fLn02KkoZQKS1ONGpEqQ
	 N7oBECLWXxT8K2nQ7CKPC3whPzIT0Bm0pQX+mIp4CNI2KcZ0h8HhT5i4FrKGQW5UrX
	 oQeFUwVwwjtV/WVgLsTp2MJf1sWtz6YrFHtkguBnW/JbpWMkinXZSTNz05+udfOZYg
	 zyjv+EkTUTX/7w3i1+G3WApjwXfrshwGulq4I0h1upCLznKAGxADnqK8t8J3Ol1U5R
	 NJEs8MFEm+SpvXt9wqrGJvKTBRl7P/+fjBZKgPw+hDPQQ6vm1V6tToJqoVNcjvklof
	 3TXIB0TpQty4g==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 8A6DF866DC;
	Thu,  3 Dec 2026 23:27:15 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1F67A36A
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1184C400E3
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id acU63zC0gCCI for <u-boot@lists.u-boot-project.org>;
 Thu,  3 Dec 2026 23:27:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 2023F40118
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::32b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::32b; helo=mail-ot1-x32b.google.com;
 envelope-from=dlechner@baylibre.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com
 header.a=rsa-sha256 header.s=google header.b=RfoHGvhv
Received: from mail-ot1-x32b.google.com (mail-ot1-x32b.google.com
 [IPv6:2607:f8b0:4864:20::32b])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2023F40118
 for <u-boot@lists.u-boot-project.org>; Thu,  3 Dec 2026 23:27:07 +0000 (UTC)
Received: by mail-ot1-x32b.google.com with SMTP id
 46e09a7af769-84a248254f4so240246a34.0
 for <u-boot@lists.u-boot-project.org>; Thu, 03 Dec 2026 15:27:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796340426; x=1796945226;
 darn=lists.u-boot-project.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=IctTMWJI+Li2KuhVi0bw3Vsaw0kxxg56eAGcJZ7bFqk=;
 b=RfoHGvhvsy1ggaklz2bTCt75q4VlNlDxLdXV8S8J6LxxyfXFQXVSauPy0Bj5+dVpK5
 EVaBAeWUwzLB+tHeF5tKbIbXVEumPx+hWJL/WDvAHm019k1gKmeDtKRx5mZf0QPTBS3P
 MItzCfAdkDmJtpdSTmQfHVFhEZCIoXppvpbQ4rkz+dblvmzha2n9R+L9wPcdcbH2CDs+
 7PfkZNY0wIC3zczJlKgrib11UG5F8tHhIRLYo8i5pLs7nUkOd/Oe3JfqsQPI09yepzjr
 g8XA947K2JiyZQ2xwCxJCv8o0evWRRoBmDIsBsLb1MVa8E+Uoe/Gaex4gnSQ/lz1+xx6
 yWyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796340426; x=1796945226;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=IctTMWJI+Li2KuhVi0bw3Vsaw0kxxg56eAGcJZ7bFqk=;
 b=vV2rbGoZnfE8EtzpLjKkhcMDiW8hoE7BoQeRAdgGvH+Px1OPKpqo6jubognCj0aUIB
 +KjXV6DuOnvrBosrxEjyErBzYdMIFS29JJmMahccmdVdVKy5QuT65yoiIdwt7BJmsg4g
 H6dh0XRjykmhzR4SRRfzHqUOy/aL0cKZ1/NSRk99C/ko6GRwMbyh/O4jeM1F1SGQ00hL
 GP4HlWKz10ENyNdJ0ahj/B3flsykPmjjYEGyo7f8oYO56iDpkeF6RqEGfSiLzircyMui
 1eXVYsDzFMDcMgkS7WggB5VsHt8i/gIpdeCa4Ow+2YPK8zLWJ3NRadpA9QnDvvVM8Za4
 E74Q==
X-Gm-Message-State: APuU4Z8ufFRyWnuFuU5s15jHUc+Jtaxzp0UkMM1K3ByCH2ahkwL1HZ6+
 KLA1NM0OjjTDg9MXt4XZBLtHDJwYJjOCWgFwn2AleeDdy4zVCndNWfD8gn291PUv1bQ=
X-Gm-Gg: AZFdTZc5OsKJ2QtOBVjnWVrXAHMZX9AtEQ3E1eVWEpbYcv2tbdJ3ofYEACBeqhkinfI
 i8NzvHXTdHybsfibUcexs/2l9wPXsNnbjGnsp3pRREGA+8k/nftZNOg047PHZE5bx1KwB2I+8XQ
 6iWQJCnQ0SyQavn2nWJ/WZvV3KyuYkTpmvLt+9tbRo/tZgpEnnh0Z0wqu+ejMOYZO/yYS9tLJKE
 L2fLUx8KSEOR31o7YfDeieY0a4+Z4MK8VRo7s77Q77DwiQQcW11Bgr6IaZrcp+qZrOyB5x06/8J
 GK2zhAlqJaKazHWGRV/VjZC3WrEem3h57t5JhZ3GMr7MiRQku+UN2sKGNKODJ2gWVbJYGlA6al7
 7fkzLfN7HR1AtR8KK0P/o/Xm8yZ6kLdlhT62UOZYotb5g8reIycqZqEGAbVH3LgBNEXtMVn6nts
 wL1jYJkAGgRMy2khfNAE0jqK4cjNaE5HTkJE//3AZCL9ZAH+ok+Umf6yxvt5RJhQ2GnAcV6m/iC
 J5Ng0z9QAdFz9KsUdi+BktLXEsC1SN9vw2Pk5t7bW/88xbpuQ9X+xegyxeglCVnK17Xv0YZyWU2
 XP7rAl3TpOwdXAz/FaVCs6Nyz0ehXIMc6g==
X-Received: by 2002:a05:6830:4414:b0:862:a53e:6f5f with SMTP id
 46e09a7af769-863f89bf1d5mr418449a34.11.1796340426209; 
 Thu, 03 Dec 2026 15:27:06 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:75a4:5ec2:6b52:a2b7])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f815f267sm483765a34.2.2026.12.03.15.27.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 15:27:04 -0800 (PST)
From: David Lechner <dlechner@baylibre.com>
Date: Thu, 03 Dec 2026 17:26:08 -0600
Subject: [PATCH v2 7/7] configs: mediatek: drop the Genio 510 and 520 EVK
 defconfigs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-mtk-genio-one-defconfig-per-soc-v2-7-b172a2eab274@baylibre.com>
References: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
In-Reply-To: <20261203-mtk-genio-one-defconfig-per-soc-v2-0-b172a2eab274@baylibre.com>
To: Tom Rini <trini@konsulko.com>, 
 Ilias Apalodimas <ilias.apalodimas@linaro.org>, 
 Ryder Lee <ryder.lee@mediatek.com>, Weijie Gao <weijie.gao@mediatek.com>, 
 Chunfeng Yun <chunfeng.yun@mediatek.com>, 
 Igor Belwon <igor.belwon@mentallysanemainliners.org>, 
 Julien Stephan <jstephan@baylibre.com>, 
 GSS_MTK_Uboot_upstream <GSS_MTK_Uboot_upstream@mediatek.com>, 
 Macpaul Lin <macpaul.lin@mediatek.com>, 
 Julien Masson <jmasson@baylibre.com>
Cc: u-boot@lists.u-boot-project.org, David Lechner <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=7802; i=dlechner@baylibre.com; 
 h=from:subject:message-id;
 bh=/OLdz2tolV704Wo66DczBXOVPo3JjIkIG3vBTTuA1H4=; 
 b=owEBhAF7/pANAwAKAcLMIAH/AY/AAcsmYgBrEfq0mc9QDcYno14uThP4enTnty8HfkwLrwlE0
 S0+RDJHY9iJAUoEAAEKADQWIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxH6tBYcZGxlY2huZXJA
 YmF5bGlicmUuY29tAAoJEMLMIAH/AY/AHwkH/0Lk/WjwOCja2GbLWC2sqFNdBV0kuVqBAPgqA65
 nf7O3vWgPtr0KVEPNbf5J9ncmEiGVg1oAxPhVGZNIgMPHOsdb0PA+TDDc423Q6io3mWdb6uYO+U
 PRUvZLCL/qq0qqQMntm4cQWHc1QxVG2zh/Cape6enA6Wh1Oc2okmkZnVhANeuugfMlcoDPe6Lpv
 NtxoepOtaJt/2JHQQirsZ7JvvusRDBlt0S8+dRXALCH8BKq3eCcCL7tJEC6IcWF6AUNTyKjTogt
 32XmsdLpX8H5veMoudh05/836ki+gcP0ZseSedVfEVqiLxlOnwlmfrZV/VwjXoqP7LdMqgPBzTF
 jSFA=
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

Remove mt8370_genio_510_evk_defconfig and mt8371_genio_520_evk_defconfig.
Build the Genio 510 with mt8390_genio_700_evk_defconfig and the Genio 520
with mt8391_genio_720_evk_defconfig, selecting the board with
DEVICE_TREE=.

Each of these defconfigs differed from the other board on the same SoC
only in the default devicetree, now that the DRAM map comes from the
devicetree. Keeping one defconfig per SoC means fewer configurations to
build and maintain, and new boards on these SoCs need only a devicetree
(and, for upstream devicetrees, an OF_LIST entry).

Signed-off-by: David Lechner <dlechner@baylibre.com>
---
 board/mediatek/MAINTAINERS              |  2 --
 configs/mt8370_genio_510_evk_defconfig  |  3 ---
 configs/mt8371_genio_520_evk_defconfig  |  3 ---
 doc/board/mediatek/mt8188-genio-evk.rst | 22 +++++++++++++---------
 doc/board/mediatek/mt8189-genio-evk.rst | 25 ++++++++++++++-----------
 5 files changed, 27 insertions(+), 28 deletions(-)

diff --git a/board/mediatek/MAINTAINERS b/board/mediatek/MAINTAINERS
index c0ca788555e..a0749ac331f 100644
--- a/board/mediatek/MAINTAINERS
+++ b/board/mediatek/MAINTAINERS
@@ -11,7 +11,6 @@ F:	board/mediatek/mt8189-genio-spl-nor.config
 F:	board/mediatek/mt8189-genio-spl-ufs.config
 F:	board/mediatek/mtk-ufs-rpmb.config
 F:	configs/mt8189.config
-F:	configs/mt8371_genio_*
 F:	configs/mt8391_genio_*
 F:	doc/board/mediatek/mt8189-genio-evk.rst
 
@@ -40,7 +39,6 @@ F:	arch/arm/dts/mtk-genio*
 F:	board/mediatek/genio-boot-images.config
 F:	board/mediatek/mt8188-genio-*
 F:	configs/mt8188.config
-F:	configs/mt8370*
 F:	configs/mt8390*
 F:	doc/board/mediatek/mt8188-genio-evk.rst
 
diff --git a/configs/mt8370_genio_510_evk_defconfig b/configs/mt8370_genio_510_evk_defconfig
deleted file mode 100644
index b45ed21c646..00000000000
--- a/configs/mt8370_genio_510_evk_defconfig
+++ /dev/null
@@ -1,3 +0,0 @@
-#include <configs/mt8188.config>
-
-CONFIG_DEFAULT_DEVICE_TREE="mediatek/mt8370-genio-510-evk"
diff --git a/configs/mt8371_genio_520_evk_defconfig b/configs/mt8371_genio_520_evk_defconfig
deleted file mode 100644
index 612cbf3783a..00000000000
--- a/configs/mt8371_genio_520_evk_defconfig
+++ /dev/null
@@ -1,3 +0,0 @@
-#include <configs/mt8189.config>
-
-CONFIG_DEFAULT_DEVICE_TREE="mt8371-genio-520-evk"
diff --git a/doc/board/mediatek/mt8188-genio-evk.rst b/doc/board/mediatek/mt8188-genio-evk.rst
index ae9bf5d0469..12a4bc80805 100644
--- a/doc/board/mediatek/mt8188-genio-evk.rst
+++ b/doc/board/mediatek/mt8188-genio-evk.rst
@@ -4,18 +4,19 @@
 MediaTek Genio 510 and Genio 700 EVKs
 ======================================
 
-The Genio 510 and Genio 700 EVKs use the same MT8188-family boot flow:
+The Genio 510 and Genio 700 EVKs use the same MT8188-family boot flow and
+share the ``mt8390_genio_700_evk_defconfig`` defconfig. The board is selected
+with the control devicetree:
 
 ================  ======  ====================================
-Board             SoC     Defconfig
+Board             SoC     Devicetree
 ================  ======  ====================================
-Genio 510 EVK     MT8370  ``mt8370_genio_510_evk_defconfig``
-Genio 700 EVK     MT8390  ``mt8390_genio_700_evk_defconfig``
+Genio 510 EVK     MT8370  ``mediatek/mt8370-genio-510-evk``
+Genio 700 EVK     MT8390  ``mediatek/mt8390-genio-700-evk``
 ================  ======  ====================================
 
-The configurations share their SPL addresses, size limits, drivers and
-firmware-image layout. Each board retains its own control devicetree, DRAM
-size and external platform firmware.
+The Genio 700 devicetree is the default. Each board keeps its own external
+platform firmware. The DRAM size comes from the devicetree.
 
 Boot chain
 ----------
@@ -140,14 +141,15 @@ which can be passed to binman with ``BINMAN_INDIRS``.
 Building
 --------
 
-Select the defconfig for the target board. For example, for Genio 700::
+Build for Genio 700 with::
 
    $ export CROSS_COMPILE=aarch64-linux-gnu-
    $ export KBUILD_OUTPUT=build
    $ make mt8390_genio_700_evk_defconfig
    $ make
 
-Use ``mt8370_genio_510_evk_defconfig`` instead for Genio 510.
+For Genio 510, use ``make DEVICE_TREE=mediatek/mt8370-genio-510-evk``
+instead of ``make``.
 
 The default configuration builds U-Boot proper and SPL without requiring
 external firmware.
@@ -175,6 +177,8 @@ For example, with the DDR loader in
    $ make mt8390_genio_700_evk_defconfig genio-boot-images.config
    $ make BINMAN_INDIRS=/path/to/firmware
 
+For Genio 510, also pass ``DEVICE_TREE=mediatek/mt8370-genio-510-evk`` to the
+second ``make``.
 ``TEE`` must be set for both configuration and compilation. U-Boot uses its
 presence during configuration to enable the support needed to preserve the
 OP-TEE reserved-memory nodes in the devicetree passed to the operating system.
diff --git a/doc/board/mediatek/mt8189-genio-evk.rst b/doc/board/mediatek/mt8189-genio-evk.rst
index 2a6aa02970e..20ea02f42ba 100644
--- a/doc/board/mediatek/mt8189-genio-evk.rst
+++ b/doc/board/mediatek/mt8189-genio-evk.rst
@@ -4,17 +4,19 @@
 MediaTek Genio 520 and Genio 720 EVKs
 =====================================
 
-The Genio 520 and Genio 720 EVKs use the same MT8189-family boot flow:
+The Genio 520 and Genio 720 EVKs use the same MT8189-family boot flow and
+share the ``mt8391_genio_720_evk_defconfig`` defconfig. The board is selected
+with the control devicetree:
 
 ================  ======  ====================================
-Board             SoC     Defconfig
+Board             SoC     Devicetree
 ================  ======  ====================================
-Genio 520 EVK     MT8371  ``mt8371_genio_520_evk_defconfig``
-Genio 720 EVK     MT8391  ``mt8391_genio_720_evk_defconfig``
+Genio 520 EVK     MT8371  ``mt8371-genio-520-evk``
+Genio 720 EVK     MT8391  ``mt8391-genio-720-evk``
 ================  ======  ====================================
 
-The configurations share their memory layout, drivers and firmware-image
-layout. Each board has its own control devicetree.
+The Genio 720 devicetree is the default. The boards share their memory
+layout, drivers and firmware-image layout.
 
 U-Boot can be used on these boards in two ways:
 
@@ -44,14 +46,15 @@ to BL33, together with the DRAM description described in `DRAM description`_.
 Building
 ~~~~~~~~
 
-Select the defconfig for the target board. For example, for Genio 720::
+Build for Genio 720 with::
 
    $ export CROSS_COMPILE=aarch64-linux-gnu-
    $ export KBUILD_OUTPUT=build
    $ make mt8391_genio_720_evk_defconfig
    $ make
 
-Use ``mt8371_genio_520_evk_defconfig`` instead for Genio 520.
+For Genio 520, use ``make DEVICE_TREE=mt8371-genio-520-evk`` instead of
+``make``.
 
 The EVKs have DIP switches and jumpers which connect either the eMMC or the
 UFS storage. The default devicetree is for eMMC. When the board is set up for
@@ -275,9 +278,9 @@ for Genio 720 with the DDR loader in
    $ make mt8391_genio_720_evk_defconfig genio-boot-images.config
    $ make BINMAN_INDIRS=/path/to/firmware
 
-Use ``mt8371_genio_520_evk_defconfig`` instead for Genio 520. ``TEE`` must be
-set for both configuration and compilation. Do not deploy images if binman
-reports that it used fake or missing external blobs.
+For Genio 520, also pass ``DEVICE_TREE=mt8371-genio-520-evk`` to the second
+``make``. ``TEE`` must be set for both configuration and compilation. Do not
+deploy images if binman reports that it used fake or missing external blobs.
 
 To boot from UFS, merge the UFS fragment into the configuration, select the
 UFS devicetree and pass the directory holding the DDR loader built for UFS::

-- 
2.53.0

