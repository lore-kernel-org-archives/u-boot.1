Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBA86606A327
	for <u-boot@archiver.kernel.org>; Sun, 13 Dec 2026 13:40:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.u-boot-project.org header.i=@lists.u-boot-project.org header.a=rsa-sha256 header.s=default header.b=PISgRO0a;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b28oSkd/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7923780A9F;
	Sun, 13 Dec 2026 13:40:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Pcu_W5XOP2nA; Sun, 13 Dec 2026 13:40:46 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org E4FBC80F27
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797169246;
	b=UPAQmR1oES6CLNgqi+BAFghP6bfeVXpNfXEl7ew/tWcKB6XNJrYZ8VD8qZP8cWjswQcs
	 GMdF/blmYwIKExqiWfAcR1tOnnvhIQ7CmsCf5y/Ef+2O7FO6ZEIhDoNgudZKK83nAdLpm
	 S15heXxj53AL3zvrGS10UEqNsGzuX5aJVoDogLLEBRUL+vfT5vYaDDT81AoD4CgVbqZv8
	 TKF5/ZZ/2+EG1u5vTHEcuegM1lekppthLagjDmEnD0tYhbaONHc4n3w2kZPs7bpIzRwYw
	 QNkj5Ty5ZnuKoVpN14NJ3zcNkJ1C9m1T9s+v/xhwJ5lCrYdWmSn6klRehQZ3oJyXEiQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797169246;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-Mailman-Approved-At:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
	b=XFGMCp+3huRBerIZ/8RpwK/WsaRmPbeoUg/utsd6/F67klTldYjz/LH0Kgo6YpTXXOjl
	 f1xi6pgLUQdBz65Hy2PUA+uXKfMZoMZlMJ5m16QMnTUz28cYMFV9fYtviAPnET0eoE+ui
	 ZTx6uPsbgJuALe3NiqZDmcXBfH2RTzJqYEJTgzYSVv6Wnfi6Fl0B0t+xDHb4WBGKR3wrz
	 rb6GxZT3yaiUQk5D2FX1KNvMTd6nxw8aQe6yXojhzxy9k+WeyF+GnBpqfCThwPcB+HeEQ
	 Oj4htQ2jgqusRnNdFvVoK3u8OObG4StQOsZwS6PIvQN15t1FrTjJ9e8AyKY4KKSgctQ==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=u-boot-bounces@lists.u-boot-project.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=lists.u-boot-project.org; s=default; t=1797169246;
	bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=PISgRO0aKf8p+2/zzCiER1NGAuimPS9sS5k7xrt1Zkwwe7dWCFymqkVIxyqUxjhGw
	 pfIPWsFthmfHlemXbGvVlISaSpeIuxPKIDg2InpWcAlHLyeUCFVStjJCrOYxWa7qsf
	 CmDjGIFkjFDmbvwJkXFyvGBn3BcEwJwaN2VNATPwe6LZjW6TyBDDE33oANoXbxMMHU
	 O0wCa0PayLoI0m/7bHcrivb+rMY0+Z71jjutjzPFDe3HR67wDmT0CZef6hxiU+XzTl
	 3B1dr4L95iFWB2lPaiqY2sRFz2cJXtws3JvQ5tjOih78u+hZ5DALvD/2jHp38pCmDX
	 BOk1LC1cGixUA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id E4FBC80F27;
	Sun, 13 Dec 2026 13:40:45 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 8D769364
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 10:41:37 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 736E240782
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 10:41:37 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ERWfbO0yNP12 for <u-boot@lists.u-boot-project.org>;
 Sun, 13 Dec 2026 10:41:36 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8F31E40733
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::122b"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::122b; helo=mail-dl1-x122b.google.com;
 envelope-from=jerrysteve1101@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=b28oSkd/
Received: from mail-dl1-x122b.google.com (mail-dl1-x122b.google.com
 [IPv6:2607:f8b0:4864:20::122b])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8F31E40733
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 10:41:36 +0000 (UTC)
Received: by mail-dl1-x122b.google.com with SMTP id
 a92af1059eb24-1b5ade5e0c1so4326242c88.1
 for <u-boot@lists.u-boot-project.org>; Sun, 13 Dec 2026 02:41:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797158495; x=1797763295;
 darn=lists.u-boot-project.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
 b=b28oSkd/+XC3yTwVLm5I0lChd0D7t0S1ETZOQj7CSvN++0n4fRXQfLvOKeXJyWkjl4
 AftJuSPHD23iwptHxGtTN5Qt0Fhs724ab7kdzkIN3FH2axwqLrms0cbG/tEJ0nEOIN8t
 T3u8q0EmZEEFXTAW+TfxREr1DImtoNT/oqe1GgEKxel0QvK9dYDoLqKQMEpNPkWUsxeK
 pGDajrZfwBxhRzQ8Y7MYU+XaERypr+MEkgKEFR/W52pv07QgUktk4EocZJqHc5uY9l1i
 yWA/+3RSRsl6vPffH4mE+PdF3L/aggH8bNMOna5nSi/9U8+g7hGLu76BCdIhsWnWWG/S
 CVTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797158495; x=1797763295;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=WoA3ffshfLYXzSKR4o6tRmWZUtwr0W/cQrnA1B/xu2M=;
 b=zsLsr0ZGP5rzeE16mqoFg0uiGQNf5YZjXQAILQlAUy0Qz6QQHJgPrMxaNYUims2cpd
 X0s7oKllymKqPnhFkEXmZbsmXVGXc7HcRbtZ8eKyeCZJ+hUZX4xSmjE8gFAe6jRH1O7s
 qcV6dZFdsnXb/LsRm0nkBgIPOFc5BK2hAODzwVi/9x5fvljz2Gdo9JjbRXD/IFxIvadO
 CRl0klEKGu4+am1YikHoECNY3iEHqWgx1zYf4UFL2M9rux3KLWNO6ZN1/m1luTiVkFTd
 inCowlfSD5+RWii4Bew8Nm/1TFEn3EDQGwzOelo6PPLQvdfLZ1AdO1hWCNPjLf8bxbEi
 SViQ==
X-Gm-Message-State: APuU4Z8WX4MLwqazpt1Vg+Lw4C+QVsUcMpLmhPVRHk6sYKwEI/4W+sh/
 FIN1b3ET6eRt4ajQLpVtJyzvuxq1Rn4SXFXGRdAAYhi6PUq+A3ZnFyN4sjudnc0nifDKCQ==
X-Gm-Gg: AZFdTZcBwZNm7qdvSTd5f0E5xhhhoTplEc9LHoMrztKE44eHAi0AuWa8EkvHWhFLdvL
 BnuXTp8QvUTsk5f3L7e6l5xy+vOu/v5eUG2uCFal1J265WdXc23C6//g3oHGvVOpD6DcrP+N2cp
 q8gORQluewjhPUvkkaR3ALM5p9rk2JRwXde4NvydFhx3PDTVuRWItPereGWW7aEf5CBpyQNMPgY
 tK42ivotagNSLhQhsOiDSii3Mgc2K7NxMxDSuHvXMbMw1Gx5plgKKWSMNRwezNSWofgom8ECkGK
 GQLAnsaeI3oOGp/6+DqkO91DNI9Y9iSC52rHTkEc3JOUZeOPiMqjPXOcQMe9OBPlxGKJKd/XQNX
 hdyJltwl6PLsnXKEbnrBUtVkuvuhZTZ1nTHN1ecH5GnzD6ZaasrhG8iZSjjItSdmBtk/IvHHL8y
 crV2VcFH8DBUutIWdn2VqRSZhem3msoR7ZHve9UYgzdmAJwk5rlYOTBL61Z1KYxO3JAx9ZEeO4d
 WBYtXrtoAaJsaOztrponKRYz5YS93IRAwslzwXjmSs5pSNhjzw0gb1ZJX+KqQqDXpF4TJPIht91
 qPN382uixz/gStPLxOja2GlIMNgksugUfhspsN+rXlpnw5jGJQYYqJKCybY+HzsCH5o8dTqsuHD
 9og==
X-Received: by 2002:a05:701b:2715:b0:1b6:2db5:783d with SMTP id
 a92af1059eb24-1b62db58144mr1250512c88.37.1797158495302; 
 Sun, 13 Dec 2026 02:41:35 -0800 (PST)
Received: from arch.localdomain ([107.175.82.149])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b622146e01sm14360066c88.9.2026.12.13.02.41.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 02:41:34 -0800 (PST)
From: Jun Yan <jerrysteve1101@gmail.com>
To: u-boot@lists.u-boot-project.org
Cc: Tom Rini <trini@konsulko.com>, Hans de Goede <hdegoede@redhat.com>,
 Andre Przywara <andre.przywara@arm.com>, linux-sunxi@lists.linux.dev,
 Jun Yan <jerrysteve1101@gmail.com>
Subject: [PATCH] board: sunxi: Add TaiqiCat (TQC) A01 support
Date: Sun, 13 Dec 2026 18:41:28 +0800
Message-ID: <20261213104128.255089-1-jerrysteve1101@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 13 Dec 2026 13:40:44 +0000
X-BeenThere: u-boot@lists.u-boot-project.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: U-Boot discussion <u-boot.lists.u-boot-project.org>
List-Archive: <http://lists.u-boot-project.org/pipermail/u-boot/>
List-Post: <mailto:u-boot@lists.u-boot-project.org>
List-Help: <mailto:u-boot-request@lists.u-boot-project.org?subject=help>
List-Subscribe: <https://lists.u-boot-project.org/mailman/listinfo/u-boot>,
 <mailto:u-boot-request@lists.u-boot-project.org?subject=subscribe>
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TaiqiCat A01 is an Allwinner H6 based board with LPDDR3 DRAM,
eMMC, an SD card slot, SDIO WiFi/BT (BCM43430A1), Ethernet via the
AC200 ePHY, HDMI, USB 2.0/3.0 ports, and an IR receiver. It is
powered by an AXP805 PMIC connected over R_I2C.

Add a defconfig selecting the required DRAM and driver options and
register it in the sunxi MAINTAINERS file. The devicetree is already
in dts/upstream, so no board code or devicetree changes are needed
in U-Boot.

Signed-off-by: Jun Yan <jerrysteve1101@gmail.com>

---

linux-sunxi.org is currently offline, so the W: link cannot be accessed.
---
 board/sunxi/MAINTAINERS        |  6 ++++++
 configs/taiqicat_a01_defconfig | 19 +++++++++++++++++++
 2 files changed, 25 insertions(+)
 create mode 100644 configs/taiqicat_a01_defconfig

diff --git a/board/sunxi/MAINTAINERS b/board/sunxi/MAINTAINERS
index 344f52ea325..5f917edd9d0 100644
--- a/board/sunxi/MAINTAINERS
+++ b/board/sunxi/MAINTAINERS
@@ -582,6 +582,12 @@ S:	Maintained
 F:	configs/Sunchip_CX-A99_defconfig
 W:	https://linux-sunxi.org/Sunchip_CX-A99
 
+TAIQICAT A01 BOARD
+M:	Jun Yan <jerrysteve1101@gmail.com>
+S:	Maintained
+F:	configs/taiqicat_a01_defconfig
+W:	https://linux-sunxi.org/TQC_A01
+
 TANIX TX1 BOARD
 M:	Andre Przywara <andre.przywara@arm.com>
 S:	Maintained
diff --git a/configs/taiqicat_a01_defconfig b/configs/taiqicat_a01_defconfig
new file mode 100644
index 00000000000..1b60f935026
--- /dev/null
+++ b/configs/taiqicat_a01_defconfig
@@ -0,0 +1,19 @@
+CONFIG_ARM=y
+CONFIG_ARCH_SUNXI=y
+CONFIG_DEFAULT_DEVICE_TREE="allwinner/sun50i-h6-taiqicat-a01"
+CONFIG_SPL=y
+CONFIG_MACH_SUN50I_H6=y
+CONFIG_SUNXI_DRAM_H6_LPDDR3=y
+CONFIG_MMC_SUNXI_SLOT_EXTRA=2
+CONFIG_BLUETOOTH_DT_DEVICE_FIXUP="brcm,bcm43430a1-bt"
+CONFIG_SPL_SUNXI_LED_STATUS=y
+CONFIG_SPL_SUNXI_LED_STATUS_GPIO=356
+# CONFIG_SYS_MALLOC_CLEAR_ON_INIT is not set
+CONFIG_OF_UPSTREAM=y
+CONFIG_PHY_SUN50I_USB3=y
+CONFIG_USB_XHCI_HCD=y
+CONFIG_USB_XHCI_DWC3=y
+CONFIG_USB_EHCI_HCD=y
+CONFIG_USB_OHCI_HCD=y
+CONFIG_USB_DWC3=y
+# CONFIG_USB_DWC3_GADGET is not set
-- 
2.56.1

